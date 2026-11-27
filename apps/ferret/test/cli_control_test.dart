import 'dart:async';

import 'package:ferret/wiring/wiring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:media/media.dart';
import 'package:protocol/media.dart';

void main() {
  final devices = <CliDevice>[
    (id: 'aaaa-1111', name: 'Pixel 7', isConnected: true),
    (id: 'bbbb-2222', name: 'Pixel Tablet', isConnected: false),
    (id: 'cccc-3333', name: 'Family PC', isConnected: true),
  ];

  group('ring', () {
    test('rings the device whose name starts with the query', () async {
      final rung = <String>[];
      final control = CliControl(
        devices: () => devices,
        ring: (deviceId) async {
          rung.add(deviceId);
          return 'ringing';
        },
      );

      final answer = await control.handle('ring', {'device': 'family'});

      expect(rung, ['cccc-3333']);
      expect(answer, {'ok': true, 'device': 'Family PC', 'result': 'ringing'});
    });

    test('an exact name wins over other names that start the same', () async {
      final control = CliControl(
        devices: () => [
          ...devices,
          (id: 'dddd-4444', name: 'Pixel', isConnected: true),
        ],
        ring: (_) async => 'ringing',
      );

      final answer = await control.handle('ring', {'device': 'pixel'});

      expect(answer['device'], 'Pixel');
    });

    test('a query that fits several devices lists them', () async {
      final control = CliControl(
        devices: () => devices,
        ring: (_) async => 'ringing',
      );

      final answer = await control.handle('ring', {'device': 'pix'});

      expect(answer['ok'], isFalse);
      expect(answer['error'], 'ambiguous_device');
      expect(answer['candidates'], ['Pixel 7', 'Pixel Tablet']);
    });

    test('an offline device is not rung', () async {
      final control = CliControl(
        devices: () => devices,
        ring: (_) async => fail('should not ring'),
      );

      final answer = await control.handle('ring', {'device': 'Pixel Tablet'});

      expect(answer, {
        'ok': false,
        'error': 'not_connected',
        'device': 'Pixel Tablet',
      });
    });

    test('an unknown name says so', () async {
      final control = CliControl(
        devices: () => devices,
        ring: (_) async => 'ringing',
      );

      final answer = await control.handle('ring', {'device': 'iPad'});

      expect(answer['error'], 'unknown_device');
    });
  });

  group('clipboard', () {
    test('get answers the last clip that arrived', () async {
      final at = DateTime.utc(2026, 11, 19, 9);
      final control = CliControl(
        devices: () => devices,
        latestClip: () => (text: 'hello', from: 'Pixel 7', at: at),
      );

      final answer = await control.handle('clipboard_get', const {});

      expect(answer, {
        'ok': true,
        'text': 'hello',
        'from': 'Pixel 7',
        'at': '2026-11-19T09:00:00.000Z',
      });
    });

    test('get without a clip says so', () async {
      final control = CliControl(
        devices: () => devices,
        latestClip: () => null,
      );

      final answer = await control.handle('clipboard_get', const {});

      expect(answer['error'], 'no_clip');
    });

    test('send goes to one device when named', () async {
      final sent = <(String, String?)>[];
      final control = CliControl(
        devices: () => devices,
        sendText: (text, deviceId) async {
          sent.add((text, deviceId));
          return 'sent';
        },
      );

      final answer = await control.handle('clipboard_send', {
        'text': 'hi',
        'device': 'Pixel 7',
      });

      expect(sent, [('hi', 'aaaa-1111')]);
      expect(answer, {'ok': true, 'result': 'sent', 'device': 'Pixel 7'});
    });

    test('send with no text sends nothing', () async {
      final control = CliControl(
        devices: () => devices,
        sendText: (_, _) async => fail('should not send'),
      );

      final answer = await control.handle('clipboard_send', {'text': ''});

      expect(answer['error'], 'nothing_to_send');
    });
  });

  group('action', () {
    const offered = <CliAction>[
      (id: 'sleep', title: ''),
      (id: 'restart', title: ''),
      (id: 'custom.1a2b', title: 'Backup'),
    ];

    test('runs the action with that id on the named computer', () async {
      final ran = <(String, String)>[];
      final control = CliControl(
        devices: () => devices,
        actionsOf: (_) => offered,
        runAction: (deviceId, actionId) async {
          ran.add((deviceId, actionId));
          return (result: 'done', exitCode: null);
        },
      );

      final answer = await control.handle('action_run', {
        'device': 'family',
        'action': 'sleep',
      });

      expect(ran, [('cccc-3333', 'sleep')]);
      expect(answer, {
        'ok': true,
        'device': 'Family PC',
        'action': 'sleep',
        'result': 'done',
      });
    });

    test('one of its owner\'s actions goes by its name too', () async {
      final ran = <String>[];
      final control = CliControl(
        devices: () => devices,
        actionsOf: (_) => offered,
        runAction: (_, actionId) async {
          ran.add(actionId);
          return (result: 'failed', exitCode: 2);
        },
      );

      final answer = await control.handle('action_run', {
        'device': 'Family PC',
        'action': 'backup',
      });

      expect(ran, ['custom.1a2b']);
      expect(answer['ok'], isFalse);
      expect(answer['exit_code'], 2);
    });

    test('never passes on a name the computer does not offer', () async {
      final control = CliControl(
        devices: () => devices,
        actionsOf: (_) => offered,
        runAction: (_, _) async => fail('should not run'),
      );

      final answer = await control.handle('action_run', {
        'device': 'Family PC',
        'action': 'rm -rf /',
      });

      expect(answer['error'], 'unknown_action');
      expect(answer['actions'], ['sleep', 'restart', 'custom.1a2b']);
    });

    test('lists what a connected computer offers', () async {
      final control = CliControl(
        devices: () => devices,
        actionsOf: (_) => offered,
        runAction: (_, _) async => fail('should not run'),
      );

      final answer = await control.handle('action_list', {'device': 'family'});

      expect(answer['actions'], [
        {'id': 'sleep'},
        {'id': 'restart'},
        {'id': 'custom.1a2b', 'title': 'Backup'},
      ]);
    });

    test('an offline computer is not asked', () async {
      final control = CliControl(
        devices: () => devices,
        actionsOf: (_) => offered,
        runAction: (_, _) async => fail('should not run'),
      );

      final answer = await control.handle('action_run', {
        'device': 'Pixel Tablet',
        'action': 'sleep',
      });

      expect(answer['error'], 'not_connected');
    });
  });

  group('wake', () {
    test('wakes an offline computer by name', () async {
      final woken = <String>[];
      final control = CliControl(
        devices: () => devices,
        wake: (deviceId) async {
          woken.add(deviceId);
          return 'waking';
        },
      );

      final answer = await control.handle('wake', {'device': 'pixel tab'});

      expect(woken, ['bbbb-2222']);
      expect(answer, {
        'ok': true,
        'device': 'Pixel Tablet',
        'result': 'waking',
      });
    });

    test('a connected computer is already awake', () async {
      final control = CliControl(
        devices: () => devices,
        wake: (_) async => fail('should not wake'),
      );

      final answer = await control.handle('wake', {'device': 'Family PC'});

      expect(answer['error'], 'already_connected');
    });

    test('says when the computer never told how to wake it', () async {
      final control = CliControl(
        devices: () => devices,
        wake: (_) async => 'no_wake_info',
      );

      final answer = await control.handle('wake', {'device': 'Pixel Tablet'});

      expect(answer, {
        'ok': false,
        'error': 'no_wake_info',
        'device': 'Pixel Tablet',
      });
    });
  });

  group('open', () {
    test('opens a link on the named device', () async {
      final opened = <(String, String)>[];
      final control = CliControl(
        devices: () => devices,
        openLink: (deviceId, link) async {
          opened.add((deviceId, link));
          return 'opened';
        },
      );

      final answer = await control.handle('open', {
        'device': 'pixel 7',
        'link': 'https://example.com',
      });

      expect(opened, [('aaaa-1111', 'https://example.com')]);
      expect(answer, {'ok': true, 'device': 'Pixel 7', 'result': 'opened'});
    });

    test('says when it is not a link', () async {
      final control = CliControl(
        devices: () => devices,
        openLink: (_, _) async => 'not_a_link',
      );

      final answer = await control.handle('open', {
        'device': 'Pixel 7',
        'link': 'hello',
      });

      expect(answer['ok'], isFalse);
      expect(answer['error'], 'not_a_link');
    });
  });

  group('notify', () {
    test('sends the title and body to the named device', () async {
      final sent = <(String, String, String)>[];
      final control = CliControl(
        devices: () => devices,
        notify: (deviceId, title, body) async {
          sent.add((deviceId, title, body));
          return 'shown';
        },
      );

      final answer = await control.handle('notify', {
        'device': 'Pixel 7',
        'title': 'Build done',
        'body': 'All green',
      });

      expect(sent, [('aaaa-1111', 'Build done', 'All green')]);
      expect(answer['ok'], isTrue);
    });

    test('passes on that the device has not allowed it', () async {
      final control = CliControl(
        devices: () => devices,
        notify: (_, _, _) async => 'not_allowed',
      );

      final answer = await control.handle('notify', {
        'device': 'Pixel 7',
        'title': 'Hi',
      });

      expect(answer, {
        'ok': false,
        'device': 'Pixel 7',
        'result': 'not_allowed',
      });
    });

    test('an empty notice is not sent', () async {
      final control = CliControl(
        devices: () => devices,
        notify: (_, _, _) async => fail('should not send'),
      );

      final answer = await control.handle('notify', {'device': 'Pixel 7'});

      expect(answer['error'], 'nothing_to_send');
    });
  });

  group('send files', () {
    test('sends the paths to the named device', () async {
      final sent = <(String, List<String>)>[];
      final control = CliControl(
        devices: () => devices,
        sendFiles: (deviceId, paths) async {
          sent.add((deviceId, paths));
          return 'sending';
        },
      );

      final answer = await control.handle('send_files', {
        'device': 'Family PC',
        'paths': ['/tmp/a.txt'],
      });

      expect(sent.single.$1, 'cccc-3333');
      expect(answer['ok'], isTrue);
    });
  });

  group('camera', () {
    test('asks the phone and answers with where the photo was saved', () async {
      final asked = <(String, bool)>[];
      final control = CliControl(
        devices: () => devices,
        takePicture: (deviceId, {required document}) async {
          asked.add((deviceId, document));
          return (result: 'done', path: '/Downloads/Ferret/photo.jpg');
        },
      );

      final answer = await control.handle('camera', {'device': 'pixel 7'});

      expect(asked, [('aaaa-1111', false)]);
      expect(answer, {
        'ok': true,
        'device': 'Pixel 7',
        'result': 'done',
        'path': '/Downloads/Ferret/photo.jpg',
      });
    });

    test('a scan asks for a document, and Not now is not ok', () async {
      final control = CliControl(
        devices: () => devices,
        takePicture: (_, {required document}) async =>
            (result: document ? 'declined' : 'done', path: null),
      );

      final answer = await control.handle('camera', {
        'device': 'Pixel 7',
        'kind': 'document',
      });

      expect(answer['ok'], isFalse);
      expect(answer['result'], 'declined');
      expect(answer.containsKey('path'), isFalse);
    });

    test('an offline phone is not asked', () async {
      final control = CliControl(
        devices: () => devices,
        takePicture: (_, {required document}) async =>
            throw StateError('asked'),
      );

      final answer = await control.handle('camera', {
        'device': 'Pixel Tablet',
      });

      expect(answer['ok'], isFalse);
      expect(answer['error'], 'not_connected');
    });
  });

  group('lock', () {
    test('runs the lock action on the named computer', () async {
      final ran = <(String, String)>[];
      final control = CliControl(
        devices: () => devices,
        runAction: (deviceId, actionId) async {
          ran.add((deviceId, actionId));
          return (result: 'done', exitCode: null);
        },
      );

      final answer = await control.handle('lock', {'device': 'cccc-3333'});

      expect(ran, [('cccc-3333', 'lock')]);
      expect(answer, {'ok': true, 'device': 'Family PC', 'result': 'done'});
    });

    test('a computer that can not lock says so', () async {
      final control = CliControl(
        devices: () => devices,
        runAction: (_, _) async => (result: 'unknown_action', exitCode: null),
      );

      final answer = await control.handle('lock', {'device': 'Family PC'});

      expect(answer, {
        'ok': false,
        'error': 'not_supported',
        'device': 'Family PC',
      });
    });

    test('an offline computer is not asked', () async {
      final control = CliControl(
        devices: () => devices,
        runAction: (_, _) async => fail('should not run'),
      );

      final answer = await control.handle('lock', {'device': 'Pixel Tablet'});

      expect(answer['error'], 'not_connected');
    });

    test('without actions, lock is not supported', () async {
      final control = CliControl(devices: () => devices);

      final answer = await control.handle('lock', {'device': 'Family PC'});

      expect(answer, {'ok': false, 'error': 'not_supported'});
    });
  });

  group('media', () {
    test('plays or pauses what the named device plays', () async {
      final sent = <(String, String)>[];
      final control = CliControl(
        devices: () => devices,
        media: (deviceId, action) async {
          sent.add((deviceId, action));
          return 'done';
        },
      );

      final answer = await control.handle('media', {
        'device': 'family',
        'action': 'toggle',
      });

      expect(sent, [('cccc-3333', 'toggle')]);
      expect(answer, {'ok': true, 'device': 'Family PC', 'result': 'done'});
    });

    test('skips both ways, and toggles when it names nothing', () async {
      final sent = <String>[];
      final control = CliControl(
        devices: () => devices,
        media: (_, action) async {
          sent.add(action);
          return 'done';
        },
      );

      await control.handle('media', {'device': 'Family PC', 'action': 'Next'});
      await control.handle('media', {
        'device': 'Family PC',
        'action': 'previous',
      });
      await control.handle('media', {'device': 'Family PC'});

      expect(sent, ['next', 'previous', 'toggle']);
    });

    test('nothing playing there says so', () async {
      final control = CliControl(
        devices: () => devices,
        media: (_, _) async => 'nothing_playing',
      );

      final answer = await control.handle('media', {'device': 'Family PC'});

      expect(answer, {
        'ok': false,
        'error': 'nothing_playing',
        'device': 'Family PC',
      });
    });

    test('a player that can not do it says so', () async {
      final control = CliControl(
        devices: () => devices,
        media: (_, _) async => 'not_supported',
      );

      final answer = await control.handle('media', {
        'device': 'Family PC',
        'action': 'next',
      });

      expect(answer['error'], 'not_supported');
    });

    test('a device that did not answer is not ok', () async {
      final control = CliControl(
        devices: () => devices,
        media: (_, _) async => 'unreachable',
      );

      final answer = await control.handle('media', {'device': 'Family PC'});

      expect(answer, {
        'ok': false,
        'device': 'Family PC',
        'result': 'unreachable',
      });
    });

    test('an unknown action is never sent', () async {
      final control = CliControl(
        devices: () => devices,
        media: (_, _) async => fail('should not send'),
      );

      final answer = await control.handle('media', {
        'device': 'Family PC',
        'action': 'seek',
      });

      expect(answer['error'], 'unknown_action');
      expect(answer['actions'], ['toggle', 'next', 'previous']);
    });

    test('an offline device is not asked', () async {
      final control = CliControl(
        devices: () => devices,
        media: (_, _) async => fail('should not send'),
      );

      final answer = await control.handle('media', {'device': 'Pixel Tablet'});

      expect(answer['error'], 'not_connected');
    });

    test('without media, it is not supported', () async {
      final control = CliControl(devices: () => devices);

      final answer = await control.handle('media', {'device': 'Family PC'});

      expect(answer, {'ok': false, 'error': 'not_supported'});
    });
  });

  group('player command', () {
    RemotePlayer player(
      String playerId, {
      required bool playing,
      int lastActiveAtMs = 0,
    }) => RemotePlayer(
      deviceId: 'cccc-3333',
      deviceName: 'Family PC',
      player: MediaPlayer(
        playerId: playerId,
        status: switch (playing) {
          true => MediaPlaybackStatus.MEDIA_PLAYBACK_STATUS_PLAYING,
          false => MediaPlaybackStatus.MEDIA_PLAYBACK_STATUS_PAUSED,
        },
      ),
      positionAtMs: 0,
      lastActiveAtMs: lastActiveAtMs,
    );

    test('goes to the player that plays, with the action asked', () async {
      final sent = <(String, MediaAction)>[];

      Future<String> run(String action) => CliControl.playerCommand(
        players: () async => [
          player('music', playing: false, lastActiveAtMs: 20),
          player('spotify', playing: true, lastActiveAtMs: 10),
        ],
        command: (key, action) async {
          sent.add((key.playerId, action));
          return CommandOutcome.ok;
        },
        action: action,
      );

      expect(await run('toggle'), 'done');
      expect(await run('next'), 'done');
      expect(await run('previous'), 'done');
      expect(sent, [
        ('spotify', MediaAction.MEDIA_ACTION_TOGGLE),
        ('spotify', MediaAction.MEDIA_ACTION_NEXT),
        ('spotify', MediaAction.MEDIA_ACTION_PREVIOUS),
      ]);
    });

    test('nothing to send it to is nothing playing', () async {
      final answer = await CliControl.playerCommand(
        players: () async => const [],
        command: (_, _) async => fail('should not send'),
        action: 'toggle',
      );

      expect(answer, 'nothing_playing');
    });

    test('each outcome has its name', () async {
      final names = {
        for (final outcome in CommandOutcome.values)
          outcome: await CliControl.playerCommand(
            players: () async => [player('spotify', playing: true)],
            command: (_, _) async => outcome,
            action: 'toggle',
          ),
      };

      expect(names, {
        CommandOutcome.ok: 'done',
        CommandOutcome.unreachable: 'unreachable',
        CommandOutcome.unknownPlayer: 'nothing_playing',
        CommandOutcome.unsupported: 'not_supported',
        CommandOutcome.notShared: 'not_shared',
        CommandOutcome.failed: 'failed',
      });
    });
  });

  group('waiting for a computer\'s actions', () {
    final now = DateTime(2026, 11, 27, 9);

    test('a computer connected a while ago is not waited for', () async {
      final watch = Stopwatch()..start();

      await CliControl.waitForList(
        hasList: () => false,
        changes: const Stream.empty(),
        connectedAt: now.subtract(const Duration(minutes: 1)),
        now: now,
      );

      expect(watch.elapsed, lessThan(CliControl.listWait));
    });

    test('nor one that is not connected, nor a list already here', () async {
      final changes = StreamController<void>.broadcast();
      addTearDown(changes.close);

      await CliControl.waitForList(
        hasList: () => false,
        changes: changes.stream,
        connectedAt: null,
        now: now,
      );
      await CliControl.waitForList(
        hasList: () => true,
        changes: changes.stream,
        connectedAt: now,
        now: now,
      );
    });

    test('one that just connected is waited for until its list came', () async {
      final changes = StreamController<void>.broadcast();
      addTearDown(changes.close);
      var hasList = false;
      var done = false;

      unawaited(
        CliControl.waitForList(
          hasList: () => hasList,
          changes: changes.stream,
          connectedAt: now,
          now: now.add(const Duration(milliseconds: 500)),
        ).whenComplete(() => done = true),
      );
      changes.add(null);
      await pumpEventQueue();
      expect(done, isFalse);

      hasList = true;
      changes.add(null);
      await pumpEventQueue();
      expect(done, isTrue);
    });

    test('only for what is left of the wait', () async {
      final watch = Stopwatch()..start();

      await CliControl.waitForList(
        hasList: () => false,
        changes: const Stream.empty(),
        connectedAt: now,
        now: now.add(CliControl.listWait - const Duration(milliseconds: 50)),
      );

      expect(watch.elapsed, lessThan(const Duration(seconds: 1)));
    });
  });

  group('resolve device', () {
    final control = CliControl(devices: () => devices);

    test('finds a device as the commands do', () {
      expect(control.resolveDevice('family'), (
        device: (id: 'cccc-3333', name: 'Family PC', isConnected: true),
        error: null,
      ));
      expect(control.resolveDevice('BBBB2222').device?.name, 'Pixel Tablet');
      expect(control.resolveDevice('Pixel Tablet').device?.isConnected, false);
    });

    test('says why it found none', () {
      expect(control.resolveDevice('pix'), (
        device: null,
        error: 'ambiguous_device',
      ));
      expect(control.resolveDevice('Laptop'), (
        device: null,
        error: 'unknown_device',
      ));
      expect(control.resolveDevice('  '), (
        device: null,
        error: 'unknown_device',
      ));
    });
  });
}
