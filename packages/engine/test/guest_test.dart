import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:fixnum/fixnum.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

void main() {
  late _Bus bus;
  final engines = <FerretEngine>[];

  setUp(() => bus = _Bus());

  tearDown(() async {
    for (final engine in engines) {
      await engine.stop();
    }

    engines.clear();
  });

  Future<FerretEngine> startEngine(
    String name, {
    List<Feature> features = const [],
  }) async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: LocalDevice(
        name: name,
        platform: .PLATFORM_LINUX,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      features: features,
      discovery: bus.join(),
      port: 0,
    );
    await engine.start();
    engines.add(engine);
    return engine;
  }

  test(
    'a device that takes guests shows up, and a guest shares once',
    () async {
      final laptopEcho = _EchoFeature();
      final laptop = await startEngine('Laptop', features: [laptopEcho]);
      final phone = await startEngine('Phone', features: [_EchoFeature()]);

      final window = laptop.openToGuests('echo');
      await _until(() => phone.guestPeers.isNotEmpty);
      expect(phone.guestPeers.single.name, 'Laptop');

      final session = await phone.visitAsGuest(
        laptop.identity.deviceId,
        'echo',
      );
      await _until(
        () => laptop.guestSessionFor(phone.identity.deviceId, 'echo') != null,
      );
      final there = laptop.guestSessionFor(phone.identity.deviceId, 'echo');

      expect(session.isGuest, isTrue);
      expect(session.guestCode, hasLength(6));
      expect(there?.guestCode, session.guestCode);
      expect(there?.remoteDevice?.name, 'Phone');

      final pong = await session.call(
        'echo',
        Ping(sentAtMs: Int64(7)),
        Pong.new,
      );
      expect(pong.pingSentAtMs, Int64(7));
      expect(laptopEcho.guests, [true]);

      expect(laptop.trustStore.isTrusted(phone.identity.deviceId), isFalse);
      expect(phone.trustStore.isTrusted(laptop.identity.deviceId), isFalse);
      expect(laptop.sessions, isEmpty);
      expect(phone.sessions, isEmpty);
      window.close();
    },
  );

  test('without a guest window the device says no', () async {
    final laptop = await startEngine('Laptop', features: [_EchoFeature()]);
    final phone = await startEngine('Phone', features: [_EchoFeature()]);

    final window = laptop.openToGuests('echo');
    await _until(() => phone.guestPeers.isNotEmpty);
    window.close();

    await expectLater(
      phone.visitAsGuest(laptop.identity.deviceId, 'echo'),
      throwsA(
        isA<GuestFailure>().having(
          (failure) => failure.reason,
          'reason',
          anyOf(GuestFailureReason.refused, GuestFailureReason.unreachable),
        ),
      ),
    );
    await _until(() => phone.guestPeers.isEmpty);
  });

  test('a guest window for one feature lets no guest use another', () async {
    final laptopOther = _EchoFeature(id: 'other');
    final laptop = await startEngine(
      'Laptop',
      features: [_EchoFeature(), laptopOther],
    );
    final phone = await startEngine(
      'Phone',
      features: [
        _EchoFeature(),
        _EchoFeature(id: 'other'),
      ],
    );

    laptop.openToGuests('echo');
    await _until(() => phone.guestPeers.isNotEmpty);
    await expectLater(
      phone.visitAsGuest(laptop.identity.deviceId, 'other'),
      throwsA(isA<GuestFailure>()),
    );

    final session = await phone.visitAsGuest(laptop.identity.deviceId, 'echo');
    await expectLater(
      session.request('other', Ping(sentAtMs: Int64(1))),
      throwsA(isA<RemoteErrorException>()),
    );

    // Past this side's own check, straight on the wire.
    await session.channel.send(
      Envelope(
        id: Int64(900),
        feature: 'other',
        type: Ping().payloadType,
        payload: Ping(sentAtMs: Int64(2)).toPayload(),
        expectsReply: true,
      ).writeToBuffer(),
    );
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(laptopOther.guests, isEmpty);
  });

  test('one guest at a time', () async {
    final laptop = await startEngine('Laptop', features: [_EchoFeature()]);
    final phone = await startEngine('Phone', features: [_EchoFeature()]);
    final tablet = await startEngine('Tablet', features: [_EchoFeature()]);

    laptop.openToGuests('echo');
    await _until(
      () => phone.guestPeers.isNotEmpty && tablet.guestPeers.isNotEmpty,
    );
    final first = await phone.visitAsGuest(laptop.identity.deviceId, 'echo');
    await _until(
      () => laptop.guestSessionFor(phone.identity.deviceId, 'echo') != null,
    );

    await expectLater(
      tablet.visitAsGuest(laptop.identity.deviceId, 'echo'),
      throwsA(
        isA<GuestFailure>().having(
          (failure) => failure.reason,
          'reason',
          GuestFailureReason.refused,
        ),
      ),
    );

    await first.close();
    await _until(
      () => laptop.guestSessionFor(phone.identity.deviceId, 'echo') == null,
    );
    final second = await tablet.visitAsGuest(laptop.identity.deviceId, 'echo');
    expect(second.isGuest, isTrue);
  });

  test('two guests arriving at once: only one gets in', () async {
    final laptop = await startEngine('Laptop', features: [_EchoFeature()]);
    final phone = await startEngine('Phone', features: [_EchoFeature()]);
    final tablet = await startEngine('Tablet', features: [_EchoFeature()]);

    laptop.openToGuests('echo');
    await _until(
      () => phone.guestPeers.isNotEmpty && tablet.guestPeers.isNotEmpty,
    );

    Future<bool> visit(FerretEngine guest) => guest
        .visitAsGuest(laptop.identity.deviceId, 'echo')
        .then((_) => true, onError: (Object _) => false);
    final admitted = await Future.wait([visit(phone), visit(tablet)]);

    expect(admitted.where((inside) => inside), hasLength(1));
  });

  test('a guest from a device leaves the visit to it open', () async {
    final laptop = await startEngine('Laptop', features: [_EchoFeature()]);
    final phone = await startEngine('Phone', features: [_EchoFeature()]);

    // One after the other: the bus announces once, never again later.
    laptop.openToGuests('echo');
    await _until(() => phone.guestPeers.isNotEmpty);
    phone.openToGuests('echo');
    await _until(() => laptop.guestPeers.isNotEmpty);

    // Both at once, so neither finds the other's session to share.
    final [toLaptop, toPhone] = await Future.wait([
      phone.visitAsGuest(laptop.identity.deviceId, 'echo'),
      laptop.visitAsGuest(phone.identity.deviceId, 'echo'),
    ]);
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(toLaptop.isClosed, isFalse);
    expect(toPhone.isClosed, isFalse);
    final pong = await toLaptop.call(
      'echo',
      Ping(sentAtMs: Int64(3)),
      Pong.new,
    );
    expect(pong.pingSentAtMs, Int64(3));
  });

  test(
    'the six digits differ from pairing ones for the same handshake',
    () async {
      final hash = List<int>.generate(32, (index) => index);
      final requester = List<int>.filled(16, 1);
      final answerer = List<int>.filled(16, 2);

      final guest = await PairingCodes.guestCode(
        hash,
        requesterNonce: requester,
        answererNonce: answerer,
      );
      final pairing = await PairingCodes.comparisonCode(
        hash,
        requesterNonce: requester,
        answererNonce: answerer,
      );

      expect(guest, hasLength(6));
      expect(guest, isNot(pairing));
    },
  );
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

/// Answers a Ping with a Pong, and notes whether each came from a guest.
class _EchoFeature extends Feature {
  _EchoFeature({this.id = 'echo'});

  @override
  final String id;

  final List<bool> guests = [];

  @override
  Future<GeneratedMessage?> onEnvelope(
    Session session,
    Envelope envelope,
  ) async {
    final ping = payloadOf(envelope, Ping.new);
    if (ping == null) {
      return null;
    }

    guests.add(session.isGuest);
    return Pong(pingSentAtMs: ping.sentAtMs);
  }
}

/// Discovery over an in-memory bus, so tests don't need multicast.
class _Bus {
  final List<_BusDiscovery> members = [];

  Discovery join() {
    final member = _BusDiscovery(this);
    members.add(member);
    return member;
  }
}

class _BusDiscovery implements Discovery {
  _BusDiscovery(this.bus);

  final _Bus bus;
  final StreamController<DiscoveredPeer> _peers = .broadcast();
  Announce? self;

  @override
  Stream<DiscoveredPeer> get peers => _peers.stream;

  @override
  Future<void> start(Announce self) async {
    this.self = self;
    await announceNow();
  }

  @override
  Future<void> announceNow() async {
    final announce = self;
    if (announce == null) {
      return;
    }

    for (final member in bus.members) {
      if (member != this) {
        member._peers.add(
          DiscoveredPeer(announce: announce, host: '127.0.0.1'),
        );
      }
    }
  }

  @override
  Future<void> stop() async => self = null;
}
