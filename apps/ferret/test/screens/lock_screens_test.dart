// The Ferret PIN: the lock screen every view shows while Ferret is locked
// (after a wrong PIN, and while too many tries make it wait), the way
// back in behind Forgot PIN?, and the settings card. Renders into temp/screens as `lock_<name>_*.png`. Run
// from apps/ferret:
//
//   flutter test test/screens/lock_screens_test.dart
// ignore_for_file: depend_on_referenced_packages
@Tags(['screens'])
library;

import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

import 'screens_test.dart' show appFeatures, phoneFeatures;
import 'support/ios_features.dart';
import 'support/screen_fonts.dart';
import 'support/screen_harness.dart';

typedef _Script = Future<void> Function(
  WidgetTester tester,
  ScreenRig rig,
  AppLock lock,
);

Future<void> _wrongPin(WidgetTester tester, int times) async {
  for (var index = 0; index < times; index++) {
    await tester.enterText(find.byType(EditableText), '0000');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
  }
}

final Map<String, _Script> _screens = {
  'locked': (tester, rig, lock) async {
    lock.lock();
    await rig.settle(tester);
  },
  'wrong': (tester, rig, lock) async {
    lock.lock();
    await rig.settle(tester);
    await _wrongPin(tester, 2);
    await rig.settle(tester);
  },
  'wait': (tester, rig, lock) async {
    lock.lock();
    await rig.settle(tester);
    await _wrongPin(tester, AppLock.freeTries);
    await rig.settle(tester);
  },
  'forgot': (tester, rig, lock) async {
    lock.lock();
    await rig.settle(tester);
    final page = find.byType(LockScreenPage).first;
    final label = tester.element(page).shellL10n.lockForgot;
    expect(await rig.tapText(tester, label), isTrue);
    expect(find.byType(ForgotPinPage), findsOneWidget);
  },
  'settings': (tester, rig, lock) async {
    await rig.open(tester, const ThisDeviceSettingsPage());
    final page = find.byType(ThisDeviceSettingsPage);
    final card = find.text(tester.element(page).shellL10n.appLockTitle);
    if (card.evaluate().isNotEmpty) {
      await tester.ensureVisible(card);
    }
    await rig.settle(tester);
  },
};

void main() {
  setUpAll(loadScreenFonts);

  for (final MapEntry(key: name, value: script) in _screens.entries) {
    for (final size in sizes) {
      for (final brightness in Brightness.values) {
        if (brightness == .dark && !size.darkToo) {
          continue;
        }

        testWidgets('lock $name ${size.name} ${brightness.name}', (
          tester,
        ) async {
          setScreen(tester, size, brightness);
          mockPlugins(tester);
          debugDefaultTargetPlatformOverride = size.platform;
          try {
            final lock = AppLock(
              secrets: MemorySecretStore(),
              settings: MemorySettingsStore(),
              hasher: const PinHasher(iterations: 10, onIsolate: false),
            );
            await tester.runAsync(() async {
              await lock.load();
              await lock.setPin('1234');
            });
            final rig = await ScreenRig.create(
              tester,
              features: switch (size) {
                phone => phoneFeatures(),
                iphone => iosFeatures(),
                _ => appFeatures(),
              },
              tipsDone: true,
              asPhone: size == phone,
              asIphone: size == iphone,
              appLock: lock,
            );
            await rig.show(tester);
            await script(tester, rig, lock);
            await rig.capture(tester, 'lock_$name', size, brightness);
            await rig.dispose(tester);
          } finally {
            debugDefaultTargetPlatformOverride = null;
          }
        });
      }
    }
  }
}
