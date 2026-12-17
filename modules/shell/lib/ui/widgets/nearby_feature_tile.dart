import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Something near that a feature can act on without pairing, such as a
/// phone on a cable: its name, how it is here, and what to do with it.
class NearbyFeatureTile extends StatelessWidget {
  const NearbyFeatureTile({super.key, required this.row});

  final FeatureNearbyRow row;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;
    final first = GhostButton(
      mainAxisSize: .min,
      label: row.actionLabel,
      onPressed: row.onAction,
    );
    final second = switch ((row.secondLabel, row.onSecond)) {
      (final label?, final onSecond?) => GhostButton(
        mainAxisSize: .min,
        label: label,
        onPressed: onSecond,
      ),
      _ => null,
    };
    final names = Expanded(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            row.title,
            maxLines: 1,
            overflow: .ellipsis,
            style: typography.base1.copyWith(color: palette.text),
          ),
          Text(
            row.detail,
            maxLines: 1,
            overflow: .ellipsis,
            style: typography.caption1.copyWith(color: palette.mutedText),
          ),
        ],
      ),
    );
    final heading = Row(
      children: [
        Icon(row.icon, size: Spacing.d24, color: palette.text),
        Spacing.h12,
        names,
        if (second == null) ...[Spacing.h12, first],
      ],
    );

    return Padding(
      padding: EdgeInsets.only(bottom: Spacing.d8),
      child: SurfaceCard(
        child: switch (second) {
          null => heading,
          // Two actions get a line of their own, so a narrow window keeps
          // both.
          final second => Column(
            crossAxisAlignment: .stretch,
            children: [
              heading,
              Spacing.v8,
              Wrap(
                alignment: .end,
                spacing: Spacing.d8,
                runSpacing: Spacing.d4,
                children: [first, second],
              ),
            ],
          ),
        },
      ),
    );
  }
}
