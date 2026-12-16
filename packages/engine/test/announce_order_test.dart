import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

/// The first announce of a device on this same computer waits for the
/// check of which account runs it; a newer announce can be handled first.
void main() {
  test('an older announce finishing late never hides a newer one', () async {
    final discovery = _HandDiscovery();
    final accountCheck = Completer<bool>();
    final engine = await FerretEngine.create(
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
    addTearDown(engine.stop);

    discovery.hear(takesGuests: false);
    await pumpEventQueue();
    discovery.hear(takesGuests: true);
    await pumpEventQueue();
    accountCheck.complete(true);
    await pumpEventQueue();

    expect(engine.guestPeers.map((peer) => peer.name), ['Phone']);
  });
}

class _HandDiscovery implements Discovery {
  final StreamController<DiscoveredPeer> _peers = .broadcast(sync: true);

  void hear({required bool takesGuests}) => _peers.add(
    DiscoveredPeer(
      announce: Announce(
        deviceId: 'phonedeviceid000',
        name: 'Phone',
        platform: .PLATFORM_LINUX,
        port: 1,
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
