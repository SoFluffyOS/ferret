import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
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
        // The view's own overlay sits under the navigator, out of reach
        // here, and the PIN field needs one for its cursor and selection.
        if ((isLocked, lock) case (true, final lock?))
          Overlay(
            initialEntries: [
              OverlayEntry(
                builder: (_) => LockScreenPage(lock: lock, compact: compact),
              ),
            ],
          ),
      ],
    );
  }
}
