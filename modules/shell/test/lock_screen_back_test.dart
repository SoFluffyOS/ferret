import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/memory_discovery.dart';

class _QuietNotifier implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

void main() {
  late AppLock lock;
  late GlobalKey<NavigatorState> navigatorKey;
  late List<String> systemCalls;

  Widget inPopover(VoidCallback? onClose, Widget child) => switch (onClose) {
    null => child,
    final onClose => TrayPopoverScope(
      onClose: onClose,
      onOpenWindow: () {},
      child: child,
    ),
  };

  /// Like the real app: the lock sits above the view's navigator, which
  /// has a page open under it.
  Future<void> show(WidgetTester tester, {VoidCallback? onClose}) async {
    lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    final engine = await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
      return FerretEngine.create(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        device: const LocalDevice(
          name: 'Pixel',
          platform: .PLATFORM_ANDROID,
          formFactor: .FORM_FACTOR_PHONE,
        ),
        features: const [],
        discovery: MemoryDiscoveryBus().join(),
        port: 0,
      );
    });
    if (engine == null) {
      fail('no engine');
    }

    systemCalls = [];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        systemCalls.add(call.method);
        return null;
      },
    );
    navigatorKey = GlobalKey<NavigatorState>();
    final guard = LockBackGuard(lock);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      guard.dispose();
      await tester.runAsync(engine.stop);
    });
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: ShellScope(
          features: const [],
          featureContext: FeatureContext(
            engine: engine,
            navigatorKey: navigatorKey,
            notifier: _QuietNotifier(),
          ),
          child: WidgetsApp(
            navigatorKey: navigatorKey,
            navigatorObservers: [guard],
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
            home: const Text('Home'),
            builder: (context, navigator) => FluffyTheme(
              data: FluffyThemeData.fallback(),
              child: DefaultTextStyle(
                style: const TextStyle(),
                child: inPopover(
                  onClose,
                  AppLockFrame(
                    backGuard: guard,
                    child: navigator ?? const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    navigatorKey.currentState?.push(
      PageRouteBuilder<void>(pageBuilder: (_, _, _) => const Text('Mom')),
    );
    await tester.pumpAndSettle();
    lock.lock();
    await tester.pumpAndSettle();
  }

  bool isMomOpen() =>
      find.text('Mom', skipOffstage: false).evaluate().isNotEmpty;

  testWidgets('back goes from Forgot PIN to the lock screen', (tester) async {
    await show(tester);
    await tester.tap(find.text('Forgot PIN?'));
    await tester.pumpAndSettle();
    expect(find.text('Forgot your PIN?'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Forgot your PIN?'), findsNothing);
    expect(find.text('Ferret is locked'), findsOneWidget);
    expect(isMomOpen(), isTrue);
    expect(systemCalls, isNot(contains('SystemNavigator.pop')));
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
  });

  testWidgets('back on the lock screen leaves the app, not the page under '
      'it', (tester) async {
    await show(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Ferret is locked'), findsOneWidget);
    expect(isMomOpen(), isTrue);
    expect(systemCalls, contains('SystemNavigator.pop'));
  });

  testWidgets('after unlocking, back works as usual', (tester) async {
    await show(tester);
    await tester.runAsync(() => lock.unlock('1234'));
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(isMomOpen(), isFalse);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('in the tray popover, Esc goes back from Forgot PIN, then '
      'closes it from the PIN field', (tester) async {
    var closed = 0;
    await show(tester, onClose: () => closed++);
    await tester.tap(find.text('Forgot PIN?'));
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Forgot your PIN?'), findsNothing);
    expect(closed, 0);
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(closed, 1);
    expect(find.text('Ferret is locked'), findsOneWidget);
    expect(isMomOpen(), isTrue);
  });
}
