import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

/// The first announce of a device on this same computer waits for the
/// check of which account runs it; a newer announce can be handled first.
void main() {
  late _HandDiscovery discovery;
  late Completer<bool> accountCheck;
  late FerretEngine engine;

  setUp(() async {
    discovery = _HandDiscovery();
    accountCheck = Completer<bool>();
    engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'Laptop',
        platform: .PLATFORM_LINUX,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: discovery,
      port: 0,
      sameAccount: SameAccount(listens: (_) => accountCheck.future),
      ownAddresses: () async => {'127.0.0.1'},
    );
    await engine.start();
  });

  tearDown(() async {
    if (!accountCheck.isCompleted) {
      accountCheck.complete(true);
    }

    await engine.stop();
  });

  test('an older announce finishing late never hides a newer one', () async {
    discovery.hear(takesGuests: false);
    await pumpEventQueue();
    discovery.hear(takesGuests: true);
    await pumpEventQueue();
    accountCheck.complete(true);
    await pumpEventQueue();

    expect(engine.guestPeers.map((peer) => peer.name), ['Phone']);
  });

  test('a newer announce turned away leaves the older one to land', () async {
    discovery.hear(takesGuests: true);
    await pumpEventQueue();
    // From this computer on this device's own port: its own echo through
    // a virtual machine's NAT, never a device to list.
    discovery.hear(takesGuests: false, port: engine.port);
    await pumpEventQueue();
    accountCheck.complete(true);
    await pumpEventQueue();

    expect(engine.guestPeers.map((peer) => peer.name), ['Phone']);
  });

  test('nothing is kept about announces once they are handled', () async {
    for (var index = 0; index < 50; index++) {
      discovery
        ..hear(takesGuests: true, deviceId: 'device$index')
        ..hear(takesGuests: false, deviceId: 'device$index');
    }
    await pumpEventQueue();

    expect(engine.announcesInHand, 50);

    accountCheck.complete(true);
    await pumpEventQueue();

    expect(engine.announcesInHand, 0);
  });

  test('announces still in hand when the engine stops let go', () async {
    discovery.hear(takesGuests: true);
    await pumpEventQueue();
    await engine.stop();
    accountCheck.complete(true);
    await pumpEventQueue();

    expect(engine.announcesInHand, 0);
  });
}

class _HandDiscovery implements Discovery {
  final StreamController<DiscoveredPeer> _peers = .broadcast(sync: true);

  void hear({
    required bool takesGuests,
    String deviceId = 'phonedeviceid000',
    int port = 1,
  }) => _peers.add(
    DiscoveredPeer(
      announce: Announce(
        deviceId: deviceId,
        name: 'Phone',
        platform: .PLATFORM_LINUX,
        port: port,
        takesGuests: takesGuests,
      ),
      host: '127.0.0.1',
    ),
  );

  @override
  Stream<DiscoveredPeer> get peers => _peers.stream;

  @override
  Future<void> start(Announce self) async {}

  @override
  Future<void> announceNow() async {}

  @override
  Future<void> stop() async {}
}
