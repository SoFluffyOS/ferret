import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// One step of an update in About: what it is, why, a bar while it runs,
/// small actions beside the text and the one next step under it.
class UpdateStatusCell extends StatelessWidget {
  const UpdateStatusCell({
    super.key,
    required this.title,
    this.detail,
    this.danger = false,
    this.busy = false,
    this.progress,
    this.actions = const [],
    this.primary,
  });

  final String title;
  final String? detail;

  /// Whether the title says something went wrong.
  final bool danger;

  /// Whether a download or install is under way, which shows the bar.
  final bool busy;

  /// The bar's share done, 0 to 1, or null while it can't tell.
  final double? progress;

  /// Ghost buttons beside the text.
  final List<Widget> actions;

  /// The filled button under the text, for the step the person takes next.
  final Widget? primary;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;
    final titleColor = switch (danger) {
      true => palette.danger,
      false => palette.mutedText,
    };

    return GroupedCell(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        title,
                        style: typography.base2.copyWith(color: titleColor),
                      ),
                      if (detail case final text?) ...[
                        Spacing.v4,
                        Text(
                          text,
                          style: typography.caption1.copyWith(
                            color: palette.mutedText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              for (final action in actions) ...[Spacing.h8, action],
            ],
          ),
          if (busy) ...[
            Spacing.v8,
            FluffyProgressBar(value: progress, minHeight: Spacing.d4),
          ],
          if (primary case final button?) ...[Spacing.v12, button],
        ],
      ),
    );
  }
}
