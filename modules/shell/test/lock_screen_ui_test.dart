import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/ui.dart';

import 'support/fake_biometrics.dart';
import 'support/flaky_secret_store.dart';
import 'test_app.dart';

void main() {
  late AppLock lock;
  late DateTime now;

  Future<void> show(
    WidgetTester tester, {
    SecretStore? secrets,
    bool compact = false,
    BiometricUnlock? biometrics,
  }) async {
    now = DateTime(2026, 12, 5);
    lock = AppLock(
      secrets: secrets ?? MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      biometrics: biometrics,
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
          AppLockFrame(compact: compact, child: const Text('Mom: Dinner')),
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

  void asPhone(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() {
      tester.view.reset();
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('a wait is announced once while the clock ticks silently', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await show(tester);
    for (var index = 0; index < AppLock.freeTries; index++) {
      await enter(tester, '0000');
    }

    const spoken = 'Too many tries. Try again in 30 seconds.';
    expect(find.bySemanticsLabel(spoken), findsOneWidget);
    expect(find.text('Too many tries. Try again in 0:30.'), findsOneWidget);

    now = now.add(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Too many tries. Try again in 0:28.'), findsOneWidget);
    expect(find.bySemanticsLabel(spoken), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('0:28')), findsNothing);
    semantics.dispose();
  });

  testWidgets('coming back to the front focuses the PIN again', (
    tester,
  ) async {
    await show(tester);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    expect(tester.testTextInput.hasAnyClients, isFalse);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();

    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
  });

  testWidgets('the keyboard pushes Unlock up instead of covering it', (
    tester,
  ) async {
    await show(tester);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();

    final scroll = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView).last,
    );
    expect(scroll.padding?.resolve(.ltr).bottom, greaterThanOrEqualTo(300));
  });

  testWidgets('too few digits say how long a PIN is', (tester) async {
    await show(tester);

    await enter(tester, '12');

    expect(find.text('Use 4 to 6 digits.'), findsOneWidget);
    expect(lock.failures, 0);
  });

  testWidgets('a screen reader hears each key and the PIN field once', (
    tester,
  ) async {
    asPhone(tester);
    final semantics = tester.ensureSemantics();
    await show(tester);

    expect(find.bySemanticsLabel(RegExp(r'^7$')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('7\n7')), findsNothing);
    expect(
      tester.getSemantics(find.byType(EditableText)).label,
      'PIN',
    );
    semantics.dispose();
  });

  testWidgets('a phone types the PIN on its own number pad', (tester) async {
    asPhone(tester);
    final semantics = tester.ensureSemantics();
    await show(tester);

    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.keyboardType, TextInputType.none);
    expect(find.bySemanticsLabel('Delete'), findsOneWidget);

    for (final digit in ['1', '2', '3', '9']) {
      await tester.tap(find.text(digit));
    }
    await tester.tap(find.bySemanticsLabel('Delete'));
    await tester.tap(find.text('4'));
    await tester.pump();
    expect(field.controller.text, '1234');

    await tester.tap(find.text('Unlock'));
    await tester.pump();
    await tester.pump();

    expect(lock.isLocked, isFalse);
    semantics.dispose();
  });

  testWidgets('a computer keeps the typed field and no number pad', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await show(tester);

    expect(find.byType(PinKeypad), findsNothing);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.keyboardType, TextInputType.number);
  });

  testWidgets('a store that did not answer offers to try again', (
    tester,
  ) async {
    final flaky = FlakySecretStore();
    await show(tester, secrets: flaky);
    flaky.failReads = true;
    await tester.runAsync(lock.load);
    await tester.pump();

    expect(lock.isStoreUnavailable, isTrue);
    expect(find.text("Ferret can't read your PIN right now."), findsOneWidget);

    await enter(tester, '1234');
    expect(find.text("Couldn't check the PIN. Try again."), findsOneWidget);

    flaky.failReads = false;
    await tester.tap(find.text('Try again'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();

    expect(lock.isStoreUnavailable, isFalse);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('the shelf says where to unlock', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await show(tester, compact: true);

    expect(
      find.text('Open Ferret from the menu bar to unlock.'),
      findsOneWidget,
    );
    expect(find.byType(EditableText), findsNothing);
  });

  testWidgets('Android names face unlock too', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await show(
      tester,
      biometrics: FakeBiometrics(kind: BiometricKind.fingerprint),
    );
    await tester.runAsync(() async {
      await lock.setBiometrics(on: true);
    });
    await tester.pump();

    expect(find.textContaining('face or fingerprint'), findsOneWidget);
  });
}
