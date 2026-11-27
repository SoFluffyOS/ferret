import 'package:ferret_system/ferret_system.dart';
import 'package:ferret_system/src/messages.g.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('on Android', () {
    late _FakeApi api;
    late FerretSystem system;

    setUp(() {
      api = _FakeApi();
      system = FerretSystem.forTesting(api: api, platform: .android);
    });

    test('actions reach Dart and native is told once Dart listens', () async {
      final received = <SystemAction>[];
      final first = system.actions.listen(received.add);
      final second = system.actions.listen((_) {});

      system.onAction(
        SystemActionMessage(id: 'clipboard.send', data: {'text': 'hello'}),
      );
      await pumpEventQueue();

      expect(
        api.calls.where((call) => call == 'listenForActions'),
        hasLength(1),
      );
      expect(received, [
        const SystemAction(SystemAction.clipboardSend, {'text': 'hello'}),
      ]);
      await first.cancel();
      await second.cancel();
    });

    test('Android 17 is asked about the local network', () async {
      expect(await system.localNetworkAccess(), LocalNetworkAccess.notGranted);
      expect(
        await system.requestLocalNetworkAccess(),
        LocalNetworkAccess.granted,
      );
    });

    test('network watching follows listeners', () async {
      final changes = <NetworkChange>[];
      final subscription = system.networkChanges.listen(changes.add);
      system
        ..onNetworkChange(.wake)
        ..onNetworkChange(.available);
      await pumpEventQueue();
      await subscription.cancel();

      expect(changes, [NetworkChange.wake, NetworkChange.available]);
      expect(api.watching, [true, false]);
    });

    test('pauses from the notification arrive with their end time', () async {
      final until = DateTime(2026, 11, 18, 15, 30);
      final pauses = <PauseState>[];
      final subscription = system.pauseChanges.listen(pauses.add);

      system
        ..onPauseChanged(
          PauseMessage(paused: true, untilMs: until.millisecondsSinceEpoch),
        )
        ..onPauseChanged(PauseMessage(paused: false, untilMs: 5));
      await pumpEventQueue();
      await subscription.cancel();

      expect(pauses, [
        PauseState(isPaused: true, until: until),
        PauseState.running,
      ]);
    });

    test('a pause from the app is sent in milliseconds', () async {
      final until = DateTime(2026, 11, 18, 16);

      await system.setPause(PauseState(isPaused: true, until: until));

      expect(api.pause?.paused, isTrue);
      expect(api.pause?.untilMs, until.millisecondsSinceEpoch);
    });

    test('stops today count from local midnight', () async {
      final now = DateTime(2026, 11, 18, 9);
      api.stops = [
        DateTime(2026, 11, 17, 23, 59).millisecondsSinceEpoch,
        DateTime(2026, 11, 18, 0, 1).millisecondsSinceEpoch,
        DateTime(2026, 11, 18, 8).millisecondsSinceEpoch,
      ];

      expect(await system.serviceStopsToday(now: now), 2);
    });

    test('restricted battery use is reported', () async {
      api.restricted = true;

      expect(await system.isBackgroundRestricted(), isTrue);
    });

    test('the maker comes from the manufacturer', () async {
      api.maker = 'Redmi';

      expect(await system.deviceMaker(), DeviceMaker.xiaomi);
    });

    test('the widgets get devices and clips in milliseconds', () async {
      final seen = DateTime(2026, 11, 27, 9);
      final at = DateTime(2026, 11, 27, 10);

      await system.updateHomeWidgets(
        HomeWidgetSnapshot(
          devices: [
            (
              id: 'mac',
              name: 'MacBook',
              isConnected: false,
              isComputer: true,
              seenAt: seen,
            ),
          ],
          clips: [(id: 'c1', preview: 'Hello', deviceName: 'MacBook', at: at)],
          computerId: 'mac',
        ),
      );

      final snapshot = api.widgets;
      expect(snapshot?.computerId, 'mac');
      expect(snapshot?.devices.single.seenAtMs, seen.millisecondsSinceEpoch);
      expect(snapshot?.devices.single.computer, isTrue);
      expect(snapshot?.clips.single.atMs, at.millisecondsSinceEpoch);
      expect(snapshot?.clips.single.preview, 'Hello');
    });

    test('a tapped clip is copied by whoever handles it', () async {
      expect(await system.copyClip('c1'), ClipCopyResult.unavailable);

      final asked = <String>[];
      system.clipCopier = (id) async {
        asked.add(id);
        return switch (id) {
          'c1' => .copied,
          _ => .gone,
        };
      };

      expect(await system.copyClip('c1'), ClipCopyResult.copied);
      expect(await system.copyClip('old'), ClipCopyResult.gone);
      expect(asked, ['c1', 'old']);
    });

    test('a widget request that was answered is passed on', () async {
      await system.widgetRequestDone();

      expect(api.calls, contains('widgetRequestDone'));
    });
  });

  group('elsewhere', () {
    test('Android calls do nothing and answer safe defaults', () async {
      final api = _FakeApi();
      final system = FerretSystem.forTesting(api: api, platform: .none);

      await system.startService();
      await system.updateStatus(['Laptop']);
      await system.acquireMulticastLock();
      await system.updateHomeWidgets(HomeWidgetSnapshot.empty);
      await system.widgetRequestDone();

      expect(api.calls, isEmpty);
      expect(api.widgets, isNull);
      expect(await system.isIgnoringBatteryOptimizations(), isTrue);
      expect(await system.isBackgroundRestricted(), isFalse);
      expect(await system.openAppSettings(), isFalse);
      expect(await system.requestAddTile(), AddTileResult.unsupported);
      expect(await system.pauseState(), PauseState.running);
      expect(await system.serviceStopsToday(), 0);
      expect(
        await system.requestLocalNetworkAccess(),
        LocalNetworkAccess.notNeeded,
      );
      expect(api.calls, isEmpty);
    });

    test('desktops watch the network by polling', () async {
      final watcher = PollingNetworkWatcher(
        interval: const Duration(hours: 1),
        addresses: () async => const [],
      );
      final system = FerretSystem.forTesting(
        api: _FakeApi(),
        platform: .desktop,
        pollingWatcher: watcher,
      );

      final subscription = system.networkChanges.listen((_) {});
      expect(watcher.isRunning, isTrue);
      await subscription.cancel();
      expect(watcher.isRunning, isFalse);
    });
  });

  group('DeviceMaker', () {
    test('knows sub-brands', () {
      expect(DeviceMaker.fromManufacturer('POCO'), DeviceMaker.xiaomi);
      expect(DeviceMaker.fromManufacturer('HONOR'), DeviceMaker.huawei);
      expect(DeviceMaker.fromManufacturer('realme'), DeviceMaker.oppo);
      expect(DeviceMaker.fromManufacturer('iQOO'), DeviceMaker.vivo);
      expect(DeviceMaker.fromManufacturer('samsung'), DeviceMaker.samsung);
      expect(DeviceMaker.fromManufacturer('OnePlus'), DeviceMaker.oneplus);
      expect(DeviceMaker.fromManufacturer('Google'), DeviceMaker.other);
      expect(DeviceMaker.other.hasExtraKiller, isFalse);
    });
  });
}

class _FakeApi extends SystemHostApi {
  final List<String> calls = [];
  final List<bool> watching = [];
  PauseMessage? pause;
  WidgetSnapshotMessage? widgets;
  List<int> stops = const [];
  String maker = 'Google';
  LocalNetworkAccess localNetwork = .notGranted;
  bool restricted = false;

  @override
  Future<void> listenForActions() async => calls.add('listenForActions');

  @override
  Future<void> setNetworkWatching(bool watching) async =>
      this.watching.add(watching);

  @override
  Future<void> startService() async => calls.add('startService');

  @override
  Future<void> updateStatus(List<String> connectedDevices) async =>
      calls.add('updateStatus');

  @override
  Future<void> acquireMulticastLock() async =>
      calls.add('acquireMulticastLock');

  @override
  Future<void> setPause(PauseMessage pause) async => this.pause = pause;

  @override
  Future<void> updateWidgets(WidgetSnapshotMessage snapshot) async =>
      widgets = snapshot;

  @override
  Future<void> widgetRequestDone() async => calls.add('widgetRequestDone');

  @override
  Future<List<int>> recentServiceStops() async => stops;

  @override
  Future<String> manufacturer() async => maker;

  @override
  Future<bool> isBackgroundRestricted() async => restricted;

  @override
  Future<LocalNetworkAccess> localNetworkAccess() async {
    calls.add('localNetworkAccess');
    return localNetwork;
  }

  @override
  Future<LocalNetworkAccess> requestLocalNetworkAccess() async {
    calls.add('requestLocalNetworkAccess');
    return localNetwork = .granted;
  }
}
