import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_drag/ferret_drag.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
// The host API is only reachable from the plugin's sources.
// ignore: implementation_imports
import 'package:ferret_menubar/src/messages.g.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'test_app.dart';

TrustedDevice _device(String id, String name) => TrustedDevice(
  id: id,
  name: name,
  platform: .PLATFORM_ANDROID,
  formFactor: .FORM_FACTOR_PHONE,
  publicKey: Uint8List(32),
  pairedAt: DateTime(2026),
);

class _Lock extends ChangeNotifier implements AppLockStatus {
  @override
  bool isLocked = false;
}

class _FakeSession implements Session {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeEngine implements FerretEngine {
  @override
  final SettingsStore settings = MemorySettingsStore();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHost extends ChangeNotifier implements EngineHost {
  _FakeHost(this.devices);

  @override
  final List<DeviceStatus> devices;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeMenubarApi implements MenubarHostApi {
  final List<bool> allowed = [];
  int shown = 0;
  int closed = 0;

  @override
  Future<void> setDropAllowed(int viewId, bool allowed) async =>
      this.allowed.add(allowed);

  @override
  Future<void> showPopover() async => shown++;

  @override
  Future<void> closeIfOpenedByDrag() async => closed++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Takes every drop, remembers where it went, and reports what the test
/// feeds into [progress].
class _RecordingFeature extends FeatureUi {
  final List<(List<String>, String?)> drops = [];
  StreamController<FilesSendProgress> progress = StreamController();

  @override
  Future<Stream<FilesSendProgress>?> onFilesDropped(
    FeatureContext feature,
    List<String> paths, {
    String? deviceId,
  }) async {
    drops.add((paths, deviceId));
    return progress.stream;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Sends [method] the way ferret_drag's Windows and Linux code does.
Future<void> _systemDrag(
  WidgetTester tester,
  String method, [
  Map<String, Object?> arguments = const {},
]) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
  FerretDrag.channelName,
  const StandardMethodCodec().encodeMethodCall(
    MethodCall(method, {'view': _viewId, ...arguments}),
  ),
  (_) {},
);

/// The view the test's widgets draw in, which the drags are over.
int get _viewId =>
    WidgetsBinding.instance.platformDispatcher.implicitView?.viewId ?? 0;

void main() {
  late _FakeMenubarApi api;
  late FerretMenubar menubar;
  late _RecordingFeature feature;

  setUp(() {
    api = _FakeMenubarApi();
    menubar = FerretMenubar(api: api, supported: true);
    feature = _RecordingFeature();
  });

  Future<void> pumpZone(
    WidgetTester tester, {
    required List<DeviceStatus> devices,
    Size size = const Size(380, 560),
    Widget child = const Text('Home'),
    bool throughSystem = false,
    AppLockStatus? appLock,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<EngineHost>.value(value: _FakeHost(devices)),
          Provider<ViewDrops?>.value(
            value: switch (throughSystem) {
              true => SystemViewDrops(FerretDrag(supported: true)),
              false => MenubarViewDrops(menubar),
            },
          ),
        ],
        child: ShellScope(
          features: [feature],
          featureContext: FeatureContext(
            engine: _FakeEngine(),
            navigatorKey: GlobalKey<NavigatorState>(),
            notifier: _FakeNotifier(),
          )..appLock = appLock,
          child: testApp(
            FileDropZone(
              menubar: menubar,
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump();
  }

  final pixel = DeviceStatus(_device('pixel-id', 'Pixel 7'), _FakeSession());
  final ipad = DeviceStatus(_device('ipad-id', 'iPad'), _FakeSession());
  final tablet = DeviceStatus(_device('tablet-id', 'Old tablet'), null);

  testWidgets('a drag shows one tile per device, offline ones faded', (
    tester,
  ) async {
    await pumpZone(tester, devices: [pixel, ipad, tablet]);
    expect(find.byType(DropTargetTile), findsNothing);

    menubar.onDragEntered(_viewId, 10, 10, 3, .files, false);
    await settle(tester);

    expect(find.text('Send 3 files to…'), findsOneWidget);
    expect(find.text('Pixel 7'), findsOneWidget);
    expect(find.text('iPad'), findsOneWidget);
    expect(find.text('Offline'), findsOneWidget);
    expect(find.text('All my devices'), findsOneWidget);
  });

  testWidgets('the tile under the pointer lights up and takes the drop', (
    tester,
  ) async {
    await pumpZone(tester, devices: [pixel, ipad]);
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, false);
    await settle(tester);

    final overIpad = tester.getCenter(find.text('iPad'));
    menubar.onDragUpdated(_viewId, overIpad.dx, overIpad.dy);
    await settle(tester);
    expect(find.text('Drop to send'), findsOneWidget);
    expect(api.allowed.last, isTrue);

    menubar.onDragPerformed(_viewId, ['/a.jpg'], overIpad.dx, overIpad.dy);
    await settle(tester);
    expect(feature.drops.single.$1, ['/a.jpg']);
    expect(feature.drops.single.$2, 'ipad-id');
    expect(find.text('Sending to iPad'), findsOneWidget);

    feature.progress.add(const FilesSent());
    await settle(tester);
    expect(find.text('Sent to iPad'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await settle(tester);
    expect(find.byType(DropProgressCard), findsNothing);
    expect(api.closed, 1);
  });

  testWidgets('a drag from Ferret keeps the page and lands on a receiver', (
    tester,
  ) async {
    final receiver = _Receiver();
    await pumpZone(
      tester,
      devices: [pixel, ipad],
      child: Align(
        alignment: .bottomCenter,
        child: DropReceiverRegion(
          receiver: receiver,
          child: const SizedBox(height: 40, child: Text('Shelf')),
        ),
      ),
    );
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, true);
    await settle(tester);

    expect(find.byType(DropTargetTile), findsNothing);
    expect(api.allowed.last, isFalse);

    final overShelf = tester.getCenter(find.text('Shelf'));
    menubar.onDragUpdated(_viewId, overShelf.dx, overShelf.dy);
    await settle(tester);
    expect(api.allowed.last, isTrue);
    expect(receiver.hovers, [true]);

    menubar.onDragPerformed(_viewId, ['/a.jpg'], overShelf.dx, overShelf.dy);
    await settle(tester);
    expect(receiver.files.single, ['/a.jpg']);
    expect(feature.drops, isEmpty);
  });

  testWidgets('a drag from Ferret over a device card says where it goes, '
      'or that the device is offline, without moving the card', (
    tester,
  ) async {
    Widget card(DeviceStatus status) => DeviceDropHover(
      target: WindowDropTargets.device(status),
      child: Padding(
        padding: EdgeInsets.only(bottom: DeviceTile.gap),
        child: SizedBox(height: 80, child: Text(status.device.name)),
      ),
    );
    await pumpZone(
      tester,
      devices: [pixel, tablet],
      child: Column(children: [card(pixel), card(tablet)]),
    );
    final cards = find.byType(DeviceDropHover);
    final before = tester.getRect(cards.first);
    menubar.onDragEntered(_viewId, 10, 400, 1, .files, true);
    await settle(tester);
    expect(find.byType(DropOverlay), findsNWidgets(2));
    expect(find.text('Drop to send to Pixel 7'), findsNothing);

    final overPixel = tester.getCenter(find.text('Pixel 7'));
    menubar.onDragUpdated(_viewId, overPixel.dx, overPixel.dy);
    await settle(tester);
    expect(find.text('Drop to send to Pixel 7'), findsOneWidget);
    expect(api.allowed.last, isTrue);
    expect(tester.getRect(cards.first), before);
    // Over the card, not the gap under it.
    expect(
      tester.getRect(find.byType(DropOverlay).first).height,
      before.height - DeviceTile.gap,
    );

    final overTablet = tester.getCenter(find.text('Old tablet'));
    menubar.onDragUpdated(_viewId, overTablet.dx, overTablet.dy);
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Drop to send to Pixel 7'), findsNothing);
    expect(find.text('Old tablet is offline'), findsOneWidget);
    expect(api.allowed.last, isFalse);

    menubar.onDragPerformed(_viewId, ['/a.jpg'], overTablet.dx, overTablet.dy);
    await settle(tester);
    await tester.pump(const Duration(milliseconds: 200));
    expect(feature.drops, isEmpty);
    expect(find.text('Old tablet is offline'), findsNothing);
  });

  testWidgets('a drag that leaves after Ferret locked takes its tiles away', (
    tester,
  ) async {
    final lock = _Lock();
    await pumpZone(tester, devices: [pixel, ipad], appLock: lock);
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, false);
    await settle(tester);
    expect(find.byType(DropTargetTile), findsWidgets);

    lock.isLocked = true;
    menubar.onDragExited(_viewId);
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);

    expect(find.byType(DropTargetTile), findsNothing);
  });

  testWidgets('an offline tile refuses the drop', (tester) async {
    await pumpZone(tester, devices: [pixel, tablet]);
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, false);
    await settle(tester);

    final overTablet = tester.getCenter(find.text('Old tablet'));
    menubar.onDragUpdated(_viewId, overTablet.dx, overTablet.dy);
    await settle(tester);
    expect(api.allowed.last, isFalse);

    menubar.onDragPerformed(_viewId, ['/a.jpg'], overTablet.dx, overTablet.dy);
    await settle(tester);
    expect(feature.drops, isEmpty);
    expect(find.byType(DropTargetTile), findsNothing);
  });

  testWidgets('a failure says why and can be tried again', (tester) async {
    await pumpZone(tester, devices: [pixel]);
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, false);
    await settle(tester);
    final overPixel = tester.getCenter(find.text('Pixel 7'));
    menubar.onDragPerformed(_viewId, ['/a.jpg'], overPixel.dx, overPixel.dy);
    await settle(tester);

    feature.progress.add(const FilesSendFailed('Pixel 7 went offline.'));
    await settle(tester);
    expect(find.text("Couldn't send to Pixel 7"), findsOneWidget);
    expect(find.text('Pixel 7 went offline.'), findsOneWidget);
    expect(api.shown, 1);

    feature.progress = StreamController();
    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(feature.drops, hasLength(2));
  });

  testWidgets('a blind drop on the icon with two devices asks which', (
    tester,
  ) async {
    await pumpZone(tester, devices: [pixel, ipad]);

    menubar.onFilesDropped(['/a.jpg', '/b.jpg']);
    await settle(tester);
    expect(api.shown, 1);
    expect(find.text('Send 2 files to…'), findsOneWidget);
    expect(find.text('Send here'), findsNWidgets(3));

    await tester.tap(find.text('Pixel 7'));
    await settle(tester);
    expect(feature.drops.single.$2, 'pixel-id');
  });

  testWidgets('with nobody connected it says what to do first', (
    tester,
  ) async {
    await pumpZone(tester, devices: [tablet]);
    menubar.onDragEntered(_viewId, 10, 10, 1, .files, false);
    await settle(tester);

    expect(find.text('No device to send to'), findsOneWidget);
    expect(
      find.text('Open Ferret on your other device first.'),
      findsOneWidget,
    );
    expect(find.text('All my devices'), findsNothing);
  });

  group('in a window', () {
    const windowSize = Size(1000, 720);
    final page = Row(
      children: [
        SizedBox(
          width: 240,
          child: Column(
            children: [
              DropTargetRegion(
                target: WindowDropTargets.device(pixel),
                child: const Text('Pixel row'),
              ),
              DropTargetRegion(
                target: WindowDropTargets.device(tablet),
                child: const Text('Tablet row'),
              ),
            ],
          ),
        ),
        Expanded(
          child: DropTargetRegion(
            target: PaneDropTarget(WindowDropTargets.device(pixel)),
            child: const Center(child: Text('Page')),
          ),
        ),
      ],
    );

    testWidgets('a drag keeps the page and finds the row under the pointer', (
      tester,
    ) async {
      await pumpZone(
        tester,
        devices: [pixel, tablet],
        size: windowSize,
        child: page,
        // The menubar sends the drag here on every platform.
      );
      menubar.onDragEntered(_viewId, 600, 300, 1, .files, false);
      await settle(tester);

      expect(find.byType(DropTargetTile), findsNothing);
      expect(find.text('Page'), findsOneWidget);

      final overTablet = tester.getCenter(find.text('Tablet row'));
      menubar.onDragUpdated(_viewId, overTablet.dx, overTablet.dy);
      await settle(tester);
      expect(api.allowed.last, isFalse);

      final overPixel = tester.getCenter(find.text('Pixel row'));
      menubar.onDragUpdated(_viewId, overPixel.dx, overPixel.dy);
      await settle(tester);
      expect(api.allowed.last, isTrue);

      menubar.onDragPerformed(_viewId, ['/a.jpg'], overPixel.dx, overPixel.dy);
      await settle(tester);
      expect(feature.drops.single.$2, 'pixel-id');
      expect(find.text('Sending to Pixel 7'), findsOneWidget);
      expect(find.text('Page'), findsOneWidget);
    });

    testWidgets('the pane sends to the device it shows', (tester) async {
      await pumpZone(
        tester,
        devices: [pixel, tablet],
        size: windowSize,
        child: page,
        // The menubar sends the drag here on every platform.
      );
      final overPage = tester.getCenter(find.text('Page'));
      menubar.onDragEntered(
        _viewId,
        overPage.dx,
        overPage.dy,
        1,
        .files,
        false,
      );
      await settle(tester);
      expect(api.allowed.last, isTrue);

      menubar.onDragPerformed(_viewId, ['/a.jpg'], overPage.dx, overPage.dy);
      await settle(tester);

      expect(feature.drops.single.$2, 'pixel-id');
      expect(find.text('Sending to Pixel 7'), findsOneWidget);
    });

    testWidgets('a blind drop still asks which device', (tester) async {
      await pumpZone(
        tester,
        devices: [pixel, ipad],
        size: windowSize,
        child: page,
        // The menubar sends the drag here on every platform.
      );

      menubar.onFilesDropped(['/a.jpg']);
      await settle(tester);

      expect(find.text('Send here'), findsNWidgets(3));
    });

    testWidgets('on Windows and Linux a drag from the system finds the row '
        'under the pointer', (tester) async {
      await pumpZone(
        tester,
        devices: [pixel, tablet],
        size: windowSize,
        child: page,
        throughSystem: true,
      );
      final overPage = tester.getCenter(find.text('Page'));
      await _systemDrag(tester, 'entered', {
        'x': overPage.dx,
        'y': overPage.dy,
        'count': 1,
        'content': 'files',
        'fromApp': false,
      });
      await settle(tester);

      expect(find.byType(DropTargetTile), findsNothing);
      expect(find.text('Page'), findsOneWidget);

      final overPixel = tester.getCenter(find.text('Pixel row'));
      await _systemDrag(tester, 'moved', {
        'x': overPixel.dx,
        'y': overPixel.dy,
      });
      await _systemDrag(tester, 'files', {
        'x': overPixel.dx,
        'y': overPixel.dy,
        'paths': ['/a.jpg'],
      });
      await settle(tester);

      expect(feature.drops.single.$1, ['/a.jpg']);
      expect(feature.drops.single.$2, 'pixel-id');
      expect(find.text('Sending to Pixel 7'), findsOneWidget);
    });

    testWidgets('on Windows and Linux a drag that leaves sends nothing', (
      tester,
    ) async {
      await pumpZone(
        tester,
        devices: [pixel, tablet],
        size: windowSize,
        child: page,
        throughSystem: true,
      );
      final overPixel = tester.getCenter(find.text('Pixel row'));
      await _systemDrag(tester, 'entered', {
        'x': overPixel.dx,
        'y': overPixel.dy,
        'count': 1,
        'content': 'files',
        'fromApp': false,
      });
      await _systemDrag(tester, 'exited');
      await settle(tester);

      expect(feature.drops, isEmpty);
      expect(find.textContaining('Sending'), findsNothing);
    });
  });

  test('files dropped on no device go to the connected ones', () {
    expect(WindowDropTargets.everyone([tablet]), isNull);
    expect(
      WindowDropTargets.everyone([pixel, tablet]),
      WindowDropTargets.device(pixel),
    );
    expect(
      WindowDropTargets.everyone([pixel, ipad]),
      const AllDevicesDropTarget(),
    );
  });

  testWidgets('resting on a row opens it after a moment, once', (
    tester,
  ) async {
    var opened = 0;
    Widget spring({required bool active}) => DropSpringOpen(
      active: active,
      onOpen: () => opened++,
      child: const SizedBox.shrink(),
    );

    await tester.pumpWidget(spring(active: true));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpWidget(spring(active: false));
    await tester.pump(const Duration(seconds: 1));
    expect(opened, 0);

    await tester.pumpWidget(spring(active: true));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpWidget(spring(active: true));
    await tester.pump(const Duration(seconds: 1));
    expect(opened, 1);
  });
}

class _Receiver implements DropReceiver {
  final List<bool> hovers = [];
  final List<List<String>> files = [];

  @override
  void hover({required bool over}) => hovers.add(over);

  @override
  Future<bool> takeFiles(List<String> paths) async {
    files.add(paths);
    return true;
  }

  @override
  Future<bool> takeText(String text, {required bool isLink}) async => true;
}
