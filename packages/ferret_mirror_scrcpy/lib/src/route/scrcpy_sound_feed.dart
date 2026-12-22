import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb.dart';
import 'package:ferret_mirror_scrcpy/src/protocol/protocol.dart';
import 'package:ferret_mirror_scrcpy/src/route/scrcpy_sockets.dart';
import 'package:ferret_mirror_scrcpy/src/server/server.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// An Android device's sound alone, captured on the device by scrcpy's
/// server and read here through adb: what plays there comes out here, and
/// the device goes quiet until the feed stops. Android 11 and later; an
/// older one says so with a [FeedAudioUnavailable].
///
/// However the server ends, even with the cable pulled or this computer
/// gone, the phone pauses what played: see
/// [ScrcpyServerOptions.shellCommand]. [handBack] lets it go on.
///
/// No pictures and no control: one server and one socket, beside the
/// displays of the phone's apps.
class ScrcpySoundFeed implements SoundFeed {
  ScrcpySoundFeed({
    required this.target,
    required AdbBridge adb,
    required ScrcpyServerBundle serverBundle,
    required List<MirrorAudioCodec> codecs,
    Random? random,
    void Function()? onEnded,
  }) : _adb = adb,
       _serverBundle = serverBundle,
       _codec = codecs.firstOrNull,
       _scid = (random ?? Random.secure()).nextInt(1 << 31),
       _onEnded = onEnded {
    unawaited(_start());
  }

  static const Duration _serverExitGrace = Duration(seconds: 1);

  @override
  final MirrorTarget target;

  final AdbBridge _adb;
  final ScrcpyServerBundle _serverBundle;
  final MirrorAudioCodec? _codec;
  final int _scid;
  final void Function()? _onEnded;

  /// The server's first socket starts with its dummy byte and the
  /// device's name, then the codec.
  final ScrcpyDemuxer _demuxer = .new();
  final AudioFeedAssembler _assembler = .new();
  final StreamController<FeedEvent> _events = .new();

  ScrcpyServerOptions? _options;
  AdbShell? _server;
  AdbConnection? _socket;
  StreamSubscription<Uint8List>? _subscription;
  String _lastServerLine = '';
  bool _ended = false;
  Future<void>? _ending;

  @override
  Stream<FeedEvent> get events => _events.stream;

  @override
  MirrorControl? get control => null;

  @override
  Future<void> requestKeyframe() async {}

  @override
  Future<void> setBitrate(int bitrate) async {}

  @override
  Future<void> stop() => _end(.stoppedHere);

  /// Leaves the shell on the phone its sign not to pause, then stops: the
  /// sound goes on from the phone. If the phone can't be told, it pauses,
  /// which is the safer way to be wrong.
  @override
  Future<void> handBack() async {
    if (_options case final options? when !_ended) {
      try {
        await _adb.shell(target.id, ['touch', options.handBackPath]);
      } on AdbException catch (error) {
        printDebug('The phone keeps its sound paused: ${error.message}');
      }
    }
    await stop();
  }

  Future<void> _start() async {
    final codec = _codec;
    if (codec == null) {
      _events.add(const FeedAudioUnavailable(.unsupported));
      return _end(.noCodec);
    }

    final options = ScrcpyServerOptions.forSound(codec, scid: _scid);
    _options = options;
    try {
      final serverFile = await _serverBundle.ensure();
      await _launch(serverFile, options);
    } on ScrcpyServerException catch (error) {
      await _end(.failed, detail: error.message);
    } on AdbException catch (error) {
      await _end(.notConnected, detail: error.message);
    } on IOException catch (error) {
      await _end(.failed, detail: '$error');
    }
  }

  Future<void> _launch(File serverFile, ScrcpyServerOptions options) async {
    final serial = target.id;
    await _adb.push(serial, serverFile, options.devicePath);
    if (_ended) {
      return _cleanUp();
    }

    final server = await _adb.startShell(serial, options.shellCommand);
    _server = server;
    _watch(server);

    final socket = await ScrcpySockets.connectSound(
      () => _adb.open(serial, options.socketName),
      shouldGiveUp: () => _ended,
    );
    if (_ended) {
      socket?.connection.close();
      return _cleanUp();
    }

    if (socket == null) {
      return _end(.failed, detail: 'No answer from scrcpy: $_lastServerLine');
    }

    _socket = socket.connection;
    _subscription = socket.input.listen(
      _onSound,
      onDone: () => unawaited(_end(.lostConnection)),
    );
  }

  void _watch(AdbShell server) {
    server.lines.listen((line) {
      if (line.trim().isNotEmpty) {
        _lastServerLine = line.trim();
      }
    }, onError: (Object _) {});
    unawaited(
      server.done.then((_) {
        final reason = switch (_socket) {
          null => FeedEnd.failed,
          _ => FeedEnd.lostConnection,
        };
        return _end(reason, detail: 'scrcpy ended: $_lastServerLine');
      }),
    );
  }

  void _onSound(Uint8List chunk) {
    if (_ended) {
      return;
    }

    try {
      for (final packet in _demuxer.add(chunk)) {
        for (final event in _assembler.add(packet)) {
          _events.add(event);
          // A device that can't capture its sound has nothing else to say.
          if (event is FeedAudioUnavailable) {
            unawaited(_end(.stoppedHere));
            return;
          }
        }
      }
    } on FormatException catch (error) {
      unawaited(_end(.failed, detail: error.message));
    }
  }

  Future<void> _end(FeedEnd reason, {String? detail}) =>
      _ending ??= _endOnce(reason, detail);

  Future<void> _endOnce(FeedEnd reason, String? detail) async {
    _ended = true;
    _events.add(FeedEnded(reason, detail: detail));
    await _cleanUp();
    unawaited(_events.close());
    _onEnded?.call();
  }

  /// Closing the socket tells the server to end, and the device plays its
  /// sound itself again. It gets a moment, then it is cut off.
  Future<void> _cleanUp() async {
    await _subscription?.cancel();
    _subscription = null;
    _socket?.close();
    _socket = null;

    if (_server case final server?) {
      _server = null;
      await server.done.timeout(_serverExitGrace, onTimeout: server.kill);
    }

    final options = _options;
    if (options == null) {
      return;
    }

    await _quietly(() => _adb.release(target.id, options.socketName));
    await _quietly(
      () => _adb.shell(target.id, ['rm', '-f', options.devicePath]),
    );
  }

  static Future<void> _quietly(Future<Object?> Function() command) async {
    try {
      await command();
    } on AdbException catch (error) {
      printDebug('adb clean-up skipped: ${error.message}');
    }
  }
}
