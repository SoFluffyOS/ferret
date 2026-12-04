import 'dart:typed_data';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// One clip in Recent clips: what it holds (or a cover when previews are
/// hidden), where it came from, and Copy.
class RecentClipRow extends StatelessWidget {
  const RecentClipRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.copyLabel,
    required this.isCopied,
    required this.onCopy,
    this.onDragStart,
    this.image,
  });

  final IconData icon;

  /// A copied picture, shown small in place of [icon]. Null for text and
  /// links, which show themselves in [title], and while previews are hidden.
  final Uint8List? image;

  static double get thumbSize => Spacing.d44;
  final String title;
  final String subtitle;

  /// "Copy", or "Copied" once [isCopied].
  final String copyLabel;
  final bool isCopied;
  final VoidCallback onCopy;

  /// A drag began on the row: the clip goes out to another app. Null when
  /// it can't, such as while previews are hidden.
  final VoidCallback? onDragStart;

  @override
  Widget build(BuildContext context) {
    final row = _row();
    final onDragStart = this.onDragStart;
    if (onDragStart == null) {
      return row;
    }

    return GestureDetector(onPanStart: (_) => onDragStart(), child: row);
  }

  Widget _row() => GroupedRow(
    leading: switch (image) {
      final image? => _Thumb(image, fallback: _icon()),
      null => _icon(),
    },
    title: title,
    titleMaxLines: 2,
    subtitle: subtitle,
    trailing: GhostButton(
      mainAxisSize: .min,
      label: copyLabel,
      enable: !isCopied,
      onPressed: onCopy,
    ),
  );

  Widget _icon() => IconTile(icon: icon, color: PlaceColor.blue);
}

/// A copied picture, decoded only as big as it shows.
class _Thumb extends StatelessWidget {
  const _Thumb(this.image, {required this.fallback});

  final Uint8List image;

  /// Shown when the picture can't be decoded.
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    final size = RecentClipRow.thumbSize;
    // Wide enough that even a 4:1 screenshot, cropped to a square, still
    // has a pixel for every dot of its height.
    final pixels = (size * MediaQuery.devicePixelRatioOf(context) * 4).round();

    return ClipPath(
      clipper: ShapeBorderClipper(shape: Corners.shape(Corners.tile)),
      child: Image.memory(
        image,
        width: size,
        height: size,
        fit: .cover,
        cacheWidth: pixels,
        gaplessPlayback: true,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
