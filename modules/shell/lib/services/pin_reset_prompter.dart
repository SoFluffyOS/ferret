import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/feature/feature.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/app_lock.dart';
import 'package:shell/services/biometric_unlock.dart';
import 'package:shell/services/lock_clock.dart';
import 'package:shell/services/unlock_result.dart';
import 'package:shell/ui/dialogs/dialogs.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The approving side of "Forgot PIN?", on the owner's phone or tablet:
/// a notice, then, while Ferret here is unlocked, one question at a time
/// naming the computer that asks. Approve needs this device unlocked by
/// its owner: its own Ferret PIN (or biometrics, when on), or else the
/// phone's own screen lock. A phone with neither can't approve, and says
/// so. Cancelling the PIN prompt or system prompt brings the question
/// back. A question that is cancelled or expires takes its notice, its
/// dialog and the PIN prompt approving it with it; a question asked again
/// waits until the one being approved is done.
class PinResetPrompter {
  PinResetPrompter({
    required this.feature,
    required this.lock,
    required this.biometrics,
    required this.navigatorKey,
    required this.notifier,
    required this.l10n,
  });

  final PinResetFeature feature;
  final AppLock lock;
  final BiometricUnlock biometrics;
  final GlobalKey<NavigatorState> navigatorKey;
  final LocalNotifier notifier;

  /// The strings for notices, in the language picked in Settings.
  final ShellLocalizations Function() l10n;

  final List<StreamSubscription<Object?>> _subscriptions = [];
  final Set<IncomingPinReset> _noticed = Set.identity();
  final Set<IncomingPinReset> _asked = Set.identity();
  Route<void>? _route;
  IncomingPinReset? _showing;
  IncomingPinReset? _approving;

  static const _noticePrefix = 'app_lock.reset.';
  static const _approvePinRoute = RouteSettings(name: 'app_lock.reset.pin');

  void start() {
    _subscriptions
      ..add(feature.changes.listen((_) => _sync()))
      ..add(feature.unlockedElsewhere.listen(_onUnlocked))
      ..add(feature.askedTooOften.listen(_onTooOften));
    lock.addListener(_sync);
    _sync();
  }

  void dispose() {
    lock.removeListener(_sync);
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    _close();
  }

  void _sync() {
    final waiting = feature.incoming;
    for (final gone in [..._noticed.where((item) => !waiting.contains(item))]) {
      _noticed.remove(gone);
      unawaited(notifier.cancel('$_noticePrefix${gone.deviceId}'));
    }

    _asked.removeWhere((item) => !waiting.contains(item));
    if (_showing case final showing? when !waiting.contains(showing)) {
      _close();
    }

    if (_approving case final approving? when !waiting.contains(approving)) {
      _closeApprovePin();
    }

    for (final incoming in waiting) {
      if (_noticed.add(incoming)) {
        unawaited(_notice(incoming));
      }
    }

    if (lock.isLocked || _showing != null || _approving != null) {
      return;
    }

    for (final incoming in waiting) {
      if (_asked.add(incoming)) {
        _ask(incoming);
        return;
      }
    }
  }

  Future<void> _notice(IncomingPinReset incoming) async {
    final strings = l10n();
    await notifier.show(
      LocalNotice(
        id: '$_noticePrefix${incoming.deviceId}',
        channel: .incoming,
        title: strings.resetNoticeTitle(incoming.deviceName),
        body: strings.resetNoticeBody,
      ),
    );
  }

  void _ask(IncomingPinReset incoming) {
    final navigator = navigatorKey.currentState;
    if (navigator == null) {
      _asked.remove(incoming);
      return;
    }

    _showing = incoming;
    final route = RawDialogRoute<void>(
      barrierDismissible: true,
      barrierLabel: l10n().cancel,
      barrierColor: FluffyColors.barrier,
      transitionDuration: FluffyDurations.dialogTransition,
      pageBuilder: (context, _, _) => PinResetDialog(
        deviceName: incoming.deviceName,
        onAnswer: (approve) => unawaited(_answer(context, incoming, approve)),
      ),
    );
    _route = route;
    unawaited(
      navigator.push(route).then((_) {
        if (_route == route) {
          _route = null;
          _showing = null;
          _sync();
        }
      }),
    );
  }

  Future<void> _answer(
    BuildContext context,
    IncomingPinReset incoming,
    bool approve,
  ) async {
    if (!approve) {
      _close();
      await feature.answer(incoming, approve: false);
      return;
    }

    final here = navigatorKey.currentContext;
    _approving = incoming;
    _close();
    try {
      if (here == null || !here.mounted) {
        return;
      }

      switch (await _unlockToApprove(here, incoming)) {
        case .approved:
          await feature.answer(incoming, approve: true);
        case .cancelled:
          _asked.remove(incoming);
        case .impossible:
          return;
      }
    } finally {
      _approving = null;
      _sync();
    }
  }

  /// Whoever approves must be able to unlock this device: with its Ferret
  /// PIN (or biometrics) when it has one, else with its screen lock.
  Future<_Approval> _unlockToApprove(
    BuildContext context,
    IncomingPinReset incoming,
  ) async {
    final strings = context.shellL10n;
    final reason = strings.resetAuthReason(incoming.deviceName);
    if (lock.isEnabled) {
      if (lock.canUseBiometrics && await lock.confirmBiometrics(reason)) {
        return .approved;
      }

      if (context.mounted && await _pin(context, strings, incoming)) {
        return .approved;
      }

      return .cancelled;
    }

    if (await biometrics.isSecured()) {
      if (await biometrics.authenticate(reason, passcode: true)) {
        return .approved;
      }

      return .cancelled;
    }

    if (context.mounted) {
      await FerretContentDialog.show(
        context,
        title: strings.resetCannotTitle,
        content: strings.resetCannotBody(ThisComputer.handheld),
        neutralText: strings.resetCannotOk,
        barrierLabel: strings.cancel,
      );
    }

    return .impossible;
  }

  Future<bool> _pin(
    BuildContext context,
    ShellLocalizations strings,
    IncomingPinReset incoming,
  ) async {
    String? error;
    while (context.mounted && feature.incoming.contains(incoming)) {
      final pin = await PinDialog.show(
        context,
        title: strings.resetPinTitle,
        confirmText: strings.resetApprove,
        error: error,
        routeSettings: _approvePinRoute,
      );
      if (pin == null || !feature.incoming.contains(incoming)) {
        return false;
      }

      error = switch (await lock.checkPin(pin)) {
        UnlockDone() => null,
        UnlockWrongPin(:final triesLeft) => strings.lockWrongPin(triesLeft),
        UnlockWaiting(:final until) => strings.lockWait(
          LockClock.of(until.difference(DateTime.now())),
        ),
        UnlockStoreError() => strings.lockStoreError,
        UnlockUnavailable() => strings.lockBroken,
      };
      if (error == null) {
        return true;
      }
    }

    return false;
  }

  void _close() {
    final route = _route;
    _route = null;
    _showing = null;
    if (route == null || !route.isActive) {
      return;
    }

    route.navigator?.removeRoute(route);
  }

  /// Closes the PIN prompt of a question that went away while it showed.
  void _closeApprovePin() {
    navigatorKey.currentState?.popUntil(
      (route) => route.settings.name != _approvePinRoute.name,
    );
  }

  Future<void> _onUnlocked(String deviceId) async {
    final strings = l10n();
    await notifier.show(
      LocalNotice(
        id: '$_noticePrefix$deviceId.done',
        channel: .incoming,
        title: strings.resetDoneNotice(feature.host.displayNameOf(deviceId)),
      ),
    );
  }

  Future<void> _onTooOften(String deviceId) async {
    final strings = l10n();
    await notifier.show(
      LocalNotice(
        id: '$_noticePrefix$deviceId.often',
        channel: .problems,
        silent: true,
        title: strings.resetTooOften(feature.host.displayNameOf(deviceId)),
      ),
    );
  }
}

/// How unlocking this device to approve went: [cancelled] brings the
/// question back, [impossible] (no lock to unlock) doesn't.
enum _Approval { approved, cancelled, impossible }
