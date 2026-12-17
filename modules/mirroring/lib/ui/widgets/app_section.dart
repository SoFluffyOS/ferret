import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A titled row of app tiles in Ferret Desktop's launcher, wrapping to as
/// many lines as it needs.
class AppSection extends StatelessWidget {
  const AppSection({super.key, required this.title, required this.tiles});

  final String title;
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return Padding(
      padding: EdgeInsets.only(bottom: Spacing.d16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: typography.caption1.copyWith(color: palette.mutedText),
            ),
          ),
          Spacing.v6,
          Wrap(spacing: Spacing.d4, runSpacing: Spacing.d4, children: tiles),
        ],
      ),
    );
  }
}
