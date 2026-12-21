import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/bytes.dart';

const _phone = MirrorTarget(routeId: 'adb', id: 'serial', name: 'Pixel');

/// What a server that sends its sound only writes first: the dummy byte a
/// forward tunnel needs and the device's name, both on its one socket.
List<int> _greeting() => [0, ...List.filled(ScrcpyDemuxer.deviceNameLength, 0)];

void main() {
  late Directory tools;
  late ScrcpyServerBundle bundle;

  setUp(() async {
    tools = await Directory.systemTemp.createTemp('scrcpy_sound');
    final asset = File('assets/${ScrcpyRelease.serverFileName}');
    bundle = ScrcpyServerBundle(
      directory: () async => tools,
      load: () async => ByteData.sublistView(await asset.readAsBytes()),
    );
  });

  tearDown(() => tools.delete(recursive: true));

  test('the server sends the sound only, of what plays, never the mic, in '
      'a shell that pauses the phone however it ends', () {
    const options = ScrcpyServerOptions.forSound(.opus, scid: 0x1234);
    final command = options.shellCommand;
    expect(command.take(2), ['sh', '-c']);
    final script = command.skip(2).join(' ');

    for (final option in [
      'video=false',
      'audio=true',
      'audio_codec=opus',
      'audio_source=output',
      'control=false',
    ]) {
      expect(script, contains(option));
    }
    expect(script, isNot(contains('video_codec')));
    expect(script, contains('HUP'), reason: 'it outlives adb');
    expect(
      script,
      contains(
        '[ -e ${options.handBackPath} ] || '
        'cmd media_session dispatch pause',
      ),
    );
  });

  ScrcpySoundFeed feedFor(_SoundAdb adb, {List<MirrorAudioCodec>? codecs}) {
    final feed = ScrcpySoundFeed(
      target: _phone,
      adb: adb,
      serverBundle: bundle,
      codecs: codecs ?? const [.opus, .pcm],
    );
    addTearDown(feed.stop);
    return feed;
  }

  test('plays what the phone plays, and the phone gets its sound back when '
      'it stops', () async {
    final adb = _SoundAdb(joined([_greeting(), emulatorAudioStart]));
    final feed = feedFor(adb);
    final events = <FeedEvent>[];
    feed.events.listen(events.add);

    await _until(() => events.whereType<FeedAudio>().length == 2);
    expect(
      (events.first as FeedAudioConfigured).config,
      const MirrorAudioConfig(codec: .opus),
    );
    expect(adb.opened, 1, reason: 'one socket: no pictures, no control');
    expect(adb.started.join(' '), contains('audio_codec=opus'));

    await feed.stop();
    expect(events.last, isA<FeedEnded>());
    expect((events.last as FeedEnded).reason, FeedEnd.stoppedHere);
    expect(adb.socketClosed, isTrue);
    expect(
      adb.commands.where((command) => command.startsWith('rm -f')),
      hasLength(1),
      reason: 'the server\'s file goes',
    );
  });

  test('handed back, the shell on the phone is told not to pause', () async {
    final adb = _SoundAdb(joined([_greeting(), emulatorAudioStart]));
    final feed = feedFor(adb);
    final events = <FeedEvent>[];
    feed.events.listen(events.add);
    await _until(() => events.whereType<FeedAudio>().isNotEmpty);

    await feed.handBack();

    expect(
      adb.commands.where((command) => command.startsWith('touch ')),
      hasLength(1),
    );
    expect(events.last, isA<FeedEnded>());
  });

  test(
    'a phone that cannot capture its sound says so, and the feed ends',
    () async {
      final adb = _SoundAdb(
        joined([
          _greeting(),
          const [0, 0, 0, 0],
        ]),
      );
      final feed = feedFor(adb);
      final events = <FeedEvent>[];
      feed.events.listen(events.add);

      await _until(() => events.any((event) => event is FeedEnded));
      expect(
        (events.first as FeedAudioUnavailable).reason,
        AudioUnavailable.unsupported,
      );
    },
  );

  test('no codec this computer plays: nothing starts on the phone', () async {
    final adb = _SoundAdb(const []);
    final feed = feedFor(adb, codecs: const []);
    final events = <FeedEvent>[];
    feed.events.listen(events.add);

    await _until(() => events.any((event) => event is FeedEnded));
    expect(events.first, isA<FeedAudioUnavailable>());
    expect(adb.started, isEmpty);
  });
}

Future<void> _until(bool Function() isTrue) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!isTrue()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Waited too long');
    }

    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

/// adb with a scrcpy server that sends [sound] on its one socket.
class _SoundAdb implements AdbBridge {
  _SoundAdb(this.sound);

  final List<int> sound;
  final List<String> commands = [];
  final Completer<void> _done = .new();
  List<String> started = [];
  int opened = 0;
  bool socketClosed = false;

  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    bool Function()? isCancelled,
    CopyProgress? onProgress,
  }) async {}

  @override
  Future<AdbShell> startShell(String serial, List<String> command) async {
    started = command;
    return AdbShell(
      lines: const Stream.empty(),
      done: _done.future,
      kill: () {
        if (!_done.isCompleted) {
          _done.complete();
        }
      },
    );
  }

  @override
  Future<AdbConnection?> open(String serial, String socketName) async {
    opened++;
    final input = StreamController<Uint8List>()..add(Uint8List.fromList(sound));
    return _Connection(input.stream, () {
      socketClosed = true;
      unawaited(input.close());
      if (!_done.isCompleted) {
        _done.complete();
      }
    });
  }

  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) async {
    commands.add(command.join(' '));
    return '';
  }

  @override
  Future<void> release(String serial, String socketName) async {}

  @override
  Future<List<AdbDevice>> devices() async => const [];

  @override
  Future<AdbResult> pair(String address, String code) async =>
      const AdbResult(succeeded: false, message: '');

  @override
  Future<AdbResult> connect(String address) async =>
      const AdbResult(succeeded: false, message: '');

  @override
  Future<void> disconnect(String address) async {}
}

class _Connection implements AdbConnection {
  _Connection(this.input, this._onClose);

  @override
  final Stream<Uint8List> input;
  final void Function() _onClose;

  @override
  void add(List<int> bytes) {}

  @override
  void close() => _onClose();
}
