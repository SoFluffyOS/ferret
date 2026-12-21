import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

void main() {
  test('each of Ferret\'s wallpapers has its own id and a name', () {
    final ids = {for (final wallpaper in FerretWallpapers.all) wallpaper.id};
    expect(ids, hasLength(FerretWallpapers.all.length));
    for (final wallpaper in FerretWallpapers.all) {
      expect(wallpaper.label, isNotEmpty);
    }
  });

  testWidgets('each draws in light and dark, on a phone, a laptop and a wide '
      'screen, with the ferret in the middle', (t) async {
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final size in const [
      Size(400, 860),
      Size(1440, 900),
      Size(3440, 1440),
    ]) {
      t.view.physicalSize = size;
      for (final wallpaper in FerretWallpapers.all) {
        for (final dark in [true, false]) {
          await t.pumpWidget(
            DesktopApp(
              home: Builder(
                builder: (context) => wallpaper.draw(context, dark),
              ),
            ),
          );
          expect(t.takeException(), isNull);
          final glyph = find.byType(FerretGlyph);
          expect(glyph, findsOneWidget);
          expect(
            (t.getCenter(glyph).dx - size.width / 2).abs(),
            lessThan(1),
            reason: '${wallpaper.id} at $size',
          );
        }
      }
    }
  });

  test('OLED is true black whatever the theme', () {
    expect(FerretWallpapers.oled.backdrop(true), const Color(0xff000000));
    expect(FerretWallpapers.oled.backdrop(false), const Color(0xff000000));
  });
}
