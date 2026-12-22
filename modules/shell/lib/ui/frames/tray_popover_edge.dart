import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/app/tray_popover_scope.dart';

/// The tray popover's round corners and hairline on Linux, where its window
/// has no frame at all. Windows rounds its own.
class TrayPopoverEdge extends StatelessWidget {
  const TrayPopoverEdge({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != .linux ||
        TrayPopoverScope.maybeOf(context) == null) {
      return child;
    }

    final corner = BorderRadius.circular(Corners.card);
    return DecoratedBox(
      position: .foreground,
      decoration: BoxDecoration(
        borderRadius: corner,
        border: Border.all(color: context.palette.separator),
      ),
      child: ClipRRect(borderRadius: corner, child: child),
    );
  }
}
