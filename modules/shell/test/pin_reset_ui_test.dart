import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/linked_pin_reset.dart';

class _Notices implements LocalNotifier {
  final List<LocalNotice> shown = [];

  @override
  Future<void> show(LocalNotice notice) async => shown.add(notice);

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

Widget _app(GlobalKey<NavigatorState> navigatorKey, Widget home) => WidgetsApp(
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
  home: home,
  builder: (context, navigator) => FluffyTheme(
    data: FluffyThemeData.fallback(),
    child: DefaultTextStyle(
      style: const TextStyle(),
      child: navigator ?? const SizedBox.shrink(),
    ),
  ),
);

void main() {
  late TestLock computerLock;
  late TestLock phoneLock;
  late LinkedPinReset link;

  Future<void> start(WidgetTester tester) async {
    computerLock = TestLock()..setLocked(locked: true);
    phoneLock = TestLock();
    await tester.runAsync(() async {
      link = await LinkedPinReset.start(
        computerFeature: PinResetFeature(lock: computerLock),
        phoneFeature: PinResetFeature(lock: phoneLock),
      );
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var round = 0; round < 5; round++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('the computer asks the phone, waits, and goes on once approved', (
    tester,
  ) async {
    await start(tester);
    var approved = false;
    String? notice = 'not back yet';
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    unawaited(
      navigatorKey.currentState
          ?.push<String>(
            PageRouteBuilder(
              pageBuilder: (_, _, _) => ForgotPinPage(
                reset: link.computer.feature,
                approvers: () => [(id: 'phone-id', name: 'Pixel 9')],
                changes: link.computer.feature.changes,
                onStartOver: () async {},
                onApproved: () async => approved = true,
              ),
            ),
          )
          .then((value) => notice = value),
    );
    await settle(tester);

    expect(find.text('Approve on Pixel 9'), findsOneWidget);
    expect(find.text('Start over'), findsOneWidget);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);
    expect(find.text('Waiting for Pixel 9…'), findsOneWidget);

    unawaited(link.phone.feature.answer('computer-id', approve: true));
    await settle(tester);

    expect(approved, isTrue);
    expect(notice, 'not back yet');
  });

  testWidgets('a decline goes back to the lock screen with a message', (
    tester,
  ) async {
    await start(tester);
    String? notice;
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    unawaited(
      navigatorKey.currentState
          ?.push<String>(
            PageRouteBuilder(
              pageBuilder: (_, _, _) => ForgotPinPage(
                reset: link.computer.feature,
                approvers: () => [(id: 'phone-id', name: 'Pixel 9')],
                changes: link.computer.feature.changes,
                onStartOver: () async {},
                onApproved: () async {},
              ),
            ),
          )
          .then((value) => notice = value),
    );
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);

    unawaited(link.phone.feature.answer('computer-id', approve: false));
    await settle(tester);

    expect(notice, 'Pixel 9 said no.');
  });

  testWidgets('the phone asks its own user twice, then approves', (
    tester,
  ) async {
    await start(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    final notices = _Notices();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    final prompter = PinResetPrompter(
      feature: link.phone.feature,
      lock: phoneLock,
      navigatorKey: navigatorKey,
      notifier: notices,
      l10n: () => lookupShellLocalizations(const Locale('en')),
    )..start();
    addTearDown(prompter.dispose);
    PinResetOutcome? outcome;

    unawaited(
      link.computer.feature
          .request('phone-id')
          .then((value) => outcome = value),
    );
    await settle(tester);

    expect(notices.shown.single.title, 'Work PC asks to reset its Ferret PIN');
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    await tester.tap(find.text('Approve'));
    await settle(tester);
    expect(find.text('Unlock Ferret on Work PC?'), findsOneWidget);
    await tester.tap(find.text('Unlock'));
    await settle(tester);

    expect(outcome, PinResetOutcome.approved);
    await settle(tester);
    expect(notices.shown.last.title, 'Ferret on Work PC unlocked');
  });

  testWidgets('a locked phone asks nothing until it is unlocked', (
    tester,
  ) async {
    await start(tester);
    phoneLock.setLocked(locked: true);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    final prompter = PinResetPrompter(
      feature: link.phone.feature,
      lock: phoneLock,
      navigatorKey: navigatorKey,
      notifier: _Notices(),
      l10n: () => lookupShellLocalizations(const Locale('en')),
    )..start();
    addTearDown(prompter.dispose);

    unawaited(link.computer.feature.request('phone-id'));
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsNothing);

    phoneLock.setLocked(locked: false);
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    link.computer.feature.cancel();
    await settle(tester);
  });
}
