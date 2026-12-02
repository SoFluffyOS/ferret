// Sending once to a Ferret device that isn't paired: the offer waiting
// under Needs you with the six digits to compare, the same offer opened,
// and the sender's side asking to check the code there. Renders into
// temp/screens as `guest_<name>_*.png`. Run from apps/ferret:
//
//   flutter test test/screens/guest_screens_test.dart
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

const _megabyte = 1024 * 1024;
const _guestId = 'k4zoxszrvz3lecmq';

const _photos = [
  TransferFile(name: 'IMG_2041.jpg', size: 3 * _megabyte, mime: 'image/jpeg'),
  TransferFile(name: 'IMG_2042.jpg', size: 4 * _megabyte, mime: 'image/jpeg'),
  TransferFile(name: 'IMG_2043.jpg', size: 2 * _megabyte, mime: 'image/jpeg'),
];

Future<void> _put(WidgetTester tester, ScreenRig rig, Transfer transfer) =>
    tester.runAsync(() async {
      rig.engine.feature<DropFeature>()?.registry.put(transfer);
    });

Transfer _incoming() => Transfer(
  id: 'guest-in',
  direction: .incoming,
  deviceId: _guestId,
  deviceName: 'Anna’s laptop',
  files: _photos,
  status: .waiting,
  startedAt: DateTime.now(),
  needsAnswer: true,
  guestCode: '482913',
);

Transfer _outgoing() => Transfer(
  id: 'guest-out',
  direction: .outgoing,
  deviceId: _guestId,
  deviceName: 'Anna’s laptop',
  files: _photos,
  status: .waiting,
  startedAt: DateTime.now(),
  guestCode: '482913',
);

final _screens = <String, _Script>{
  'offer': (tester, rig) async {
    await _put(tester, rig, _incoming());
    await rig.settle(tester);
  },
  'offer_details': (tester, rig) async {
    await _put(tester, rig, _incoming());
    await rig.settle(tester);
    await rig.tapText(tester, 'Anna’s laptop wants to send');
  },
  'sending': (tester, rig) async {
    await _put(tester, rig, _outgoing());
    await rig.open(tester, const ActivityPage());
  },
  // The offer, turned down here: Activity says this device said no.
  'declined': (tester, rig) async {
    await _put(
      tester,
      rig,
      _incoming().copyWith(
        status: .cancelled,
        failure: .declined,
        needsAnswer: false,
      ),
    );
    await rig.open(tester, const ActivityPage());
  },
};

void main() {
  setUpAll(loadScreenFonts);
  for (final MapEntry(key: name, value: script) in _screens.entries) {
    for (final size in const [popover, phone]) {
      for (final brightness in Brightness.values) {
        if (brightness == .dark && !size.darkToo) {
          continue;
        }

        testWidgets('guest $name ${size.name} ${brightness.name}', (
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
            await rig.capture(tester, 'guest_$name', size, brightness);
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
