import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'support/memory_discovery.dart';
import 'test_app.dart';

class _MenuDelegate extends PlatformMenuDelegate {
  List<PlatformMenuItem> menus = const [];

  @override
  void setMenus(List<PlatformMenuItem> topLevelMenus) => menus = topLevelMenus;

  @override
  void clearMenus() => menus = const [];

  @override
  bool debugLockDelegate(BuildContext context) => true;

  @override
  bool debugUnlockDelegate(BuildContext context) => true;
}

class _Quiet implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

List<String> _labels(List<PlatformMenuItem> items) => [
  for (final item in items) ...[
    item.label,
    if (item case PlatformMenu(:final menus)) ..._labels(menus),
    if (item case PlatformMenuItemGroup(:final members)) ..._labels(members),
  ],
];

AppLock _lock() => AppLock(
  secrets: MemorySecretStore(),
  settings: MemorySettingsStore(),
  hasher: const PinHasher(iterations: 10, onIsolate: false),
);

void main() {
  setUpAll(initializeDateFormatting);

  testWidgets('locked, the Mac menu bar offers nothing that reads or sends', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = .macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final delegate = _MenuDelegate();
    final binding = WidgetsBinding.instance;
    final before = binding.platformMenuDelegate;
    binding.platformMenuDelegate = delegate;
    addTearDown(() => binding.platformMenuDelegate = before);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1000, 720);
    addTearDown(tester.view.reset);

    final lock = _lock();
    final engine = await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
      final engine = await FerretEngine.create(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        device: const LocalDevice(
          name: 'MacBook Air',
          platform: .PLATFORM_MACOS,
          formFactor: .FORM_FACTOR_LAPTOP,
        ),
        discovery: MemoryDiscoveryBus().join(),
        port: 0,
      );
      await engine.start();
      await engine.trustStore.save(
        TrustedDevice(
          id: 'a',
          name: 'Pixel 9',
          platform: .PLATFORM_ANDROID,
          formFactor: .FORM_FACTOR_PHONE,
          publicKey: Uint8List(32),
          pairedAt: DateTime(2026, 11, 1),
        ),
      );
      return engine;
    });
    if (engine == null) {
      throw StateError('no engine');
    }

    final host = EngineHost(engine);
    final pause = PauseController(engine);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      pause.dispose();
      host.dispose();
      await tester.runAsync(engine.stop);
    });
    final featureContext = FeatureContext(
      engine: engine,
      navigatorKey: GlobalKey<NavigatorState>(),
      notifier: _Quiet(),
    )..appLock = lock;
    await tester.pumpWidget(
      FerretApp(
        host: host,
        pause: pause,
        features: const [],
        featureContext: featureContext,
        appLock: lock,
      ),
    );
    await tester.pump();

    final unlocked = _labels(delegate.menus);
    expect(unlocked, contains('Send Clipboard'));
    expect(unlocked, contains('Settings…'));

    lock.lock();
    await tester.pump();

    final locked = _labels(delegate.menus);
    expect(locked, contains('Unlock Ferret'));
    expect(locked, isNot(contains('Send Clipboard')));
    expect(locked, isNot(contains('Settings…')));
    expect(locked.where((label) => label.contains('Pixel')), isEmpty);
    expect(find.text('Ferret is locked'), findsOneWidget);
  });

  testWidgets('locked, the window title names no device or page', (
    tester,
  ) async {
    final lock = _lock();
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
    });
    lock.lock();
    final titles = <String>[];

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(
          WindowTitleFrame(onTitle: titles.add, child: const SizedBox()),
        ),
      ),
    );
    await tester.pump();

    expect(titles, ['Ferret']);
  });
}
