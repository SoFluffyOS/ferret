import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Over a device's screen while files are dragged on it: the screen dims
/// under one card that says where they go, and [body] what happens to
/// them there. The look of a window pane's drop card.
class StageDropCard extends StatelessWidget {
  const StageDropCard({super.key, required this.title, this.body});

  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return ColoredBox(
      color: palette.background.withValues(alpha: 0.7),
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(Spacing.d16),
          child: Semantics(
            liveRegion: true,
            child: SurfaceCard(
              padding: EdgeInsets.symmetric(
                horizontal: Spacing.d24,
                vertical: Spacing.d16,
              ),
              child: Row(
                mainAxisSize: .min,
                children: [
                  Icon(
                    LucideIcons.upload,
                    size: Spacing.d24,
                    color: palette.text,
                  ),
                  Spacing.h12,
                  Flexible(
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          title,
                          style: typography.base1.copyWith(
                            color: palette.text,
                            fontWeight: .w600,
                          ),
                        ),
                        if (body case final body?) ...[
                          Spacing.v4,
                          Text(
                            body,
                            style: typography.caption1.copyWith(
                              color: palette.mutedText,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
