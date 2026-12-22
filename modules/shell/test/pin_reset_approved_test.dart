import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/app_lock.dart';
import 'package:shell/shell.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/linked_pin_reset.dart';

Widget _app(GlobalKey<NavigatorState> navigatorKey) => WidgetsApp(
  navigatorKey: navigatorKey,
  color: const Color(0xFFFFFFFF),
  localizationsDelegates: const [
    ShellLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  supportedLocales: ShellLocalizations.supportedLocales,
  pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
    settings: settings,
    pageBuilder: (context, _, _) => builder(context),
  ),
  home: const SizedBox(),
  builder: (context, navigator) => FluffyTheme(
    data: FluffyThemeData.fallback(),
    child: DefaultTextStyle(
      style: const TextStyle(),
      child: navigator ?? const SizedBox.shrink(),
    ),
  ),
);

class _StuckDeletes extends MemorySecretStore {
  @override
  Future<void> delete(String key) async =>
      throw StateError('The store did not answer');
}

void main() {
  testWidgets('an approval offers a new PIN at once, even when the notice '
      'to the approving device never goes out', (tester) async {
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    late LinkedPinReset link;
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
      link = await LinkedPinReset.start(
        computerFeature: PinResetFeature(lock: lock),
        phoneFeature: PinResetFeature(lock: TestLock(), canApprove: true),
      );
    });
    addTearDown(link.stop);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey));

    final computer = link.computer.feature;
    final phone = link.phone.feature;
    await tester.runAsync(() async {
      final outcome = computer.request('phone-id');
      await pumpEventQueue();
      await phone.answer(phone.incoming.single, approve: true);
      expect(await outcome, PinResetOutcome.approved);
    });
    link.computer.session?.gate = Completer();
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    await tester.runAsync(
      () => AppLockFrame.approved(
        navigatorKey: navigatorKey,
        lock: lock,
        reset: computer,
      ).timeout(const Duration(seconds: 5)),
    );

    expect(lock.isEnabled, isFalse);
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Choose a PIN'), findsOneWidget);
  });

  testWidgets('an approval that comes after the view that asked has closed '
      'offers the new PIN in the view Ferret shows again', (tester) async {
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
    });
    final shown = GlobalKey<NavigatorState>();
    var front = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(shown));

    await tester.runAsync(
      () => AppLockFrame.approved(
        navigatorKey: ActiveNavigatorKey(() => front),
        lock: lock,
        reveal: () async {
          expect(lock.isEnabled, isFalse);
          front = shown;
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Choose a PIN'), findsOneWidget);
  });

  testWidgets('an approval still offers a new PIN when Ferret can\'t be '
      'brought in front', (tester) async {
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey));

    await tester.runAsync(
      () => AppLockFrame.approved(
        navigatorKey: navigatorKey,
        lock: lock,
        reveal: () async => throw StateError('No window'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Choose a PIN'), findsOneWidget);
  });

  testWidgets('an approval whose PIN cannot be removed keeps Ferret locked '
      'and tells the approving device nothing', (tester) async {
    final lock = AppLock(
      secrets: _StuckDeletes(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    late LinkedPinReset link;
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      link = await LinkedPinReset.start(
        computerFeature: PinResetFeature(lock: lock),
        phoneFeature: PinResetFeature(lock: TestLock(), canApprove: true),
      );
    });
    addTearDown(link.stop);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey));
    final computer = link.computer.feature;
    final phone = link.phone.feature;
    await tester.runAsync(() async {
      final outcome = computer.request('phone-id');
      await pumpEventQueue();
      await phone.answer(phone.incoming.single, approve: true);
      expect(await outcome, PinResetOutcome.approved);
    });

    Object? failure;
    await tester.runAsync(() async {
      try {
        await AppLockFrame.approved(
          navigatorKey: navigatorKey,
          lock: lock,
          reset: computer,
        );
      } on Object catch (error) {
        failure = error;
      }
      await pumpEventQueue();
    });
    await tester.pump();

    expect(failure, isStateError);
    expect(lock.isLocked, isTrue);
    expect(lock.isEnabled, isTrue);
    expect(link.computer.session?.sent.whereType<PinResetDone>(), isEmpty);
    expect(find.text('Choose a PIN'), findsNothing);
  });
}
