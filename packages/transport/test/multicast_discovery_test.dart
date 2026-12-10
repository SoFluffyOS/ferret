import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

void main() {
  test('broadcasts to each network once, not to everyone', () {
    final targets = MulticastDiscovery.broadcastTargets([
      InternetAddress('192.168.1.83'),
      InternetAddress('192.168.1.84'),
      InternetAddress('10.0.7.2'),
    ]);

    expect(targets.map((target) => target.address), [
      '192.168.1.255',
      '10.0.7.255',
    ]);
  });

  test('broadcasts to everyone when no network is known', () {
    final targets = MulticastDiscovery.broadcastTargets(const []);

    expect(targets.single.address, '255.255.255.255');
  });

  test('a question names nobody, and older versions ignore it', () {
    expect(MulticastDiscovery.question, [0x46, 0x52, 0x54, 0x02]);
    expect(isQuestion(MulticastDiscovery.question), isTrue);
    expect(decodeAnnounce(MulticastDiscovery.question), isNull);
    expect(
      isQuestion(encodeAnnounce(Announce(deviceId: 'abcdabcdabcdabcd'))),
      isFalse,
    );
  });

  test('announcing can be turned off before it starts', () async {
    final discovery = MulticastDiscovery();

    await discovery.setAnnouncing(false);

    expect(discovery.isAnnouncing, isFalse);
  });

  test('starts while packets arrive before the group is joined', () async {
    final port = await _freePort();
    final sender = await RawDatagramSocket.bind(
      InternetAddress.loopbackIPv4,
      0,
    );
    final flood = Timer.periodic(const Duration(milliseconds: 1), (_) {
      sender.send(MulticastDiscovery.question, sender.address, port);
    });
    addTearDown(() {
      flood.cancel();
      sender.close();
    });

    final started = await _finishesWithin(const Duration(seconds: 5), port);

    expect(started, isTrue);
  });

  test(
    'starting twice at once leaves nothing listening once stopped',
    () async {
      final port = await _freePort();
      final discovery = MulticastDiscovery(port: port);
      final heard = <DiscoveredPeer>[];
      final peers = discovery.peers.listen(heard.add);
      addTearDown(peers.cancel);
      final self = Announce(deviceId: 'abcdabcdabcdabcd');
      await discovery.setAnnouncing(false);

      await Future.wait([discovery.start(self), discovery.start(self)]);
      await discovery.stop();
      final sender = await RawDatagramSocket.bind(
        InternetAddress.loopbackIPv4,
        0,
      );
      addTearDown(sender.close);
      sender.send(
        encodeAnnounce(Announce(deviceId: 'efefefefefefefef')),
        sender.address,
        port,
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));

      expect(heard, isEmpty);
    },
  );
}

Future<int> _freePort() async {
  final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  final port = socket.port;
  socket.close();
  return port;
}

/// Starts and stops discovery in its own isolate, since a stuck start
/// keeps its isolate busy for good, timers included. Each round is another
/// chance for a packet to land before the group is joined.
Future<bool> _finishesWithin(Duration limit, int port) async {
  final done = ReceivePort();
  final isolate = await Isolate.spawn(_startAndStop, (done.sendPort, port));

  try {
    await done.first.timeout(limit);
    return true;
  } on TimeoutException {
    return false;
  } finally {
    isolate.kill(priority: Isolate.immediate);
    done.close();
  }
}

Future<void> _startAndStop((SendPort, int) args) async {
  final (done, port) = args;
  final discovery = MulticastDiscovery(port: port);

  await discovery.setAnnouncing(false);
  for (var round = 0; round < 20; round++) {
    await discovery.start(Announce(deviceId: 'abcdabcdabcdabcd'));
    await discovery.stop();
  }

  done.send(true);
}
