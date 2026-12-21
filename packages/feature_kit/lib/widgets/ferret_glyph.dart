import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The ferret alone, cream with its dark mask, without the plate: for a
/// sable or dark background. Rendered from `branding/`. Decorative.
class FerretGlyph extends StatelessWidget {
  const FerretGlyph({super.key, required this.width});

  /// Its width; the height follows the glyph's shape ([aspect]).
  final double width;

  /// The glyph's height over its width.
  static const aspect = 711 / 460;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        height: width * aspect,
        child: const ImageView(
          'assets/ferret_glyph.svg',
          fit: .contain,
          assetPackage: 'feature_kit',
        ),
      ),
    );
  }
}
