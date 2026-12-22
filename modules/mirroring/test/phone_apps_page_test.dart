import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/protocol.dart';

import 'helpers/fake_app_route.dart';
import 'helpers/fakes.dart';
import 'helpers/test_app.dart';

const _maps = PhoneApp(packageName: 'com.google.maps', label: 'Maps');
const _gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');

class _Engine implements FerretEngine {
  _Engine(this.devices);

  @override
  final List<DeviceStatus> devices;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _QuietNotifier implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const .empty();
}

void main() {
  late MirroringFeature feature;
  late MirroringFeatureUi ui;
  late FakeAppRoute cable;

  DeviceStatus phone(
    FakeSession session, {
    Platform platform = .PLATFORM_ANDROID,
  }) => DeviceStatus(
    TrustedDevice(
      id: session.remoteDeviceId,
      name: session.name,
      platform: platform,
      formFactor: .FORM_FACTOR_PHONE,
      publicKey: Uint8List(32),
      pairedAt: DateTime(2026, 12, 22),
    ),
    session,
  );

  /// A Mac with a cable, and Pixel 9 plugged into it and paired.
  Future<FakeSession> startMac(
    WidgetTester tester, {
    List<MirrorRoute>? routes,
  }) async {
    final host = await tester.runAsync(
      () => FakeHost.create(
        settings: {MirroringSettings.lookForCableKey: true},
      ),
    );
    if (host == null) {
      fail('The host should start');
    }

    final pixel = FakeSession('ABC123', name: 'Pixel 9');
    host.sessions = [pixel];
    cable = FakeAppRoute()..phoneApps = const [_gmail, _maps];
    feature = MirroringFeature(
      decoder: FakeDecoder.new,
      codecs: const [.h264],
      canShare: false,
      canView: true,
      routes: routes ?? [cable],
    );
    ui = MirroringFeatureUi(feature: feature);
    await feature.start(host);
    cable.find([cable.target('ABC123', 'Pixel 9')]);
    addTearDown(feature.stop);
    return pixel;
  }

  List<FeatureAction> actionsFor(
    WidgetTester tester,
    FeatureContext context,
    DeviceStatus device,
  ) {
    final element = tester.element(find.byType(SizedBox).first);
    return ui.deviceActions(element, context, device);
  }

  testWidgets('a phone on a cable gets Open app next to Show screen; an '
      'iPhone, or a computer without a cable, doesn\'t', (tester) async {
    final pixel = await startMac(tester);
    final context = FeatureContext(
      engine: _Engine(const []),
      navigatorKey: GlobalKey<NavigatorState>(),
      notifier: _QuietNotifier(),
    );
    await tester.pumpWidget(testApp(const SizedBox.shrink()));

    final actions = actionsFor(tester, context, phone(pixel));
    expect(actions.map((action) => action.id), [
      'mirroring.show_screen',
      'mirroring.open_app',
    ]);
    final openApp = actions.last;
    expect(openApp.label, 'Open app');
    expect(openApp.homeOrder, 16, reason: 'right after Show screen');
    expect(openApp.tooltip, "Open one of Pixel 9's apps in a window (beta)");

    final iphone = FakeSession('iphone', name: 'iPhone');
    expect(
      actionsFor(
        tester,
        context,
        phone(iphone, platform: .PLATFORM_IOS),
      ).map((action) => action.id),
      isNot(contains('mirroring.open_app')),
    );
  });

  testWidgets('no cable route, no Open app', (tester) async {
    final pixel = await startMac(tester, routes: const []);
    final context = FeatureContext(
      engine: _Engine(const []),
      navigatorKey: GlobalKey<NavigatorState>(),
      notifier: _QuietNotifier(),
    );
    await tester.pumpWidget(testApp(const SizedBox.shrink()));

    expect(
      actionsFor(tester, context, phone(pixel)).map((action) => action.id),
      ['mirroring.show_screen'],
    );
  });

  testWidgets('Open app pushes the phone\'s apps with the search ready: '
      'typing and Enter open the app found in a window of its own, and a '
      'second press opens no second page', (tester) async {
    final pixel = await startMac(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    final windows = FakeWindows();
    final context = FeatureContext(
      engine: _Engine([phone(pixel)]),
      navigatorKey: navigatorKey,
      notifier: _QuietNotifier(),
    )..windows = windows;
    await tester.pumpWidget(
      testApp(const SizedBox.shrink(), navigatorKey: navigatorKey),
    );
    await ui.onAppStarted(context);
    final openApp = actionsFor(
      tester,
      context,
      phone(pixel),
    ).firstWhere((action) => action.id == 'mirroring.open_app');

    openApp.onPressed?.call();
    await tester.pumpAndSettle();
    expect(find.byType(PhoneAppsPage), findsOneWidget);
    expect(find.text('Gmail'), findsWidgets);
    expect(find.text('Maps'), findsWidgets);
    final field = find.byType(EditableText);
    expect(
      tester.widget<EditableText>(field).focusNode.hasFocus,
      isTrue,
      reason: 'typing searches at once',
    );

    openApp.onPressed?.call();
    await tester.pumpAndSettle();
    expect(find.byType(PhoneAppsPage), findsOneWidget);

    await tester.enterText(field, 'ma');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(windows.alongside.keys, [
      DesktopViewModel.windowId('ABC123', 'com.google.maps'),
    ]);
    expect(windows.alongside.values.single.title, 'Maps');
    expect(
      find.byType(PhoneAppsPage),
      findsOneWidget,
      reason: 'another app can open from the same page',
    );

    await windows.closeAlongside(windows.alongside.keys.single);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('the page\'s header opens the phone\'s whole desktop, '
      'which comes forward for the apps it gets', (
    tester,
  ) async {
    final pixel = await startMac(tester);
    final navigatorKey = GlobalKey<NavigatorState>();
    final windows = FakeWindows();
    final context = FeatureContext(
      engine: _Engine([phone(pixel)]),
      navigatorKey: navigatorKey,
      notifier: _QuietNotifier(),
    )..windows = windows;
    await tester.pumpWidget(
      testApp(const SizedBox.shrink(), navigatorKey: navigatorKey),
    );
    await ui.onAppStarted(context);
    actionsFor(tester, context, phone(pixel))
        .firstWhere((action) => action.id == 'mirroring.open_app')
        .onPressed
        ?.call();
    await tester.pumpAndSettle();

    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is HeaderIconButton && widget.tooltip == 'Desktop (beta)',
      ),
    );
    await tester.pump();

    expect(windows.alongside.keys, ['desktop.ABC123']);
    expect(windows.alongside.values.single.title, 'Pixel 9 — Desktop');

    // An app opened into that desktop brings its window forward; with no
    // desktop window open, nothing is.
    final forward = ui.desktopViewModel.bringDesktopToFront;
    if (forward == null) {
      fail('Desktop should be able to come forward');
    }
    await forward('ABC123');
    expect(windows.broughtToFront, 1);
    await forward('other');
    expect(windows.broughtToFront, 1);

    await windows.closeAlongside('desktop.ABC123');
    await tester.pump(const Duration(seconds: 5));
  });
}
