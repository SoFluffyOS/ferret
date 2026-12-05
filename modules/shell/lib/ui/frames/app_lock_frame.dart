import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/shell_scope.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/pages/forgot_pin_page.dart';
import 'package:shell/ui/pages/lock_screen_page.dart';

/// One of Ferret's views while it may be locked: [child] as usual, or,
/// while locked, only the lock screen. The view stays built underneath,
/// so pages and prompts are still there after unlocking, but it isn't
/// drawn, can't be touched or focused, and screen readers don't see it.
class AppLockFrame extends StatelessWidget {
  const AppLockFrame({super.key, required this.child, this.compact = false});

  final Widget child;

  /// Whether the lock screen leaves out the PIN, for a small view.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isLocked = context.select<AppLock?, bool>(
      (lock) => lock?.isLocked ?? false,
    );
    final lock = context.read<AppLock?>();

    return Stack(
      fit: .expand,
      children: [
        Offstage(
          offstage: isLocked,
          child: TickerMode(
            enabled: !isLocked,
            child: ExcludeFocus(
              excluding: isLocked,
              child: ExcludeSemantics(excluding: isLocked, child: child),
            ),
          ),
        ),
        // The view's own navigator sits under this, out of reach, and the
        // PIN field and the way back in need one of their own.
        if ((isLocked, lock) case (true, final lock?))
          Navigator(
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
      ],
    );
  }

  void _forgot(BuildContext context, AppLock lock) {
    final scope = ShellScope.read(context);
    final startOver = StartOver(
      lock: lock,
      features: scope.features,
      featureContext: scope.featureContext,
    );
    unawaited(
      Navigator.of(context).push(
        ferretRoute<void>(ForgotPinPage(onStartOver: startOver.run)),
      ),
    );
  }
}
