import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Icons for the sample phone's apps, as Ferret on a paired phone sends
/// them: a small PNG each. Plain stand-ins, a colour and a symbol, not the
/// real apps' icons.
final sampleAppIcons = <String, Uint8List>{};

const _looks = {
  'com.google.calendar': (
    Color(0xff4285f4),
    Color(0xff1a5fd0),
    LucideIcons.calendar,
  ),
  'com.android.camera': (
    Color(0xff5f6368),
    Color(0xff3c4043),
    LucideIcons.camera,
  ),
  'com.android.chrome': (
    Color(0xff34a853),
    Color(0xff1e8e3e),
    LucideIcons.globe,
  ),
  'com.google.drive': (
    Color(0xfffbbc04),
    Color(0xffe8a000),
    LucideIcons.hardDrive,
  ),
  'com.google.gmail': (Color(0xffea4335), Color(0xffc5221f), LucideIcons.mail),
  'com.google.maps': (Color(0xff34a853), Color(0xff188038), LucideIcons.mapPin),
  'com.notion': (Color(0xff37352f), Color(0xff191919), LucideIcons.notebookPen),
  'com.google.photos': (
    Color(0xfff29900),
    Color(0xffd56e0c),
    LucideIcons.image,
  ),
  'com.android.settings': (
    Color(0xff80868b),
    Color(0xff5f6368),
    LucideIcons.settings,
  ),
  'com.slack': (Color(0xff611f69), Color(0xff4a154b), LucideIcons.hash),
  'com.spotify.music': (
    Color(0xff1ed760),
    Color(0xff169c46),
    LucideIcons.music,
  ),
  'com.google.youtube': (
    Color(0xffff0033),
    Color(0xffcc0000),
    LucideIcons.play,
  ),
};

/// Paints [sampleAppIcons]. Call it once the fonts are loaded, outside a
/// test's fake time, where pictures can turn into PNGs.
Future<void> paintSampleAppIcons() async {
  for (final MapEntry(key: package, value: (from, to, glyph))
      in _looks.entries) {
    sampleAppIcons[package] = await _paint(from, to, glyph);
  }
}

Future<Uint8List> _paint(Color from, Color to, IconData glyph) async {
  const size = 96.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final square = Offset.zero & const Size.square(size);
  canvas.drawRSuperellipse(
    RSuperellipse.fromRectAndRadius(square, const Radius.circular(size * .27)),
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [from, to],
      ).createShader(square),
  );
  final symbol = TextPainter(
    text: TextSpan(
      text: String.fromCharCode(glyph.codePoint),
      style: TextStyle(
        fontFamily: glyph.fontFamily,
        package: glyph.fontPackage,
        fontSize: size * .5,
        color: const Color(0xffffffff),
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  symbol.paint(
    canvas,
    Offset((size - symbol.width) / 2, (size - symbol.height) / 2),
  );
  final image = await recorder.endRecording().toImage(96, 96);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  if (bytes == null) {
    throw StateError('The icon could not be painted.');
  }

  return bytes.buffer.asUint8List();
}
