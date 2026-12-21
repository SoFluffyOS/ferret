import 'dart:async';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/src/adb/adb.dart';

/// The connections to a running scrcpy server: video first, then audio
/// when it was asked for, then control, the order the server accepts them
/// in.
class ScrcpySockets {
  ScrcpySockets._(
    this._video,
    this._audio,
    this._control,
    this.video,
    this.audio,
    this.replies,
  );

  static const int _attempts = 100;
  static const Duration _retryDelay = Duration(milliseconds: 100);

  final AdbConnection _video;
  final AdbConnection? _audio;
  final AdbConnection _control;

  /// What the server sends on the video socket, from its first byte.
  final Stream<Uint8List> video;

  /// What the server sends on the audio socket, or null without one.
  final Stream<Uint8List>? audio;

  /// What the server says back on the control socket, such as the
  /// device's clipboard. Read from the start and held until the feed
  /// listens, so the server never blocks on a full socket and no message
  /// arrives cut in half.
  final Stream<List<int>> replies;

  /// Connects with [dial], which may fail or give a connection that closes
  /// without a byte while the server isn't listening yet: only the
  /// server's first byte proves it is there. So this tries again, as
  /// scrcpy's client does, until [shouldGiveUp] or about ten seconds
  /// passed. Returns null when it gave up.
  static Future<ScrcpySockets?> connect(
    Future<AdbConnection?> Function() dial, {
    required bool Function() shouldGiveUp,
    bool audio = false,
  }) async {
    for (var attempt = 0; attempt < _attempts; attempt++) {
      if (shouldGiveUp()) {
        return null;
      }

      if (await _connectOnce(dial, audio: audio) case final sockets?) {
        return sockets;
      }

      await Future<void>.delayed(_retryDelay);
    }

    return null;
  }

  void sendControl(Uint8List message) => _control.add(message);

  void close() {
    _video.close();
    _audio?.close();
    _control.close();
  }

  /// Connects the one socket of a server that sends its sound only, as
  /// [connect] does: its first byte proves the server is there, and the
  /// stream starts with it. Null when it gave up.
  static Future<({AdbConnection connection, Stream<Uint8List> input})?>
  connectSound(
    Future<AdbConnection?> Function() dial, {
    required bool Function() shouldGiveUp,
  }) async {
    for (var attempt = 0; attempt < _attempts; attempt++) {
      if (shouldGiveUp()) {
        return null;
      }

      if (await _first(dial) case final first?) {
        return first;
      }

      await Future<void>.delayed(_retryDelay);
    }

    return null;
  }

  /// Dials the server's first socket and waits for its first byte, which
  /// only a listening server sends. Null when none came.
  static Future<({AdbConnection connection, Stream<Uint8List> input})?> _first(
    Future<AdbConnection?> Function() dial,
  ) async {
    final connection = await dial();
    if (connection == null) {
      return null;
    }

    final firstChunk = Completer<bool>();
    final chunks = StreamController<Uint8List>();
    void settle(bool isServerThere) {
      if (!firstChunk.isCompleted) {
        firstChunk.complete(isServerThere);
      }
    }

    final subscription = connection.input.listen(
      (chunk) {
        if (chunk.isNotEmpty) {
          settle(true);
        }
        chunks.add(chunk);
      },
      onError: (Object _) {
        settle(false);
        unawaited(chunks.close());
      },
      onDone: () {
        settle(false);
        unawaited(chunks.close());
      },
    );
    chunks.onCancel = subscription.cancel;

    if (!await firstChunk.future) {
      connection.close();
      return null;
    }

    return (connection: connection, input: chunks.stream);
  }

  static Future<ScrcpySockets?> _connectOnce(
    Future<AdbConnection?> Function() dial, {
    required bool audio,
  }) async {
    final first = await _first(dial);
    if (first == null) {
      return null;
    }

    final video = first.connection;
    AdbConnection? sound;
    if (audio) {
      sound = await dial();
      if (sound == null) {
        video.close();
        return null;
      }
    }

    final control = await dial();
    if (control == null) {
      video.close();
      sound?.close();
      return null;
    }

    final replies = StreamController<List<int>>();
    control.input.listen(
      replies.add,
      onError: (Object _) {},
      onDone: () => unawaited(replies.close()),
    );

    return ScrcpySockets._(
      video,
      sound,
      control,
      first.input,
      sound?.input,
      replies.stream,
    );
  }
}
