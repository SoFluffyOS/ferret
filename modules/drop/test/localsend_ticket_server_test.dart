import 'dart:io';

import 'package:core/core.dart';
import 'package:drop/drop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interop_localsend/interop_localsend.dart';

/// The server a paired phone uploads to while receiving from LocalSend is
/// off.
void main() {
  late LocalSendIdentity identity;
  late Directory inbox;

  setUpAll(() async {
    identity = await LocalSendIdentity.generate();
  });

  setUp(() async {
    inbox = await Directory.systemTemp.createTemp('ferret_ticket_server');
  });

  tearDown(() => inbox.delete(recursive: true));

  Future<LocalSendBridge> bridge({
    int port = 0,
    TransferRegistry? registry,
  }) async {
    final secrets = MemorySecretStore();
    await secrets.write('drop.localsend_identity', identity.encode());
    final bridge = LocalSendBridge(
      registry: registry ?? TransferRegistry(),
      store: FolderReceiveStore(() async => inbox.path),
      settings: MemorySettingsStore(),
      describeSelf: () => (alias: 'Laptop', model: 'Mac', type: .desktop),
      secrets: secrets,
      options: LocalSendOptions(
        port: port,
        bindAddress: InternetAddress.loopbackIPv4,
        useMulticast: false,
        scanAddresses: false,
      ),
    );
    addTearDown(bridge.dispose);
    return bridge;
  }

  Future<({LocalSendTicket? ticket, UploadTicketRefusal? refusal})> admit(
    LocalSendBridge bridge,
  ) => bridge.admitPaired(
    deviceId: 'phone-id',
    deviceName: 'Phone',
    address: InternetAddress.loopbackIPv4,
    files: const [LocalSendFile(id: 'one', fileName: 'one.txt', size: 3)],
    ask: false,
  );

  test('listens on any free port, not LocalSend\'s own', () async {
    final probe = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final localSendPort = probe.port;
    await probe.close();
    final ticketBridge = await bridge(port: localSendPort);

    final answer = await admit(ticketBridge);

    expect(answer.ticket?.port, isNotNull);
    expect(answer.ticket?.port, isNot(localSendPort));
    expect(answer.ticket?.port, ticketBridge.ticketPort);
  });

  test('a ticket that failed while opening stops its server', () async {
    final ticketBridge = await bridge(registry: _FailingRegistry());

    await expectLater(admit(ticketBridge), throwsA(isA<StateError>()));

    expect(ticketBridge.ticketPort, isNull);
  });

  test(
    'a ticket asked for while the last server stops gets a new one',
    () async {
      final ticketBridge = await bridge();
      final first = await admit(ticketBridge);
      final firstTicket = first.ticket;
      if (firstTicket == null) {
        fail('No ticket: ${first.refusal}');
      }

      await ticketBridge.cancelTicket(
        firstTicket.session.sessionId,
        deviceId: 'phone-id',
      );
      final second = await admit(ticketBridge);

      expect(second.ticket, isNotNull);
      expect(second.ticket?.port, ticketBridge.ticketPort);
    },
  );
}

/// Fails as the upload starts, after the server opened its session.
class _FailingRegistry extends TransferRegistry {
  @override
  void put(Transfer transfer) {
    if (transfer.status == .transferring) {
      throw StateError('registry is gone');
    }

    super.put(transfer);
  }
}
