import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A phone app's icon as the phone drew it, or its first letter on a
/// tinted tile when it came over adb, which has no icons.
class AppIcon extends StatelessWidget {
  const AppIcon({super.key, required this.app, required this.size});

  /// The letter's size, against the tile's.
  static const letterScale = 0.45;

  final PhoneApp app;
  final double size;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;
    final initial = app.label.characters.firstOrNull?.toUpperCase() ?? '?';

    final content = switch (app.icon) {
      final bytes? => Image.memory(
        bytes,
        width: size,
        height: size,
        fit: .contain,
        gaplessPlayback: true,
      ),
      null => Container(
        width: size,
        height: size,
        alignment: .center,
        decoration: BoxDecoration(
          color: palette.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(size / 4),
        ),
        // Part of the icon, not text: it fits its tile at any size and
        // text scale.
        child: Text(
          initial,
          textScaler: .noScaling,
          style: typography.base1.copyWith(
            color: palette.link,
            fontSize: size * letterScale,
            height: 1,
          ),
        ),
      ),
    };

    // The name is said next to it.
    return ExcludeSemantics(child: content);
  }
}
