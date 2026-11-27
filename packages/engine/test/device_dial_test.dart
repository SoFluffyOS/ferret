import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

/// A shortcut dials the device it needs while the engine, just started,
/// dials it too. Two handshakes would close the first session as a
/// duplicate, and the shortcut would fail.
void main() {
  final engines = <FerretEngine>[];

  tearDown(() async {
    for (final engine in engines) {
      await engine.stop();
    }

    engines.clear();
  });

  Future<FerretEngine> create(
    String name, {
    Future<ByteConnection> Function(String host, int port)? connect,
  }) async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: LocalDevice(
        name: name,
        platform: .PLATFORM_ANDROID,
        formFactor: .FORM_FACTOR_PHONE,
      ),
      discovery: _SilentDiscovery(),
      port: 0,
      ownAddresses: () async => const {},
      connect: connect,
    );
    engines.add(engine);
    return engine;
  }

  Future<void> trust(FerretEngine here, FerretEngine there, {int? lastPort}) =>
      here.trustStore.save(
        TrustedDevice(
          id: there.identity.deviceId,
          name: there.device.name,
          platform: there.device.platform,
          formFactor: there.device.formFactor,
          publicKey: there.identity.publicKey,
          pairedAt: DateTime(2026),
          lastHost: switch (lastPort) {
            null => null,
            _ => '127.0.0.1',
          },
          lastPort: lastPort,
        ),
      );

  test(
    'dialing a device that is already being dialed opens one session',
    () async {
      final laptop = await create('Laptop');
      await laptop.start();

      var dials = 0;
      final phone = await create(
        'Phone',
        connect: (host, port) async {
          dials++;
          await Future<void>.delayed(const Duration(milliseconds: 300));
          return SocketConnection.connect(host, port);
        },
      );
      await trust(phone, laptop, lastPort: laptop.port);
      await trust(laptop, phone);
      await phone.start();

      await phone.connect(
        '127.0.0.1',
        laptop.port,
        expectedDeviceId: laptop.identity.deviceId,
      );
      await _until(
        () => phone.sessions.isNotEmpty && laptop.sessions.isNotEmpty,
      );
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(dials, 1);
      expect(phone.sessions, hasLength(1));
      expect(laptop.sessions, hasLength(1));
      expect(phone.sessions.single.isClosed, isFalse);
    },
  );

  test('dialing a device that is connected keeps its session', () async {
    final laptop = await create('Laptop');
    await laptop.start();

    var dials = 0;
    final phone = await create(
      'Phone',
      connect: (host, port) {
        dials++;
        return SocketConnection.connect(host, port);
      },
    );
    await trust(phone, laptop, lastPort: laptop.port);
    await trust(laptop, phone);
    await phone.start();
    await _until(() => phone.sessions.isNotEmpty && laptop.sessions.isNotEmpty);
    final session = phone.sessions.single;

    await phone.connect(
      '127.0.0.1',
      laptop.port,
      expectedDeviceId: laptop.identity.deviceId,
    );

    expect(dials, 1);
    expect(phone.sessions.single, same(session));
    expect(session.isClosed, isFalse);
  });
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
