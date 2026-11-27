import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/shell.dart';
import 'package:transport/transport.dart';

void main() {
  test('pausing stops the engine and resuming starts it again', () async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'Laptop',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: _SilentDiscovery(),
      port: 0,
    );
    await engine.start();
    final controller = PauseController(engine);

    await controller.pause(duration: const Duration(hours: 1));
    expect(controller.isPaused, isTrue);
    expect(controller.until, isNotNull);
    expect(engine.isRunning, isFalse);

    await controller.resume();
    expect(controller.isPaused, isFalse);
    expect(engine.isRunning, isTrue);

    await engine.stop();
    controller.dispose();
  });

  test('a pause is kept in settings with its end time', () async {
    final settings = MemorySettingsStore();
    final engine = await _engine(settings);
    await engine.start();
    final controller = PauseController(engine);

    await controller.pause(duration: const Duration(hours: 1));
    final until = settings.get<int>(PauseController.pausedUntilKey);

    expect(settings.get<bool>(PauseController.pausedKey), isTrue);
    expect(until, controller.until?.millisecondsSinceEpoch);
    expect(PauseController.isPausedIn(settings), isTrue);

    await controller.resume();
    expect(settings.get<bool>(PauseController.pausedKey), isNull);
    expect(settings.get<int>(PauseController.pausedUntilKey), isNull);
    expect(PauseController.isPausedIn(settings), isFalse);

    await engine.stop();
    controller.dispose();
  });

  test('a pause that ran out no longer counts', () {
    final settings = MemorySettingsStore({
      PauseController.pausedKey: true,
      PauseController.pausedUntilKey: DateTime(2026).millisecondsSinceEpoch,
    });

    expect(
      PauseController.isPausedIn(settings, now: DateTime(2025)),
      isTrue,
    );
    expect(
      PauseController.isPausedIn(settings, now: DateTime(2027)),
      isFalse,
    );
  });

  test('a pause until resumed has no end time', () {
    final settings = MemorySettingsStore({PauseController.pausedKey: true});

    expect(PauseController.isPausedIn(settings), isTrue);
  });

  test('restoring a kept pause keeps the engine stopped', () async {
    final until = DateTime.now().add(const Duration(hours: 1));
    final settings = MemorySettingsStore({
      PauseController.pausedKey: true,
      PauseController.pausedUntilKey: until.millisecondsSinceEpoch,
    });
    final engine = await _engine(settings);
    final controller = PauseController(engine);

    await controller.restore();

    expect(controller.isPaused, isTrue);
    expect(
      controller.until?.millisecondsSinceEpoch,
      until.millisecondsSinceEpoch,
    );
    expect(engine.isRunning, isFalse);

    await controller.resume();
    expect(engine.isRunning, isTrue);

    await engine.stop();
    controller.dispose();
  });

  test('restoring a pause that ran out forgets it', () async {
    final settings = MemorySettingsStore({
      PauseController.pausedKey: true,
      PauseController.pausedUntilKey: DateTime(2020).millisecondsSinceEpoch,
    });
    final engine = await _engine(settings);
    final controller = PauseController(engine);

    await controller.restore();

    expect(controller.isPaused, isFalse);
    expect(settings.get<bool>(PauseController.pausedKey), isNull);

    controller.dispose();
  });

  test('booting paused starts the features without connecting', () async {
    final settings = MemorySettingsStore({PauseController.pausedKey: true});
    final feature = _HostReader();
    final engine = await _engine(settings, features: [feature]);
    final controller = PauseController(engine);

    await controller.startEngine();

    expect(controller.isPaused, isTrue);
    expect(engine.isRunning, isFalse);
    expect(feature.starts, 1);
    expect(feature.host.localDevice.name, 'Laptop');

    await controller.resume();
    expect(engine.isRunning, isTrue);
    expect(feature.starts, 1);

    await engine.shutdown();
    controller.dispose();
  });

  test('booting unpaused starts the engine and its features', () async {
    final feature = _HostReader();
    final engine = await _engine(MemorySettingsStore(), features: [feature]);
    final controller = PauseController(engine);

    await controller.startEngine();

    expect(engine.isRunning, isTrue);
    expect(feature.starts, 1);

    await engine.shutdown();
    controller.dispose();
  });
}

Future<FerretEngine> _engine(
  SettingsStore settings, {
  List<Feature> features = const [],
}) => FerretEngine.create(
  secrets: MemorySecretStore(),
  settings: settings,
  features: features,
  device: const LocalDevice(
    name: 'Laptop',
    platform: .PLATFORM_MACOS,
    formFactor: .FORM_FACTOR_LAPTOP,
  ),
  discovery: _SilentDiscovery(),
  port: 0,
);

class _SilentDiscovery implements Discovery {
  @override
  Stream<DiscoveredPeer> get peers => const Stream.empty();

  @override
  Future<void> start(Announce self) async {}

  @override
  Future<void> announceNow() async {}

  @override
  Future<void> stop() async {}
}

class _HostReader extends Feature {
  int starts = 0;

  @override
  String get id => 'host_reader';

  @override
  Future<void> onStart() async {
    starts++;
  }

  @override
  Future<Null> onEnvelope(Session session, Envelope envelope) async => null;
}
