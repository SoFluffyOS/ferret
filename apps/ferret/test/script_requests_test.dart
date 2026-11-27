// ignore_for_file: depend_on_referenced_packages
import 'dart:async';

import 'package:clipboard/clipboard.dart';
import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:ferret_clipboard/ferret_clipboard.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/protocol.dart';
import 'package:scripting/scripting.dart';
import 'package:transport/transport.dart';

class _NoDiscovery implements Discovery {
  @override
  Stream<DiscoveredPeer> get peers => const Stream.empty();

  @override
  Future<void> start(Announce self) async {}

  @override
  Future<void> announceNow() async {}

  @override
  Future<void> stop() async {}
}

class _Clipboard implements ClipboardPlatform {
  final List<ClipboardContent> writes = [];

  @override
  ClipboardAccess get access => .always;

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<ClipboardContent?> read() async => writes.lastOrNull;

  @override
  Future<void> write(ClipboardContent content) async => writes.add(content);

  @override
  Future<void> startWatching() async {}

  @override
  Future<void> stopWatching() async {}
}

/// An iPhone with its storage, so it can start again as itself, the way
/// a shortcut starts Ferret while it's closed.
class _Phone {
  final secrets = MemorySecretStore();
  final settings = MemorySettingsStore();

  Future<FerretEngine> start() async {
    final engine = await FerretEngine.create(
      secrets: secrets,
      settings: settings,
      device: const LocalDevice(
        name: 'iPhone',
        platform: .PLATFORM_IOS,
        formFactor: .FORM_FACTOR_PHONE,
      ),
      features: [ClipboardFeature(clipboard: _Clipboard.new)],
      discovery: _NoDiscovery(),
      port: 0,
    );
    await engine.start();
    return engine;
  }
}

void main() {
  final running = <FerretEngine>[];

  tearDown(() async {
    for (final engine in running) {
      await engine.stop();
    }

    running.clear();
  });

  Future<(FerretEngine, _Clipboard)> startComputer() async {
    final clipboard = _Clipboard();
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      features: [ClipboardFeature(clipboard: () => clipboard)],
      discovery: _NoDiscovery(),
      port: 0,
    );
    await engine.start();
    running.add(engine);
    return (engine, clipboard);
  }

  Future<void> pair(FerretEngine phone, FerretEngine computer) async {
    final handle = await computer.createPairingOffer();
    final offer = PairingCodes.parseOffer(handle.qrText);
    if (offer == null) {
      fail('The offer did not parse');
    }

    offer
      ..hosts.clear()
      ..hosts.add('127.0.0.1')
      ..port = computer.port;
    expect(await phone.pairWithOffer(offer), isA<Paired>());
    await _until(() => phone.sessions.isNotEmpty);
  }

  const request = ScriptRequest(
    source: .shortcuts,
    command: 'clipboard_send',
    value: 'hello',
  );

  test(
    'a request right after a cold start waits for the computer to connect',
    () async {
      final (computer, clipboard) = await startComputer();
      final phone = _Phone();
      final first = await phone.start();
      await pair(first, computer);
      await first.stop();
      await _until(() => computer.sessions.isEmpty);

      final again = await phone.start();
      running.add(again);
      final requests = ScriptRequests(again, CliControl.forEngine(again));

      final answer = await requests.run(request);

      expect(answer['ok'], isTrue);
      expect(answer['timings'], containsPair('connect_ms', isA<int>()));
      await _until(() => clipboard.writes.isNotEmpty);
      expect(clipboard.writes.single.text, 'hello');
    },
  );

  test('a device named by the start of its name is waited for', () async {
    final (computer, clipboard) = await startComputer();
    final phone = _Phone();
    final first = await phone.start();
    await pair(first, computer);
    await first.stop();
    await _until(() => computer.sessions.isEmpty);

    final again = await phone.start();
    running.add(again);
    final requests = ScriptRequests(again, CliControl.forEngine(again));

    final answer = await requests.run(
      const ScriptRequest(
        source: .shortcuts,
        command: 'clipboard_send',
        device: 'macbook',
        value: 'hello',
      ),
    );

    expect(answer['ok'], isTrue);
    await _until(() => clipboard.writes.isNotEmpty);
  });

  test('a device that is not paired answers at once', () async {
    final phone = _Phone();
    final engine = await phone.start();
    running.add(engine);
    final requests = ScriptRequests(
      engine,
      CliControl.forEngine(engine),
      connectWait: const Duration(seconds: 5),
    );

    final waited = Stopwatch()..start();
    final answer = await requests.run(
      const ScriptRequest(
        source: .shortcuts,
        command: 'clipboard_send',
        device: 'iPad',
        value: 'hello',
      ),
    );

    expect(answer['error'], 'unknown_device');
    expect(waited.elapsed, lessThan(const Duration(seconds: 1)));
  });

  test(
    'with nothing to reach, it waits the whole time, then gives up',
    () async {
      final phone = _Phone();
      final engine = await phone.start();
      running.add(engine);
      final requests = ScriptRequests(
        engine,
        CliControl.forEngine(engine),
        connectWait: const Duration(milliseconds: 300),
      );

      final waited = Stopwatch()..start();
      final answer = await requests.run(request);

      expect(answer['ok'], isFalse);
      expect(
        waited.elapsed,
        greaterThanOrEqualTo(const Duration(milliseconds: 300)),
      );
      expect(waited.elapsed, lessThan(const Duration(seconds: 2)));
    },
  );

  test('a paused Ferret answers at once', () async {
    final phone = _Phone();
    final engine = await phone.start();
    await engine.stop();
    final requests = ScriptRequests(
      engine,
      CliControl.forEngine(engine),
      connectWait: const Duration(seconds: 5),
    );

    final waited = Stopwatch()..start();
    final answer = await requests.run(request);

    expect(answer, {'ok': false, 'error': 'paused'});
    expect(waited.elapsed, lessThan(const Duration(seconds: 1)));
  });

  test('a device that left is seen when it left', () async {
    final (computer, _) = await startComputer();
    final phone = _Phone();
    final engine = await phone.start();
    running.add(engine);
    await pair(engine, computer);
    final requests = ScriptRequests(engine, CliControl.forEngine(engine));
    final connected = requests.devicesToShare().single;
    expect(connected['connected'], isTrue);

    await Future<void>.delayed(const Duration(milliseconds: 50));
    await computer.stop();
    await _until(() => engine.sessions.isEmpty);
    final beforeLeaving = DateTime.now().millisecondsSinceEpoch;
    final left = requests.devicesToShare().single;

    expect(left['connected'], isFalse);
    expect(left['seen_at'], greaterThanOrEqualTo(beforeLeaving));
    expect(requests.devicesToShare().single, left);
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
