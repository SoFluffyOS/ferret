import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/ui.dart';

import 'support/fake_biometrics.dart';
import 'test_app.dart';

void main() {
  late AppLock lock;
  late DateTime now;

  Future<void> show(WidgetTester tester) async {
    now = DateTime(2026, 12, 5);
    lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      clock: () => now,
    );
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
    });
    lock.lock();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(
          const AppLockFrame(child: Text('Mom: Dinner at 7?')),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> enter(WidgetTester tester, String pin) async {
    await tester.enterText(find.byType(EditableText), pin);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows only the lock screen while locked', (tester) async {
    await show(tester);

    expect(find.text('Ferret is locked'), findsOneWidget);
    expect(find.text('Mom: Dinner at 7?', skipOffstage: true), findsNothing);
    expect(find.bySemanticsLabel(RegExp('Dinner')), findsNothing);
  });

  testWidgets('a wrong PIN says how many tries are left', (tester) async {
    await show(tester);

    await enter(tester, '0000');

    expect(find.textContaining('4 more tries'), findsOneWidget);
    expect(lock.isLocked, isTrue);
  });

  testWidgets('too many wrong PINs show the wait', (tester) async {
    await show(tester);

    for (var index = 0; index < AppLock.freeTries; index++) {
      await enter(tester, '0000');
    }

    expect(find.textContaining('Try again in 0:30'), findsOneWidget);
    now = now.add(const Duration(seconds: 31));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Try again in'), findsNothing);
  });

  testWidgets('a wait started elsewhere counts down here too', (tester) async {
    await show(tester);

    for (var index = 0; index < AppLock.freeTries; index++) {
      await lock.checkPin('0000');
    }
    await tester.pump();
    expect(find.textContaining('Try again in 0:30'), findsOneWidget);

    now = now.add(const Duration(seconds: 31));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Try again in'), findsNothing);
  });

  testWidgets('the right PIN shows the app again', (tester) async {
    await show(tester);

    await enter(tester, '1234');

    expect(lock.isLocked, isFalse);
    expect(find.text('Ferret is locked'), findsNothing);
    expect(find.text('Mom: Dinner at 7?'), findsOneWidget);
  });

  testWidgets('offers Forgot PIN?', (tester) async {
    await show(tester);

    expect(find.text('Forgot PIN?'), findsOneWidget);
  });

  testWidgets('a lock whose PIN is gone says so and opens to no PIN', (
    tester,
  ) async {
    final secrets = MemorySecretStore();
    final settings = MemorySettingsStore();
    final broken = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await tester.runAsync(() async {
      await broken.load();
      await broken.setPin('1234');
      await secrets.delete(AppLock.pinKey);
      await broken.load();
    });
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: broken,
        child: testApp(const AppLockFrame(child: SizedBox())),
      ),
    );
    await tester.pump();

    expect(find.textContaining("PIN can't be read"), findsOneWidget);
    await tester.enterText(find.byType(EditableText), '1234');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(broken.isLocked, isTrue);
  });

  testWidgets('with biometrics on, the prompt comes by itself once and a '
      'button tries again', (tester) async {
    final biometrics = FakeBiometrics();
    // Made in real time: its PIN checks chain on a future of its own zone.
    final made = await tester.runAsync(() async {
      final lock = AppLock(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
        biometrics: biometrics,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      return lock;
    });
    final withPrompt = made ?? (throw StateError('no lock'));
    withPrompt.lock();
    biometrics.passes = false;
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: withPrompt,
        child: testApp(const AppLockFrame(child: Text('Mom: Dinner at 7?'))),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(biometrics.prompts, 1);
    expect(withPrompt.isLocked, isTrue);
    expect(find.byType(EditableText), findsOneWidget);

    biometrics.passes = true;
    await tester.tap(find.text('Use Touch ID'));
    await tester.pump();
    await tester.pump();

    expect(biometrics.prompts, 2);
    expect(withPrompt.isLocked, isFalse);
  });

  testWidgets('locked while hidden, the prompt waits until Ferret shows', (
    tester,
  ) async {
    final biometrics = FakeBiometrics();
    final made = await tester.runAsync(() async {
      final lock = AppLock(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
        biometrics: biometrics,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      return lock;
    });
    final withPrompt = made ?? (throw StateError('no lock'));
    withPrompt
      ..setHidden(true)
      ..lock();
    biometrics.passes = false;
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: withPrompt,
        child: testApp(const AppLockFrame(child: Text('Mom: Dinner at 7?'))),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(biometrics.prompts, 0, reason: 'nobody sees why it asks');

    withPrompt.setHidden(false);
    await tester.pump();
    await tester.pump();
    expect(biometrics.prompts, 1);

    withPrompt
      ..setHidden(true)
      ..setHidden(false);
    await tester.pump();
    expect(biometrics.prompts, 1, reason: 'once per lock');
  });

  testWidgets('after a start, biometrics wait for the PIN once', (
    tester,
  ) async {
    final biometrics = FakeBiometrics();
    final settings = MemorySettingsStore({AppLock.biometricsKey: true});
    final secrets = MemorySecretStore();
    final restarted = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      biometrics: biometrics,
    );
    await tester.runAsync(() async {
      await restarted.load();
      await restarted.setPin('1234');
      await restarted.load();
    });
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: restarted,
        child: testApp(const AppLockFrame(child: SizedBox())),
      ),
    );
    await tester.pump();

    expect(biometrics.prompts, 0);
    expect(find.text('Use Touch ID'), findsNothing);
    expect(find.textContaining('Enter your PIN once'), findsOneWidget);
  });

  testWidgets('on Android in the background the prompt waits for the front', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final biometrics = FakeBiometrics();
    final made = await tester.runAsync(() async {
      final lock = AppLock(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
        biometrics: biometrics,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      return lock;
    });
    final lock = made ?? (throw StateError('no lock'));
    lock.lock();
    biometrics.passes = false;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      ),
    );
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(const AppLockFrame(child: SizedBox())),
      ),
    );
    await tester.pump();
    expect(biometrics.prompts, 0);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();

    expect(biometrics.prompts, 1);
  });
}
