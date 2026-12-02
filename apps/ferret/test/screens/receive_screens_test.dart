// Letting phones without Ferret send here: Settings → Files with a row for
// Quick Share and LocalSend, the same page once Quick Share is on, and the
// one-file offer under Do more. Renders into temp/screens as
// `receive_<name>_*.png`. Run from apps/ferret:
//
//   flutter test test/screens/receive_screens_test.dart
// ignore_for_file: depend_on_referenced_packages
@Tags(['screens'])
library;

import 'dart:io';

import 'package:drop/drop.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

import 'screens_test.dart' show appFeatures, phoneFeatures;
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

/// The app as [size] builds it, the Android build at the phone size, with
/// Drop kept off the network: "Show 10 min" and "Allow 10 min" listen on
/// loopback and announce nothing to the Wi-Fi the test runs on.
List<FeatureUi> _features(CaptureSize size) {
  final isPhone = size == phone;
  final base = switch (isPhone) {
    true => phoneFeatures(),
    false => appFeatures(),
  };
  return [
    for (final ui in base)
      switch (ui) {
        DropFeatureUi() => DropFeatureUi(
          feature: DropFeature(
            quickShareOptions: QuickShareOptions(
              bindAddress: InternetAddress.loopbackIPv4,
              advertise: false,
              supported: switch (isPhone) {
                true => false,
                false => null,
              },
              onComputer: switch (isPhone) {
                true => false,
                false => null,
              },
            ),
            localSendOptions: LocalSendOptions(
              port: 0,
              bindAddress: InternetAddress.loopbackIPv4,
              useMulticast: false,
              scanAddresses: false,
            ),
          ),
          describeFolder: () async => switch (isPhone) {
            true => 'Download/Ferret',
            false => 'Downloads › Ferret',
          },
        ),
        _ => ui,
      },
  ];
}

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
          ScreenRig? rig;
          try {
            final opened = await ScreenRig.create(
              tester,
              features: _features(size),
              name: switch (size == phone) {
                true => 'Pixel 7',
                false => 'MacBook Air',
              },
              tipsDone: true,
            );
            rig = opened;
            await opened.show(tester);
            await script(tester, opened);
            await opened.capture(tester, 'receive_$name', size, brightness);
          } finally {
            if (rig case final opened?) {
              await _closeToOtherPhones(tester, opened);
              await opened.dispose(tester);
            }

            debugDisableShadows = true;
            debugDefaultTargetPlatformOverride = null;
          }
        });
      }
    }
  }
}
