import 'dart:ui' show Tristate;

import 'package:core/core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/ui.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/fake_biometrics.dart';
import 'test_app.dart';

void main() {
  testWidgets('a cancelled prompt puts the biometrics switch back', (
    tester,
  ) async {
    final biometrics = FakeBiometrics()..passes = false;
    final made = await tester.runAsync(() async {
      final lock = AppLock(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
        biometrics: biometrics,
      );
      await lock.load();
      await lock.setPin('1234');
      return lock;
    });
    final lock = made ?? (throw StateError('no lock'));
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(const SingleChildScrollView(child: AppLockSettings())),
      ),
    );
    await tester.pump();

    bool isDrawnOn() =>
        tester
            .getSemantics(find.byType(SwitchToggle).last)
            .flagsCollection
            .isToggled ==
        Tristate.isTrue;

    await tester.tap(find.byType(SwitchToggle).last);
    await tester.pumpAndSettle();
    expect(isDrawnOn(), isTrue);

    await tester.enterText(find.byType(EditableText), '1234');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();

    expect(biometrics.prompts, 1);
    expect(lock.biometricsOn, isFalse);
    expect(isDrawnOn(), isFalse);
    semantics.dispose();
  });

  testWidgets('setting a PIN says it was saved, and the hidden row is short', (
    tester,
  ) async {
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await tester.runAsync(lock.load);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(const SingleChildScrollView(child: AppLockSettings())),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(SwitchToggle).first);
    await tester.pumpAndSettle();
    for (var round = 0; round < 2; round++) {
      await tester.enterText(find.byType(EditableText), '1234');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
    }
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();

    expect(lock.isEnabled, isTrue);
    expect(find.text('PIN saved'), findsOneWidget);
    expect(find.text('Lock when hidden'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('a PIN dialog counts a wait down and holds OK until then', (
    tester,
  ) async {
    String? answer = 'open';
    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => PinDialog.show(
              context,
              title: 'Enter your current PIN',
              confirmText: 'Next',
              waitUntil: DateTime.now().add(const Duration(seconds: 30)),
            ).then((value) => answer = value),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Try again in 0:'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), '1234');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(answer, 'open');
    expect(find.text('Enter your current PIN'), findsOneWidget);
  });
}
