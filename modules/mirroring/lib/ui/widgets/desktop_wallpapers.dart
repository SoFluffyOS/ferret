import 'dart:math' as math;

import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';

/// Ferret Desktop's own wallpapers. Each has the ferret in the middle, in
/// its sable disc, in Ferret's colours: sable in dark, cream in light. They
/// are flat shapes drawn once for the screen's size: nothing runs while
/// they show.
abstract final class FerretWallpapers {
  /// Faint trails of paw prints crossing the screen past the ferret. The
  /// default.
  static const tracks = DesktopWallpaper(
    id: 'ferret.tracks',
    label: _tracksLabel,
    draw: _tracksDraw,
    backdrop: _ground,
  );

  /// Big faint paw prints in an even pattern.
  static const paws = DesktopWallpaper(
    id: 'ferret.paws',
    label: _pawsLabel,
    draw: _pawsDraw,
    backdrop: _ground,
  );

  /// Your devices as dots on orbits round the ferret.
  static const relay = DesktopWallpaper(
    id: 'ferret.relay',
    label: _relayLabel,
    draw: _relayDraw,
    backdrop: _ground,
  );

  /// True black with the ferret alone, for an OLED screen: almost every
  /// pixel stays off, and nothing bright stays still long enough to burn
  /// in.
  static const oled = DesktopWallpaper(
    id: 'ferret.oled',
    label: _oledLabel,
    draw: _oledDraw,
    backdrop: _black,
  );

  static const all = [tracks, paws, relay, oled];
}

const _sable = Color(0xff2b2320);
const _cream = Color(0xfff5ebdc);
const _amber = Color(0xffe39a33);
const _paper = Color(0xffefe6d8);
const _black = _blackOf;
const _oledBlack = Color(0xff000000);

Color _blackOf(bool dark) => _oledBlack;

/// The ground: the icon's sable plate in dark, the ferret's fur in light.
Color _ground(bool dark) => switch (dark) {
  true => _sable,
  false => _paper,
};

String _tracksLabel() => platformMirroringL10n().desktopWallpaperTracks;
String _pawsLabel() => platformMirroringL10n().desktopWallpaperPaws;
String _relayLabel() => platformMirroringL10n().desktopWallpaperRelay;
String _oledLabel() => platformMirroringL10n().desktopWallpaperOled;

Widget _tracksDraw(BuildContext context, bool dark) =>
    _FerretWallpaper(look: _Look.tracks, dark: dark);
Widget _pawsDraw(BuildContext context, bool dark) =>
    _FerretWallpaper(look: _Look.paws, dark: dark);
Widget _relayDraw(BuildContext context, bool dark) =>
    _FerretWallpaper(look: _Look.relay, dark: dark);
Widget _oledDraw(BuildContext context, bool dark) =>
    const _FerretWallpaper(look: _Look.oled, dark: true);

enum _Look { tracks, paws, relay, oled }

/// The size things are drawn at: a 1080-point-high screen draws them at 1.
double _unitOf(Size size) => size.shortestSide / 1080;

/// The disc's radius at [unit].
double _radiusAt(double unit) => 104 * unit;

class _FerretWallpaper extends StatelessWidget {
  const _FerretWallpaper({required this.look, required this.dark});
  final _Look look;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, box) {
            final size = box.biggest;
            if (size.isInfinite || size.isEmpty) {
              return const SizedBox.shrink();
            }

            final unit = _unitOf(size);
            final oled = look == _Look.oled;
            final ground = switch (oled) {
              true => _oledBlack,
              false => _ground(dark),
            };
            return ColoredBox(
              color: ground,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(painter: _PatternPainter(look, dark)),
                  Center(
                    child: _FerretDisc(
                      radius: _radiusAt(unit),
                      dark: dark,
                      oled: oled,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// The ferret popping up out of its sable disc, as on the app icon, with a
/// halo that sets it apart from the ground. On OLED black it has no disc,
/// only a thin amber ring, and is dimmed a little.
class _FerretDisc extends StatelessWidget {
  const _FerretDisc({
    required this.radius,
    required this.dark,
    required this.oled,
  });
  final double radius;
  final bool dark, oled;

  /// The glyph's width and its top, from the disc's top, over the radius.
  static const _glyphWidth = 1.283;
  static const _glyphTop = .2115;

  @override
  Widget build(BuildContext context) {
    final halo = switch (dark) {
      true => const Color(0xff3a2f2a),
      false => const Color(0xfffbf7f0),
    };
    final edge = switch (oled) {
      true => BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _amber.withValues(alpha: .55), width: 2),
      ),
      false => BoxDecoration(shape: BoxShape.circle, color: halo),
    };
    final glyphWidth = radius * _glyphWidth;
    final glyph = Stack(
      children: [
        Positioned(
          top: radius * _glyphTop,
          left: radius - glyphWidth / 2,
          child: FerretGlyph(width: glyphWidth),
        ),
      ],
    );
    final disc = ClipOval(
      child: SizedBox.square(
        dimension: radius * 2,
        child: ColoredBox(
          color: switch (oled) {
            true => _oledBlack,
            false => _sable,
          },
          child: switch (oled) {
            true => Opacity(opacity: .78, child: glyph),
            false => glyph,
          },
        ),
      ),
    );
    return SizedBox.square(
      dimension: (radius + 10) * 2,
      child: DecoratedBox(
        decoration: edge,
        child: Center(child: disc),
      ),
    );
  }
}

class _PatternPainter extends CustomPainter {
  const _PatternPainter(this.look, this.dark);
  final _Look look;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }

    switch (look) {
      case _Look.tracks:
        _tracks(canvas, size);
        _spotlight(canvas, size);
      case _Look.paws:
        _tile(canvas, size);
        _spotlight(canvas, size);
      case _Look.relay:
        _orbits(canvas, size);
      case _Look.oled:
        return;
    }
  }

  Color get _pawColor => switch (dark) {
    true => _cream.withValues(alpha: .045),
    false => _sable.withValues(alpha: .05),
  };

  /// Three parallel trails of steps, left and right feet in turn, heading
  /// up and to the right past the ferret, which keeps a clear space.
  void _tracks(Canvas canvas, Size size) {
    final unit = _unitOf(size);
    final centre = size.center(Offset.zero);
    final clear = _radiusAt(unit) * 2.4;
    final paint = Paint()..color = _pawColor;
    const angle = -30 * math.pi / 180;
    final along = Offset(math.cos(angle), math.sin(angle));
    final across = Offset(-along.dy, along.dx);
    // Where each trail starts, on a 1920 × 1080 screen.
    const starts = [Offset(-160, 700), Offset(200, 1200), Offset(900, 1240)];
    final scale = Offset(size.width / 1920, size.height / 1080);
    for (final start in starts) {
      final origin = Offset(start.dx * scale.dx, start.dy * scale.dy);
      for (var step = 0; step < 24; step++) {
        final side = switch (step.isOdd) {
          true => 1.0,
          false => -1.0,
        };
        final at =
            origin + along * (step * 150 * unit) + across * (34 * unit * side);
        if ((at - centre).distance < clear || _off(at, size, 80 * unit)) {
          continue;
        }

        _paw(canvas, paint, at, angle + math.pi / 2, 2.2 * unit);
      }
    }
  }

  /// An even, staggered tile of prints, each turned a little.
  void _tile(Canvas canvas, Size size) {
    final unit = _unitOf(size);
    final centre = size.center(Offset.zero);
    final clear = _radiusAt(unit) * 2.6;
    final paint = Paint()..color = _pawColor;
    final random = math.Random(7);
    final across = 320 * unit;
    final down = 270 * unit;
    for (var row = -1; row * down < size.height + down; row++) {
      final shift = switch (row.isOdd) {
        true => across / 2,
        false => 0.0,
      };
      for (var column = -1; column * across < size.width + across; column++) {
        final turn = (random.nextDouble() * 70 - 35) * math.pi / 180;
        final at = Offset(column * across + shift, row * down);
        if ((at - centre).distance < clear) {
          continue;
        }

        _paw(canvas, paint, at, turn, 1.8 * unit);
      }
    }
  }

  /// Tilted orbits round the ferret, with the devices on them as amber and
  /// cream dots.
  void _orbits(Canvas canvas, Size size) {
    final unit = _unitOf(size);
    final centre = size.center(Offset.zero);
    final line = switch (dark) {
      true => _cream,
      false => _sable,
    };
    final orbit = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * unit
      ..color = line.withValues(alpha: .22);
    // Each orbit's width, height and tilt in degrees, at a unit of 1.
    const orbits = [
      (210.0, 70.0, -18.0),
      (330.0, 120.0, 24.0),
      (470.0, 170.0, -8.0),
      (640.0, 230.0, 14.0),
    ];
    // Where each dot is along its orbit, its colour and its radius.
    final dots = [
      (.15, _amber, 10.0),
      (.62, line, 7.0),
      (.35, _amber, 8.0),
      (.85, line, 9.0),
      (.5, _amber, 12.0),
      (.05, line, 6.0),
      (.72, _amber, 7.0),
    ];
    for (final (index, (width, height, tilt)) in orbits.indexed) {
      canvas
        ..save()
        ..translate(centre.dx, centre.dy)
        ..rotate(tilt * math.pi / 180);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: width * 2 * unit,
          height: height * 2 * unit,
        ),
        orbit,
      );
      for (final (along, colour, radius) in dots.skip(index).take(2)) {
        final turn = 2 * math.pi * (along + index * .13);
        canvas.drawCircle(
          Offset(
            width * unit * math.cos(turn),
            height * unit * math.sin(turn),
          ),
          radius * unit,
          Paint()..color = colour,
        );
      }
      canvas.restore();
    }
  }

  /// A soft light round the ferret, so it stands out from the prints.
  void _spotlight(Canvas canvas, Size size) {
    final light = switch (dark) {
      true => const Color(0xff3b2f29),
      false => const Color(0xfffffbf5),
    };
    final centre = size.center(Offset.zero);
    final radius = _radiusAt(_unitOf(size)) * 3.2;
    canvas.drawCircle(
      centre,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [light, light.withValues(alpha: 0)],
        ).createShader(Rect.fromCircle(center: centre, radius: radius)),
    );
  }

  /// Whether [point] is more than [margin] off the screen.
  static bool _off(Offset point, Size size, double margin) =>
      point.dx < -margin ||
      point.dy < -margin ||
      point.dx > size.width + margin ||
      point.dy > size.height + margin;

  /// One paw print at [at], toes towards [turn], [scale] times its size.
  static void _paw(
    Canvas canvas,
    Paint paint,
    Offset at,
    double turn,
    double scale,
  ) {
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(turn)
      ..scale(scale);
    final pad = Path()
      ..moveTo(0, -2)
      ..cubicTo(16, -2, 26, 12, 24, 22)
      ..cubicTo(22, 32, 10, 30, 0, 30)
      ..cubicTo(-10, 30, -22, 32, -24, 22)
      ..cubicTo(-26, 12, -16, -2, 0, -2)
      ..close();
    canvas.drawPath(pad, paint);
    // Each toe's centre, half-width, half-height and lean in degrees.
    const toes = [
      (-24.0, -16.0, 7.0, 9.5, -25.0),
      (-9.0, -28.0, 7.0, 10.0, -8.0),
      (9.0, -28.0, 7.0, 10.0, 8.0),
      (24.0, -16.0, 7.0, 9.5, 25.0),
    ];
    for (final (x, y, width, height, lean) in toes) {
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(lean * math.pi / 180);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: width * 2,
          height: height * 2,
        ),
        paint,
      );
      canvas.restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PatternPainter oldDelegate) =>
      oldDelegate.look != look || oldDelegate.dark != dark;
}
