import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/fake_biometrics.dart';
import 'support/flaky_secret_store.dart';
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
  late AppLock phoneLock;
  late FakeBiometrics phoneBiometrics;
  late LinkedPinReset link;

  /// The phone's lock is a real one, made in real time: its PIN checks
  /// chain on a future of its own zone.
  Future<void> start(
    WidgetTester tester, {
    String? phonePin,
    bool phoneSecured = true,
    List<Duration>? cooldowns,
    SecretStore? phoneSecrets,
  }) async {
    computerLock = TestLock()..setLocked(locked: true);
    phoneBiometrics = FakeBiometrics(secured: phoneSecured);
    await tester.runAsync(() async {
      phoneLock = AppLock(
        secrets: phoneSecrets ?? MemorySecretStore(),
        settings: MemorySettingsStore(),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
        biometrics: phoneBiometrics,
      );
      await phoneLock.load();
      if (phonePin case final pin?) {
        await phoneLock.setPin(pin);
      }

      link = await LinkedPinReset.start(
        computerFeature: switch (cooldowns) {
          final waits? => PinResetFeature(lock: computerLock, cooldowns: waits),
          null => PinResetFeature(lock: computerLock),
        },
        phoneFeature: PinResetFeature(lock: phoneLock, canApprove: true),
      );
    });
    addTearDown(link.stop);
  }

  Future<PinResetPrompter> prompt(
    WidgetTester tester,
    GlobalKey<NavigatorState> navigatorKey,
    LocalNotifier notices,
  ) async {
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    final prompter = PinResetPrompter(
      feature: link.phone.feature,
      lock: phoneLock,
      biometrics: phoneBiometrics,
      navigatorKey: navigatorKey,
      notifier: notices,
      l10n: () => lookupShellLocalizations(const Locale('en')),
    )..start();
    addTearDown(prompter.dispose);
    return prompter;
  }

  PinResetOutcome? asked;
  void ask() {
    asked = null;
    unawaited(
      link.computer.feature.request('phone-id').then((value) => asked = value),
    );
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
    expect(find.text('Check Pixel 9 and tap Approve.'), findsOneWidget);

    unawaited(
      link.phone.feature.answer(
        link.phone.feature.incoming.single,
        approve: true,
      ),
    );
    await settle(tester);

    expect(approved, isTrue);
    expect(notice, 'not back yet');
  });

  testWidgets('an approval whose PIN cannot be removed goes back to the lock '
      'screen and says so', (tester) async {
    await start(tester);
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
                onApproved: () async =>
                    throw StateError('The Ferret PIN could not be removed'),
              ),
            ),
          )
          .then((value) => notice = value),
    );
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);

    unawaited(
      link.phone.feature.answer(
        link.phone.feature.incoming.single,
        approve: true,
      ),
    );
    await settle(tester);

    expect(notice, "Couldn't check the PIN. Try again.");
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

    unawaited(
      link.phone.feature.answer(
        link.phone.feature.incoming.single,
        approve: false,
      ),
    );
    await settle(tester);

    expect(notice, 'Pixel 9 said no.');
  });

  Future<String?> Function() openForgot(
    WidgetTester tester,
    GlobalKey<NavigatorState> navigatorKey, {
    List<PinResetApprover> approvers = const [
      (id: 'phone-id', name: 'Pixel 9'),
    ],
  }) {
    String? notice = 'not back yet';
    unawaited(
      navigatorKey.currentState
          ?.push<String>(
            PageRouteBuilder(
              pageBuilder: (_, _, _) => ForgotPinPage(
                reset: link.computer.feature,
                approvers: () => approvers,
                changes: link.computer.feature.changes,
                onStartOver: () async {},
                onApproved: () async {},
              ),
            ),
          )
          .then((value) => notice = value),
    );
    return () async => notice;
  }

  testWidgets('with no phone around, the page says where to approve from', (
    tester,
  ) async {
    await start(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    openForgot(tester, navigatorKey, approvers: const []);
    await settle(tester);

    expect(
      find.text(
        'Open Ferret on a paired phone or tablet to approve from there.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('No phone or tablet nearby?'), findsOneWidget);
  });

  testWidgets('waiting counts down, and Cancel stays on the page', (
    tester,
  ) async {
    await start(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    final notice = openForgot(tester, navigatorKey);
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);

    expect(find.textContaining('Expires in'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await settle(tester);

    expect(await notice(), 'not back yet');
    expect(find.text('Approve on Pixel 9'), findsOneWidget);
    expect(find.textContaining('Expires in'), findsNothing);
  });

  testWidgets('asking again too soon says how long to wait', (tester) async {
    await start(tester, cooldowns: const [Duration(minutes: 2)]);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    openForgot(tester, navigatorKey);
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);
    await tester.tap(find.text('Cancel'));
    await settle(tester);

    final notice = openForgot(tester, navigatorKey);
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9').last);
    await settle(tester);

    expect(await notice(), matches(RegExp(r'^Try again in [12]:\d\d\.$')));
  });

  testWidgets('a phone without a Ferret PIN approves with its own screen '
      'lock', (tester) async {
    await start(tester);
    final notices = _Notices();
    await prompt(tester, GlobalKey<NavigatorState>(), notices);

    ask();
    await settle(tester);

    expect(notices.shown.single.title, 'Work PC asks to reset its Ferret PIN');
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    expect(find.text('Work PC'), findsOneWidget);
    await tester.tap(find.text('Approve'));
    await settle(tester);

    expect(phoneBiometrics.lastWithPasscode, isTrue);
    expect(asked, PinResetOutcome.approved);
    unawaited(link.computer.feature.confirmUnlocked());
    await settle(tester);
    expect(notices.shown.last.title, 'Ferret on Work PC unlocked');
  });

  testWidgets('a phone with a Ferret PIN asks for it to approve', (
    tester,
  ) async {
    await start(tester, phonePin: '2468');
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);

    expect(
      find.text("Enter this device's Ferret PIN to approve"),
      findsOneWidget,
    );
    expect(phoneBiometrics.prompts, 0);
    await tester.enterText(find.byType(EditableText), '2468');
    await tester.runAsync(() async {
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await settle(tester);

    expect(asked, PinResetOutcome.approved);
  });

  testWidgets('cancelling the screen lock brings the question back', (
    tester,
  ) async {
    await start(tester);
    phoneBiometrics.passes = false;
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);

    expect(phoneBiometrics.prompts, 1);
    expect(asked, isNull);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    link.computer.feature.cancel();
    await settle(tester);
  });

  testWidgets('a PIN that can\'t be checked just now says to try again', (
    tester,
  ) async {
    final phoneSecrets = FlakySecretStore();
    await start(tester, phonePin: '2468', phoneSecrets: phoneSecrets);
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);
    phoneSecrets.failWrites = true;
    await tester.enterText(find.byType(EditableText), '2468');
    await tester.runAsync(() async {
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await settle(tester);

    expect(find.text("Couldn't check the PIN. Try again."), findsOneWidget);
    expect(asked, isNull);
    link.computer.feature.cancel();
    await settle(tester);
  });

  testWidgets('a phone with no lock at all can\'t approve, and says so', (
    tester,
  ) async {
    await start(tester, phoneSecured: false);
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);

    expect(find.text('Set a lock first'), findsOneWidget);
    expect(asked, isNull);
    link.computer.feature.cancel();
    await settle(tester);
  });

  testWidgets('a question that is cancelled takes its dialog away', (
    tester,
  ) async {
    await start(tester);
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);

    link.computer.feature.cancel();
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsNothing);
  });

  testWidgets('a question cancelled during its PIN closes the PIN prompt', (
    tester,
  ) async {
    await start(tester, phonePin: '2468');
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);
    expect(
      find.text("Enter this device's Ferret PIN to approve"),
      findsOneWidget,
    );

    link.computer.feature.cancel();
    await settle(tester);

    expect(
      find.text("Enter this device's Ferret PIN to approve"),
      findsNothing,
    );
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsNothing);
  });

  testWidgets('a question asked again during the PIN shows once, after it', (
    tester,
  ) async {
    await start(tester, phonePin: '2468', cooldowns: const [Duration.zero]);
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);

    link.computer.feature.cancel();
    ask();
    await settle(tester);

    expect(
      find.text("Enter this device's Ferret PIN to approve"),
      findsNothing,
    );
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    link.computer.feature.cancel();
    await settle(tester);
  });

  testWidgets('a locked phone asks nothing until it is unlocked', (
    tester,
  ) async {
    await start(tester, phonePin: '2468');
    phoneLock.lock();
    await prompt(tester, GlobalKey<NavigatorState>(), _Notices());

    ask();
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsNothing);

    await tester.runAsync(() => phoneLock.unlock('2468'));
    await settle(tester);
    expect(find.text('Reset the Ferret PIN on Work PC?'), findsOneWidget);
    link.computer.feature.cancel();
    await settle(tester);
  });

  testWidgets('leaving the page while waiting takes the question away', (
    tester,
  ) async {
    await start(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigatorKey, const SizedBox()));
    unawaited(
      navigatorKey.currentState?.push<String>(
        PageRouteBuilder(
          pageBuilder: (_, _, _) => ForgotPinPage(
            reset: link.computer.feature,
            approvers: () => [(id: 'phone-id', name: 'Pixel 9')],
            changes: link.computer.feature.changes,
            onStartOver: () async {},
            onApproved: () async {},
          ),
        ),
      ),
    );
    await settle(tester);
    await tester.tap(find.text('Approve on Pixel 9'));
    await settle(tester);
    expect(link.phone.feature.incoming, hasLength(1));

    await tester.pumpWidget(const SizedBox());
    await settle(tester);

    expect(link.computer.feature.waitingOn, isNull);
    expect(link.phone.feature.incoming, isEmpty);
  });
}
