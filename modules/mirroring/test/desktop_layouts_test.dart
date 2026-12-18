import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

void main() {
  test('each phone keeps its desktop\'s layout, for the ten phones used '
      'last', () async {
    final settings = MirroringSettings(MemorySettingsStore({}));
    expect(settings.desktopLayout('phone0'), isNull);

    for (var n = 0; n < 12; n++) {
      await settings.setDesktopLayout('phone$n', 'layout $n');
    }
    // Used again: it is the newest.
    await settings.setDesktopLayout('phone2', 'layout 2 again');
    await settings.setDesktopLayout('phone12', 'layout 12');

    expect(settings.desktopLayout('phone2'), 'layout 2 again');
    expect(settings.desktopLayout('phone12'), 'layout 12');
    expect(settings.desktopLayout('phone11'), 'layout 11');
    for (final gone in ['phone0', 'phone1', 'phone3']) {
      expect(settings.desktopLayout(gone), isNull, reason: gone);
    }
    expect(settings.desktopLayout('phone4'), 'layout 4');
  });

  test('clearing the history forgets the layouts too', () async {
    final settings = MirroringSettings(MemorySettingsStore({}));
    await settings.setDesktopLayout('phone', 'layout');

    await settings.clearHistory();

    expect(settings.desktopLayout('phone'), isNull);
  });

  test('a layout that doesn\'t read is no layout', () {
    final settings = MirroringSettings(
      MemorySettingsStore({MirroringSettings.desktopLayoutsKey: '{not json'}),
    );
    expect(settings.desktopLayout('phone'), isNull);
  });
}
