import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A line over Ferret Desktop's launcher that says why an app didn't open,
/// until it is dismissed.
class DesktopNotice extends StatelessWidget {
  const DesktopNotice({
    super.key,
    required this.title,
    required this.body,
    required this.dismissLabel,
    required this.onDismiss,
  });

  final String title;
  final String body;
  final String dismissLabel;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return Container(
      padding: EdgeInsets.all(Spacing.d12),
      decoration: BoxDecoration(
        color: palette.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(Spacing.d12),
      ),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Icon(LucideIcons.layers, size: Spacing.d20, color: palette.warning),
          Spacing.h12,
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title,
                  style: typography.base2.copyWith(color: palette.text),
                ),
                Spacing.v4,
                Text(
                  body,
                  style: typography.caption1.copyWith(color: palette.mutedText),
                ),
              ],
            ),
          ),
          HeaderIconButton(
            icon: LucideIcons.x,
            tooltip: dismissLabel,
            onTap: onDismiss,
          ),
        ],
      ),
    );
  }
}
