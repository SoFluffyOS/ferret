import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The raised panel how sending goes shows on. What is in it sits as far
/// in from every edge.
class DropCardPanel extends StatelessWidget {
  const DropCardPanel({
    super.key,
    required this.radius,
    required this.floats,
    required this.child,
  });

  final double radius;

  /// Whether it lies over the page, rather than in room of its own.
  final bool floats;
  final Widget child;

  /// Between the panel's edges and what is in it.
  static double get padding => Spacing.d12;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return DecoratedBox(
      decoration: ShapeDecoration(
        // In dark mode the fill lifts the card off the black page, as a
        // dialog's does. The shadow, a faint glow there, only tells it
        // apart from the cards it floats over.
        color: switch (context.isDark) {
          true => palette.surface,
          false => palette.background,
        },
        shape: Corners.shape(radius),
        shadows: [
          if (floats || !context.isDark)
            BoxShadow(
              color: palette.text.withValues(alpha: 0.16),
              blurRadius: Spacing.d24,
              offset: .new(0, Spacing.d4),
            ),
        ],
      ),
      child: Padding(padding: EdgeInsets.all(padding), child: child),
    );
  }
}
