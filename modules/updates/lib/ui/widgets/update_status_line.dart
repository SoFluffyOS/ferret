import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Where the update check stands in About: a line, red when it failed,
/// and one action beside it.
class UpdateStatusLine extends StatelessWidget {
  const UpdateStatusLine({
    super.key,
    required this.text,
    required this.danger,
    required this.action,
  });

  final String text;
  final bool danger;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return GroupedCell(
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: typography.base2.copyWith(
                color: switch (danger) {
                  true => palette.danger,
                  false => palette.mutedText,
                },
              ),
            ),
          ),
          Spacing.h8,
          action,
        ],
      ),
    );
  }
}
