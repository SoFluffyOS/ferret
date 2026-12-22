import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/shell_scope.dart';
import 'package:shell/app/tray_popover_scope.dart';
import 'package:shell/feature/feature.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/app_lock_settings.dart';
import 'package:shell/ui/pages/forgot_pin_page.dart';
import 'package:shell/ui/pages/lock_screen_page.dart';

/// One of Ferret's views while it may be locked: [child] as usual, or,
/// while locked, only the lock screen. The view stays built underneath,
/// so pages and prompts are still there after unlocking, but it isn't
/// drawn, can't be touched or focused, and screen readers don't see it.
///
/// On a phone with a PIN, a plain cover hides everything the moment Ferret
/// leaves the screen, so the app switcher, and the first frame back, show
/// nothing private.
class AppLockFrame extends StatefulWidget {
  const AppLockFrame({
    super.key,
    required this.child,
    this.compact = false,
    this.backGuard,
  });

  final Widget child;

  /// Whether the lock screen leaves out the PIN, for a small view.
  final bool compact;

  /// The view's guard on its navigator, where back is pressed: while
  /// locked, back leaves "Forgot PIN?", or the app from the lock screen.
  final LockBackGuard? backGuard;

  @override
  State<AppLockFrame> createState() => _AppLockFrameState();

  /// Another device approved: the PIN goes, every pairing and all history
  /// stay, and choosing a new PIN comes up right away. The notice to the
  /// approving device isn't awaited: a link that died silently would hold
  /// it, and the offer, forever.
  ///
  /// [reveal] brings Ferret back in front first: the view that asked, such
  /// as the tray popover, may have closed while the other device answered.
  ///
  /// Throws a [StateError] when the PIN couldn't be removed: Ferret stays
  /// locked, and the approving device isn't told it unlocked.
  @visibleForTesting
  static Future<void> approved({
    required GlobalKey<NavigatorState> navigatorKey,
    required AppLock lock,
    PinResetFeature? reset,
    Future<void> Function()? reveal,
  }) async {
    await lock.reset();
    unawaited(reset?.confirmUnlocked());
    try {
      await reveal?.call();
    } on Object catch (error) {
      printWarning('Showing Ferret for the new PIN failed', error);
    }

    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        final here = navigatorKey.currentContext;
        if (here == null || !here.mounted) {
          return;
        }

        unawaited(AppLockSettings.offerNewPin(here, lock));
      })
      ..scheduleFrame();
  }
}

class _AppLockFrameState extends State<AppLockFrame> {
  final _navigator = GlobalKey<NavigatorState>();
  late final AppLifecycleListener _lifecycle;
  bool _isAway = false;

  @override
  void initState() {
    super.initState();
    widget.backGuard?.onBack = _back;
    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
  }

  /// Inactive alone, under the notification shade or a fingerprint prompt,
  /// keeps Ferret in view; the phone's own switcher cover handles the
  /// snapshot taken on the way out.
  void _onLifecycle(AppLifecycleState state) {
    final isAway = switch (state) {
      .resumed => false,
      .hidden || .paused || .detached => true,
      .inactive => _isAway,
    };
    if (isAway == _isAway) {
      return;
    }

    setState(() => _isAway = isAway);
  }

  static bool get _isPhone => switch (defaultTargetPlatform) {
    .android || .iOS => true,
    _ => false,
  };

  @override
  void didUpdateWidget(AppLockFrame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.backGuard != widget.backGuard) {
      oldWidget.backGuard?.onBack = null;
      widget.backGuard?.onBack = _back;
    }
  }

  @override
  void dispose() {
    widget.backGuard?.onBack = null;
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _back() async {
    final navigator = _navigator.currentState;
    if (navigator == null || !await navigator.maybePop()) {
      await SystemNavigator.pop();
    }
  }

  /// Esc on the lock screen in the tray popover: back from "Forgot PIN?",
  /// otherwise the popover closes. Its own keys are out of reach under the
  /// lock.
  Map<ShortcutActivator, VoidCallback> _keys(BuildContext context) {
    final popover = TrayPopoverScope.maybeOf(context);
    if (popover == null) {
      return const {};
    }

    return {
      const SingleActivator(LogicalKeyboardKey.escape): () {
        final navigator = _navigator.currentState;
        if (navigator == null || !navigator.canPop()) {
          popover.onClose();
          return;
        }

        unawaited(navigator.maybePop());
      },
    };
  }

  @override
  Widget build(BuildContext context) {
    final compact = widget.compact;
    final isLocked = context.select<AppLock?, bool>(
      (lock) => lock?.isLocked ?? false,
    );
    final lock = context.read<AppLock?>();
    final isEnabled = context.select<AppLock?, bool>(
      (lock) => lock?.isEnabled ?? false,
    );
    final isCovered = _isAway && isEnabled && _isPhone;

    return Stack(
      fit: .expand,
      children: [
        Offstage(
          offstage: isLocked,
          child: TickerMode(
            enabled: !isLocked,
            child: ExcludeFocus(
              excluding: isLocked,
              child: ExcludeSemantics(
                excluding: isLocked,
                child: widget.child,
              ),
            ),
          ),
        ),
        // The view's own navigator sits under this, out of reach, and the
        // PIN field and the way back in need one of their own.
        if ((isLocked, lock) case (true, final lock?))
          CallbackShortcuts(
            bindings: _keys(context),
            child: Navigator(
              key: _navigator,
              onGenerateRoute: (_) => PageRouteBuilder<void>(
                pageBuilder: (context, _, _) => LockScreenPage(
                  lock: lock,
                  compact: compact,
                  onForgot: switch (compact) {
                    true => null,
                    false => () => _forgot(context, lock),
                  },
                ),
              ),
            ),
          ),
        if (isCovered)
          ExcludeSemantics(
            child: ColoredBox(color: context.palette.background),
          ),
      ],
    );
  }

  /// "Forgot PIN?": approve on another device, or start over. Returns
  /// what to say on the lock screen when neither happened.
  Future<String?> _forgot(BuildContext context, AppLock lock) async {
    final scope = ShellScope.read(context);
    final featureContext = scope.featureContext;
    final engine = featureContext.engine;
    final reset = engine.feature<PinResetFeature>();
    final startOver = StartOver(
      lock: lock,
      features: scope.features,
      featureContext: featureContext,
    );

    return Navigator.of(context).push(
      ferretRoute<String>(
        ForgotPinPage(
          reset: reset,
          approvers: () => switch (reset) {
            final reset? => reset.approversAmong(
              engine.devices,
              engine.displayNameOf,
            ),
            null => const [],
          },
          changes: _merged([engine.deviceChanges, ?reset?.changes]),
          onStartOver: startOver.run,
          onApproved: () => AppLockFrame.approved(
            navigatorKey: featureContext.navigatorKey,
            lock: lock,
            reset: reset,
            reveal: featureContext.reveal,
          ),
        ),
      ),
    );
  }

  static Stream<void> _merged(List<Stream<Object?>> streams) =>
      Stream<void>.multi((listener) {
        final subscriptions = [
          for (final stream in streams)
            stream.listen((_) => listener.add(null)),
        ];
        listener.onCancel = () async {
          for (final subscription in subscriptions) {
            await subscription.cancel();
          }
        };
      });
}
