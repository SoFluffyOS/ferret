@Tags(['emulator'])
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// Runs against a real Android emulator, with the real adb and the bundled
/// scrcpy server. One test downloads Google's platform-tools:
///
///     flutter test --run-skipped --tags emulator
///
/// With several emulators running, name one:
/// `FERRET_TEST_SERIAL=emulator-5556 flutter test …`.
void main() {
  final executable = AdbLocator().find() ?? '';
  final program = AdbClient(executable);

  _mirrorsTheEmulator('through adb\'s server', AdbHostClient());
  _mirrorsTheEmulator('through the adb program', program);

  test('downloads Google\'s adb, checks it and runs it', () async {
    final directory = await Directory.systemTemp.createTemp('adb_installer');
    addTearDown(() => directory.delete(recursive: true));
    final installer = AdbInstaller(directory: () async => directory);

    final executable = await installer.install();
    final version = await Process.run(executable, ['version']);

    expect(executable, startsWith(await installer.installDirectory()));
    expect('${version.stdout}', contains(PlatformToolsRelease.version));
    expect(await installer.install(), executable);
  });
}

/// The whole journey, once for each way of reaching adb.
void _mirrorsTheEmulator(String way, AdbBridge adb) {
  group(way, () {
    late ScrcpyRoute route;
    late MirrorTarget emulator;

    setUpAll(() async {
      final support = Directory(
        p.join(Directory.systemTemp.path, 'ferret_mirror_scrcpy_test'),
      );
      route = ScrcpyRoute(
        findAdb: () async => adb,
        serverBundle: ScrcpyServerBundle(
          directory: () async => support,
          load: () async => ByteData.sublistView(
            await File('assets/${ScrcpyRelease.serverFileName}').readAsBytes(),
          ),
        ),
      );

      final targets = await route.targets.first;
      // FERRET_TEST_SERIAL picks one when several emulators run.
      final serial = Platform.environment['FERRET_TEST_SERIAL'];
      emulator = targets.firstWhere(
        (target) => switch (serial) {
          final wanted? => target.id == wanted,
          null => target.id.startsWith('emulator-'),
        },
        orElse: () => fail('No running emulator'),
      );
    });

    tearDownAll(() => route.dispose());

    test('is ready, and lists the emulator as a cabled target', () async {
      expect(await route.status(), isA<RouteReady>());
      expect(emulator.routeId, 'adb');
      expect(emulator.wireless, isFalse);
      expect(emulator.name, isNotEmpty);
    });

    test(
      'shows the screen, follows a rotation, controls, and cleans up',
      () async {
        await adb.shell(emulator.id, ['input', 'keyevent', 'KEYCODE_WAKEUP']);
        await _lockRotation(adb, emulator.id);
        await adb.shell(emulator.id, [
          'am',
          'start',
          '-a',
          'android.settings.SETTINGS',
        ]);

        final feed = await route.open(
          emulator,
          const FeedOptions(
            codecs: [.h264],
            maxSize: 1280,
            maxFps: 30,
            bitrate: 2000000,
            control: true,
          ),
        );
        final events = _Recorder(feed.events);
        final control = feed.control;
        if (control == null) {
          fail('Control was asked for');
        }

        final firstConfig = await events.next<FeedConfigured>();
        final config = firstConfig.config;
        expect(config.codec, MirrorCodec.h264);
        expect(config.width, greaterThan(0));
        expect(config.height, greaterThan(0));
        expect(
          config.width > config.height ? config.width : config.height,
          1280,
        );
        expect(H264Sps.parse(config.sps ?? fail('No SPS')).width, config.width);
        expect(
          (config.pps ?? fail('No PPS'))[0] & 0x1f,
          AnnexB.pictureParameterSet,
        );

        final firstFrame = await events.next<FeedFrame>();
        expect(firstFrame.frame.keyframe, isTrue);
        expect(_unitTypes(firstFrame.frame), containsAll([7, 8, 5]));

        // Something has to move for the encoder to make pictures.
        control.press(.notifications);
        final moving = await events.nextWhere<FeedFrame>(
          (event) => !event.frame.keyframe,
        );
        expect(moving.frame.ptsUs, greaterThan(firstFrame.frame.ptsUs));
        expect(_unitTypes(moving.frame), contains(1));
        await adb.shell(emulator.id, ['cmd', 'statusbar', 'collapse']);

        events.skipToNow();
        await feed.requestKeyframe();
        final asked = await events.nextWhere<FeedFrame>(
          (event) => event.frame.keyframe,
        );
        expect(_unitTypes(asked.frame), contains(5));

        control.press(.rotate);
        final rotated = await events.next<FeedConfigured>();
        expect(rotated.config.width, config.height);
        expect(rotated.config.height, config.width);
        final afterRotation = await events.next<FeedFrame>();
        expect(afterRotation.frame.keyframe, isTrue);

        control.press(.rotate);
        final back = await events.next<FeedConfigured>();
        expect(back.config.width, config.width);

        final marker = 'ferret${DateTime.now().millisecondsSinceEpoch}';
        control.text(marker);
        control.pointer(const MirrorPointer(phase: .down, x: 0.5, y: 0.5));
        control.pointer(const MirrorPointer(phase: .up, x: 0.5, y: 0.5));
        await Future<void>.delayed(const Duration(milliseconds: 300));
        final recentInput = await adb.shell(emulator.id, ['dumpsys', 'input']);
        control.press(.home);

        await Future<void>.delayed(const Duration(milliseconds: 500));
        final frameCount = events.count<FeedFrame>();
        await feed.stop();
        final ended = await events.next<FeedEnded>();
        expect(ended.reason, FeedEnd.stoppedHere);
        expect(frameCount, greaterThanOrEqualTo(3));

        final forwards = await Process.run(AdbLocator().find() ?? 'adb', [
          'forward',
          '--list',
        ]);
        expect('${forwards.stdout}', isNot(contains('scrcpy_')));
        final leftovers = await adb.shell(emulator.id, [
          'ls',
          '/data/local/tmp',
        ]);
        expect(leftovers, isNot(contains('ferret-scrcpy-server')));
        final processes = await adb.shell(emulator.id, [
          'ps',
          '-A',
          '-o',
          'ARGS',
        ]);
        expect(processes, isNot(contains('com.genymobile.scrcpy.Server')));

        final size = RegExp(r'(\d+)x(\d+)')
            .firstMatch(await adb.shell(emulator.id, ['wm', 'size']));
        final centerX = int.parse(size?.group(1) ?? '0') / 2;
        final centerY = int.parse(size?.group(2) ?? '0') / 2;
        expect(recentInput, contains('pointers=[0: ($centerX, $centerY)]'));
        expect(recentInput, contains('source=TOUCHSCREEN'));
        expect(recentInput, contains('source=KEYBOARD'));

        // ignore: avoid_print
        print(
          'Emulator feed: ${config.width}x${config.height}, '
          '$frameCount frames, rotated to '
          '${rotated.config.width}x${rotated.config.height}',
        );
      },
    );

    // The emulator's screen has no real panel to light, so this reads what
    // scrcpy's server says it did rather than the screen itself.
    test('turns the screen off and on, and back on when it stops', () async {
      await adb.shell(emulator.id, ['logcat', '-c']);
      final feed = await route.open(
        emulator,
        const FeedOptions(codecs: [.h264], maxSize: 640, control: true),
      );
      final events = _Recorder(feed.events);
      await events.next<FeedFrame>();
      final power = switch (feed.control) {
        final DisplayPowerControl power => power,
        _ => fail('A cable turns the screen off'),
      };

      power.setDisplayPower(on: false);
      expect(await _serverSaid(adb, emulator.id, 'display turned off'), isTrue);
      power.setDisplayPower(on: true);
      expect(await _serverSaid(adb, emulator.id, 'display turned on'), isTrue);
      power.setDisplayPower(on: false);
      await feed.stop();

      expect((await events.next<FeedEnded>()).reason, FeedEnd.stoppedHere);
      expect(
        await _serverSaid(adb, emulator.id, 'Restoring display power'),
        isTrue,
      );
    });

    // Plays nothing itself: start any sound on the emulator first to hear
    // more than silence. The emulator's own speaker goes quiet meanwhile.
    test('brings the sound along, as Opus and as plain samples', () async {
      for (final codec in MirrorAudioCodec.values) {
        final feed = await route.open(
          emulator,
          FeedOptions(
            codecs: const [.h264],
            maxSize: 640,
            audioCodecs: [codec],
          ),
        );
        final events = _Recorder(feed.events);

        final config = (await events.next<FeedAudioConfigured>()).config;
        expect(config, MirrorAudioConfig(codec: codec));

        final first = await events.next<FeedAudio>();
        final later = await events.nextWhere<FeedAudio>(
          (event) => event.packet.ptsUs > first.packet.ptsUs + 500000,
        );
        expect(later.packet.data, isNotEmpty);
        expect(events.count<FeedAudioUnavailable>(), 0);

        final packetCount = events.count<FeedAudio>();
        await feed.stop();
        expect((await events.next<FeedEnded>()).reason, FeedEnd.stoppedHere);

        // ignore: avoid_print
        print('Emulator sound (${codec.name}): $packetCount packets');
      }
    });

    test('brings the sound alone, beside an app\'s own display', () async {
      await adb.shell(emulator.id, ['input', 'keyevent', 'KEYCODE_WAKEUP']);
      final app = await route.openApp(
        emulator,
        const AppDisplayOptions(
          app: OpenApp('com.android.settings'),
          width: 1200,
          height: 800,
          dpi: 240,
          codecs: [.h264],
        ),
      );
      final pictures = _Recorder(app.events);
      final sound = await route.openSound(emulator, const [.opus]);
      final events = _Recorder(sound.events);

      final config = (await events.next<FeedAudioConfigured>()).config;
      expect(config, const MirrorAudioConfig(codec: .opus));
      final first = await events.next<FeedAudio>();
      await events.nextWhere<FeedAudio>(
        (event) => event.packet.ptsUs > first.packet.ptsUs + 500000,
      );
      expect(sound.control, isNull);
      expect(events.count<FeedAudioUnavailable>(), 0);
      expect(
        (await pictures.next<FeedConfigured>()).config.width,
        1200,
        reason: 'the app\'s display goes on beside it',
      );

      await sound.stop();
      expect((await events.next<FeedEnded>()).reason, FeedEnd.stoppedHere);
      expect(pictures.count<FeedEnded>(), 0, reason: 'the app stays');
      await app.stop();
      expect(route.openFeeds, 0);
    });

    test('opens an app on a display of its own, and gives it back', () async {
      await adb.shell(emulator.id, ['input', 'keyevent', 'KEYCODE_WAKEUP']);
      await adb.shell(emulator.id, [
        'am',
        'start',
        '-W',
        '-a',
        'android.settings.SETTINGS',
      ]);
      expect(
        await route.appDisplaySupport(emulator),
        isA<AppDisplaySupported>(),
      );
      final apps = await route.apps(emulator);
      expect(
        apps.map((app) => app.packageName),
        contains('com.android.settings'),
      );

      final feed = await route.openApp(
        emulator,
        const AppDisplayOptions(
          app: OpenApp('com.android.settings'),
          width: 1600,
          height: 1000,
          dpi: 320,
          codecs: [.h264],
        ),
      );
      final events = _Recorder(feed.events);

      final config = await events.next<FeedConfigured>();
      expect(config.config.width, 1600);
      expect(config.config.height, 1000);
      // The app may come over before the first picture or after it.
      await _eventually(
        () => events.any<FeedAppChanged>((event) => event.place == .shown),
      );

      final displayId = (feed as ScrcpyFeed).displayId;
      final settings = (await route.tasks(emulator)).firstWhere(
        (task) => task.packageName == 'com.android.settings',
      );
      expect(displayId, isNotNull);
      expect(settings.displayId, displayId);

      (feed.control as DisplayResizing).resizeDisplay(1200, 800);
      await events.nextWhere<FeedConfigured>(
        (event) => event.config.width == 1200 && event.config.height == 800,
      );

      await feed.stop();
      await Future<void>.delayed(ScrcpyRoute.tasksFreshFor * 2);
      final back = (await route.tasks(emulator)).firstWhere(
        (task) => task.packageName == 'com.android.settings',
      );
      expect(back.onPhone, isTrue);
    });
  });
}

/// Upright and not following the sensor, so "rotate" has one meaning.
Future<void> _lockRotation(AdbBridge adb, String serial) async {
  const settings = ['settings', 'put', 'system'];
  await adb.shell(serial, [...settings, 'accelerometer_rotation', '0']);
  await adb.shell(serial, [...settings, 'user_rotation', '0']);
}

/// Whether scrcpy's server logged [line] since the log was cleared,
/// waiting up to three seconds for it.
Future<bool> _serverSaid(AdbBridge adb, String serial, String line) async {
  final deadline = DateTime.now().add(const Duration(seconds: 3));
  while (true) {
    final log = await adb.shell(serial, ['logcat', '-d', '-s', 'scrcpy']);
    if (log.contains(line)) {
      return true;
    }

    if (DateTime.now().isAfter(deadline)) {
      return false;
    }

    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
}

/// Waits up to 20 seconds for [isTrue].
Future<void> _eventually(bool Function() isTrue) async {
  final deadline = DateTime.now().add(const Duration(seconds: 20));
  while (!isTrue()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Waited too long');
    }

    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
}

List<int> _unitTypes(MirrorFrame frame) =>
    AnnexB.units(frame.data).map(AnnexB.typeOf).toList();

/// Keeps every event of a feed, and hands them out in order by kind.
class _Recorder {
  _Recorder(Stream<FeedEvent> events) {
    events.listen((event) {
      _seen.add(event);
      _arrived.add(null);
    });
  }

  static const Duration _patience = Duration(seconds: 20);

  final List<FeedEvent> _seen = [];
  final StreamController<void> _arrived = .broadcast();
  int _cursor = 0;

  int count<T extends FeedEvent>() => _seen.whereType<T>().length;

  /// Whether a [T] that passes [test] arrived, wherever the cursor is.
  bool any<T extends FeedEvent>(bool Function(T event) test) =>
      _seen.whereType<T>().any(test);

  void skipToNow() => _cursor = _seen.length;

  Future<T> next<T extends FeedEvent>() => nextWhere<T>((_) => true);

  Future<T> nextWhere<T extends FeedEvent>(bool Function(T event) test) async {
    final deadline = DateTime.now().add(_patience);
    while (true) {
      while (_cursor < _seen.length) {
        final event = _seen[_cursor++];
        if (event is T && test(event)) {
          return event;
        }

        if (event is FeedEnded) {
          fail('Feed ended early: ${event.reason} ${event.detail}');
        }
      }

      final left = deadline.difference(DateTime.now());
      if (left.isNegative) {
        fail('No $T within $_patience');
      }

      await _arrived.stream.first.timeout(left, onTimeout: () {});
    }
  }
}
