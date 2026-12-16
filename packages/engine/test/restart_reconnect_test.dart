import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

/// A computer whose Ferret restarts while the other dials it back (seen
/// with Linux in WSL next to Windows): both dial at once. One handshake
/// closes as a duplicate; nothing else may fail on the way.
void main() {
  final engines = <FerretEngine>[];
  final failures = <String>[];
  late StreamSubscription<LogRecord> log;

  setUp(() {
    log = Log.records
        .where((record) => record.message.contains('did not start'))
        .where((record) => !_closedByTheOtherEnd(record.message))
        .listen((record) => failures.add(record.message));
  });

  tearDown(() async {
    await log.cancel();
    for (final engine in engines) {
      await engine.stop();
    }

    engines.clear();
    failures.clear();
  });

  Future<FerretEngine> start(
    String name, {
    SecretStore? secrets,
    SettingsStore? settings,
  }) async {
    final engine = await FerretEngine.create(
      secrets: secrets ?? MemorySecretStore(),
      settings: settings ?? MemorySettingsStore(),
      device: LocalDevice(
        name: name,
        platform: .PLATFORM_LINUX,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: _SilentDiscovery(),
      port: 0,
    );
    await engine.start();
    engines.add(engine);
    return engine;
  }

  test('a restarted device reconnects without a failed handshake', () async {
    final secrets = MemorySecretStore();
    final settings = MemorySettingsStore();
    final windows = await start('Windows');
    final first = await start('WSL', secrets: secrets, settings: settings);

    final handle = await windows.createPairingOffer();
    final offer = PairingCodes.parseOffer(handle.qrText);
    if (offer == null) {
      fail('The offer did not parse');
    }

    offer
      ..hosts.clear()
      ..hosts.add('127.0.0.1')
      ..port = windows.port;
    expect(await first.pairWithOffer(offer), isA<Paired>());
    await _until(() => windows.sessions.isNotEmpty);

    await first.stop();
    engines.remove(first);
    await _until(() => windows.sessions.isEmpty);

    for (var round = 0; round < 3; round++) {
      final again = await start('WSL', secrets: secrets, settings: settings);
      await Future.wait([
        windows.connect('127.0.0.1', again.port),
        again.connect('127.0.0.1', windows.port),
      ]);
      await _until(
        () => windows.sessions.isNotEmpty && again.sessions.isNotEmpty,
      );
      await again.stop();
      engines.remove(again);
      await _until(() => windows.sessions.isEmpty);
    }

    expect(failures, isEmpty);
  });
}

/// The duplicate the other end closed while this end still wrote to it.
/// Whether the close or the write comes first is a race: this end sees
/// the channel close, or the socket's own error. That is a broken pipe
/// (32) or a reset (54 on macOS, 104 on Linux), and on Windows aborted
/// (10053) or reset (10054).
bool _closedByTheOtherEnd(String message) =>
    message.contains('SessionClosedException') ||
    message.contains('errno = 32)') ||
    message.contains('errno = 54)') ||
    message.contains('errno = 104)') ||
    message.contains('errno = 10053') ||
    message.contains('errno = 10054');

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

Future<void> _until(
  bool Function() condition, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Condition not met within $timeout');
    }

    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}
