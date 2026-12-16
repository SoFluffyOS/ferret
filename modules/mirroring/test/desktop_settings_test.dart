import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

void main() {
  late MirroringSettings settings;

  setUp(() => settings = MirroringSettings(MemorySettingsStore()));

  test('Desktop\'s size starts at 100 % and is kept by name', () async {
    expect(settings.desktopScale, DesktopScale.normal);

    await settings.setDesktopScale(.larger);

    expect(settings.desktopScale, DesktopScale.larger);
  });

  test('a size of 100 % makes one dp one point of this screen', () {
    expect(DesktopScale.normal.dpiFor(2), 320);
    expect(DesktopScale.larger.dpiFor(2), 400);
    expect(DesktopScale.largest.dpiFor(1), 240);
  });

  test('recent apps are per phone, newest first, eight at most', () async {
    for (var index = 0; index < 10; index++) {
      await settings.addDesktopRecent('pixel', 'app.$index');
    }
    await settings.addDesktopRecent('galaxy', 'app.galaxy');
    await settings.addDesktopRecent('pixel', 'app.5');

    final recent = settings.desktopRecent('pixel');
    expect(recent.first, 'app.5');
    expect(recent, hasLength(MirroringSettings.desktopRecentLength));
    expect(recent.where((app) => app == 'app.5'), hasLength(1));
    expect(settings.desktopRecent('galaxy'), ['app.galaxy']);
  });

  test(
    'Start over forgets the apps Desktop opened, not the favourites',
    () async {
      await settings.addDesktopRecent('pixel', 'com.android.chrome');
      await settings.setDesktopFavourite('pixel', 'com.slack', favourite: true);

      await settings.clearHistory();

      expect(settings.desktopRecent('pixel'), isEmpty);
      expect(settings.desktopFavourites('pixel'), ['com.slack']);
    },
  );
}
