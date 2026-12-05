import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/feature/feature.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';

/// The approving side of "Forgot PIN?": when another of the owner's devices
/// asks, this one says so in a notice and, while Ferret here is unlocked,
/// asks in the app: Approve or Decline, then once more to be sure. Locked,
/// the question waits behind the lock screen until it expires.
class PinResetPrompter {
  PinResetPrompter({
    required this.feature,
    required this.lock,
    required this.navigatorKey,
    required this.notifier,
    required this.l10n,
  });

  final PinResetFeature feature;
  final AppLockStatus lock;
  final GlobalKey<NavigatorState> navigatorKey;
  final LocalNotifier notifier;

  /// The strings for notices, in the language picked in Settings.
  final ShellLocalizations Function() l10n;

  final List<StreamSubscription<Object?>> _subscriptions = [];
  final Set<IncomingPinReset> _noticed = Set.identity();
  final Set<IncomingPinReset> _asked = Set.identity();

  static const _noticePrefix = 'app_lock.reset.';

  void start() {
    _subscriptions
      ..add(feature.changes.listen((_) => _sync()))
      ..add(feature.unlockedElsewhere.listen(_onUnlocked));
    lock.addListener(_sync);
    _sync();
  }

  void dispose() {
    lock.removeListener(_sync);
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
  }

  void _sync() {
    final waiting = feature.incoming;
    for (final gone in [..._noticed.where((item) => !waiting.contains(item))]) {
      _noticed.remove(gone);
      unawaited(notifier.cancel('$_noticePrefix${gone.deviceId}'));
    }

    for (final incoming in waiting) {
      if (_noticed.add(incoming)) {
        unawaited(_notice(incoming));
      }
    }

    if (lock.isLocked) {
      return;
    }

    for (final incoming in waiting) {
      if (_asked.add(incoming)) {
        unawaited(_ask(incoming));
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

  Future<void> _ask(IncomingPinReset incoming) async {
    final context = navigatorKey.currentContext;
    if (context == null || !context.mounted) {
      _asked.remove(incoming);
      return;
    }

    final strings = context.shellL10n;
    final name = incoming.deviceName;
    final first = await FerretConfirmDialog.show(
      context,
      title: strings.resetAskTitle(name),
      message: strings.resetAskBody(name),
      negativeText: strings.resetDecline,
      positiveText: strings.resetApprove,
      barrierLabel: strings.cancel,
    );
    if (first == .dismiss || !context.mounted) {
      return;
    }

    if (first == .negative) {
      await feature.answer(incoming.deviceId, approve: false);
      return;
    }

    final sure = await FerretConfirmDialog.show(
      context,
      title: strings.resetConfirmTitle(name),
      message: strings.resetConfirmBody(name),
      negativeText: strings.cancel,
      positiveText: strings.resetConfirmAction,
      barrierLabel: strings.cancel,
    );
    await feature.answer(incoming.deviceId, approve: sure == .positive);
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
}
