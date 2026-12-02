// Letting phones without Ferret send here: Settings → Files with a row for
// Quick Share and LocalSend, the same page once Quick Share is on, and the
// one-file offer under Do more. Renders into temp/screens as
// `receive_<name>_*.png`. Run from apps/ferret:
//
//   flutter test test/screens/receive_screens_test.dart
// ignore_for_file: depend_on_referenced_packages
@Tags(['screens'])
library;

import 'package:drop/drop.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

import 'screens_test.dart' show appFeatures;
import 'support/screen_fonts.dart';
import 'support/screen_harness.dart';

typedef _Script = Future<void> Function(WidgetTester tester, ScreenRig rig);

final _screens = <String, _Script>{
  'settings_files': (tester, rig) async {
    await rig.open(tester, const SettingsGroupPage(group: .files));
  },
  'settings_files_visible': (tester, rig) async {
    await rig.open(tester, const SettingsGroupPage(group: .files));
    if (!await rig.tapText(tester, 'Show 10 min')) {
      await rig.tapText(tester, 'Allow 10 min');
    }
  },
  'do_more': (tester, rig) async {
    await rig.open(tester, const DoMorePage());
  },
};

/// Ends the 10 minute windows a script opened, so no timer outlives the
/// test.
Future<void> _closeToOtherPhones(WidgetTester tester, ScreenRig rig) =>
    tester.runAsync(() async {
      final drop = rig.engine.feature<DropFeature>();
      await drop?.quickShare.stopReceiving();
      await drop?.localSend.stopReceiving();
    });

void main() {
  setUpAll(loadScreenFonts);
  for (final MapEntry(key: name, value: script) in _screens.entries) {
    for (final size in const [popover, phone]) {
      for (final brightness in Brightness.values) {
        if (brightness == .dark && !size.darkToo) {
          continue;
        }

        testWidgets('receive $name ${size.name} ${brightness.name}', (
          tester,
        ) async {
          setScreen(tester, size, brightness);
          mockPlugins(tester);
          debugDisableShadows = false;
          debugDefaultTargetPlatformOverride = size.platform;
          try {
            final rig = await ScreenRig.create(
              tester,
              features: appFeatures(),
              name: 'MacBook Air',
              tipsDone: true,
            );
            await rig.show(tester);
            await script(tester, rig);
            await rig.capture(tester, 'receive_$name', size, brightness);
            await _closeToOtherPhones(tester, rig);
            await rig.dispose(tester);
          } finally {
            debugDisableShadows = true;
            debugDefaultTargetPlatformOverride = null;
          }
        });
      }
    }
  }
}
