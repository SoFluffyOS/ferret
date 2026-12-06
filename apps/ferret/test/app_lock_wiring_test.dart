import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/protocol.dart';
import 'package:scripting/scripting.dart';
import 'package:transport/transport.dart';

class _Lock extends ChangeNotifier implements AppLockStatus {
  bool _locked = false;

  @override
  bool get isLocked => _locked;

  void setLocked({required bool locked}) {
    _locked = locked;
    notifyListeners();
  }
}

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

void main() {
  final devices = <CliDevice>[
    (id: 'aaaa-1111', name: 'Pixel 7', isConnected: true),
  ];

  group('ferret-cli while Ferret is locked', () {
    test('every command but status answers locked, and runs nothing', () async {
      final lock = _Lock()..setLocked(locked: true);
      final ran = <String>[];
      final control = CliControl(
        devices: () => devices,
        isLocked: () => lock.isLocked,
        ring: (id) async {
          ran.add('ring');
          return 'ringing';
        },
        latestClip: () {
          ran.add('clip');
          return (text: 'secret', from: 'Pixel 7', at: DateTime(2026));
        },
        sendText: (text, id) async {
          ran.add('send');
          return 'sent';
        },
        actionsOf: (id) {
          ran.add('actions');
          return const [];
        },
        runAction: (id, action) async {
          ran.add('run');
          return (result: 'done', exitCode: 0);
        },
        wake: (id) async {
          ran.add('wake');
          return 'sent';
        },
        openLink: (id, link) async {
          ran.add('open');
          return 'opened';
        },
        notify: (id, title, body) async {
          ran.add('notify');
          return 'shown';
        },
        sendFiles: (id, paths) async {
          ran.add('files');
          return 'sending';
        },
        takePicture: (id, {required document}) async {
          ran.add('camera');
          return (result: 'done', path: '/tmp/a.jpg');
        },
        media: (id, action) async {
          ran.add('media');
          return 'done';
        },
      );

      for (final command in [
        CliControl.ringCommand,
        CliControl.clipboardGetCommand,
        CliControl.clipboardSendCommand,
        CliControl.actionListCommand,
        CliControl.actionRunCommand,
        CliControl.wakeCommand,
        CliControl.openCommand,
        CliControl.notifyCommand,
        CliControl.sendFilesCommand,
        CliControl.cameraCommand,
        CliControl.lockCommand,
        CliControl.mediaCommand,
        'devices',
        'offer',
      ]) {
        final answer = await control.handle(command, {
          'device': 'Pixel',
          'text': 'hi',
          'link': 'https://example.com',
          'paths': ['/tmp/a'],
          'title': 'Hi',
          'action': 'restart',
        });
        expect(answer, CliControl.lockedAnswer, reason: command);
      }

      expect(ran, isEmpty);
      expect(await control.handle(CliControl.statusCommand, {}), {
        'ok': true,
        'locked': true,
      });

      lock.setLocked(locked: false);
      expect(
        (await control.handle(CliControl.ringCommand, {
          'device': 'Pixel',
        }))['ok'],
        isTrue,
      );
    });

    test('a command that locks while it waits answers locked', () async {
      final lock = _Lock();
      final picture = Completer<CliPicture>();
      final control = CliControl(
        devices: () => devices,
        isLocked: () => lock.isLocked,
        takePicture: (id, {required document}) => picture.future,
      );

      final answer = control.handle(CliControl.cameraCommand, {
        'device': 'Pixel',
      });
      await pumpEventQueue();
      lock.setLocked(locked: true);
      picture.complete((result: 'done', path: '/tmp/a.jpg'));

      expect(await answer, CliControl.lockedAfterAnswer);
    });

    test('the phone clipboard send still answers once locked', () async {
      final lock = _Lock();
      final sent = Completer<String>();
      final control = CliControl(
        devices: () => devices,
        isLocked: () => lock.isLocked,
        allowedWhileLocked: CliControl.phoneCommandsWhileLocked,
        sendText: (text, id) => sent.future,
      );

      final answer = control.handle(CliControl.clipboardSendCommand, {
        'text': 'hi',
      });
      await pumpEventQueue();
      lock.setLocked(locked: true);
      sent.complete('sent');

      expect(await answer, isNot(CliControl.lockedAnswer));
    });

    test('watch sends one locked line and ends', () async {
      final lock = _Lock()..setLocked(locked: true);

      final lines = await CliControl.watchUnlessLocked(
        () => Stream.value({'type': 'ready'}),
        lock: lock,
      ).toList();

      expect(lines, [CliControl.lockedAnswer]);
    });

    test('watch stops streaming the moment Ferret locks', () async {
      final lock = _Lock();
      final events = StreamController<Map<String, Object?>>();
      final lines = <Map<String, Object?>>[];
      final done = Completer<void>();
      CliControl.watchUnlessLocked(() => events.stream, lock: lock).listen(
        lines.add,
        onDone: done.complete,
      );

      events.add({'type': 'ready'});
      await pumpEventQueue();
      lock.setLocked(locked: true);
      await done.future;
      events.add({'type': 'clipboard.received'});
      await pumpEventQueue();

      expect(lines, [
        {'type': 'ready'},
        CliControl.lockedAnswer,
      ]);
      await events.close();
    });
  });

  test('hooks still run while locked, but with no private names', () async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      features: [ScriptingFeature()],
      discovery: _NoDiscovery(),
      port: 0,
    );
    addTearDown(engine.stop);
    final lock = _Lock();
    final events = ScriptEvents(
      engine,
      ScriptEventHub(),
      isLocked: () => lock.isLocked,
    );

    expect(events.showsNamesFrom('aaaa-1111'), isTrue);
    lock.setLocked(locked: true);
    expect(events.showsNamesFrom('aaaa-1111'), isFalse);
  });

  test('an event made before the lock goes out without its names', () async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      features: [ScriptingFeature()],
      discovery: _NoDiscovery(),
      port: 0,
    );
    addTearDown(engine.stop);
    final lock = _Lock();
    final events = ScriptEvents(
      engine,
      ScriptEventHub(),
      isLocked: () => lock.isLocked,
    );

    await engine.trustStore.save(
      TrustedDevice(
        id: 'aaaa-1111',
        name: "Alice's work phone",
        platform: .PLATFORM_ANDROID,
        formFactor: .FORM_FACTOR_PHONE,
        publicKey: Uint8List(32),
        pairedAt: DateTime(2026, 11),
      ),
    );

    final event = events.eventOf(
      ScriptEventType.notificationReceived,
      'aaaa-1111',
      private: {'title': 'Mom'},
      content: {'text': 'Dinner at 7?'},
    );
    expect(event.toJson(includeContent: true), containsPair('title', 'Mom'));
    final nameBefore = (event.toJson()['device']! as Map)['name'];
    lock.setLocked(locked: true);

    final json = event.toJson(includeContent: true);
    expect(json.containsKey('title'), isFalse);
    expect(json.containsKey('text'), isFalse);
    expect(nameBefore, "Alice's work phone");
    expect(json['device'], {'id': 'aaaa-1111', 'name': 'aaaa-1111'});
  });

  test('Tasker and Shortcuts only send the clipboard while locked', () async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'Pixel 7',
        platform: .PLATFORM_ANDROID,
        formFactor: .FORM_FACTOR_PHONE,
      ),
      features: [ScriptingFeature()],
      discovery: _NoDiscovery(),
      port: 0,
    );
    await engine.start();
    addTearDown(engine.stop);
    final lock = _Lock()..setLocked(locked: true);
    final requests = ScriptRequests(
      engine,
      ScriptRequests.controlFor(engine, lock: lock),
      connectWait: Duration.zero,
    );

    Future<Map<String, Object?>> run(String command) => requests.run(
      ScriptRequest(source: .shortcuts, command: command, value: 'hi'),
    );

    for (final command in [
      CliControl.ringCommand,
      CliControl.clipboardGetCommand,
      CliControl.actionRunCommand,
      CliControl.openCommand,
      CliControl.sendFilesCommand,
      CliControl.cameraCommand,
    ]) {
      expect(await run(command), containsPair('error', 'locked'));
    }
    expect(
      await run(CliControl.clipboardSendCommand),
      isNot(containsPair('error', 'locked')),
    );

    lock.setLocked(locked: false);
    expect(
      await run(CliControl.clipboardGetCommand),
      isNot(containsPair('error', 'locked')),
    );
  });
}
