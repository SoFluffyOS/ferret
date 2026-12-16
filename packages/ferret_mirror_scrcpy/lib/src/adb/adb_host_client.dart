import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/src/adb/adb_bridge.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_connection.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_device.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_exception.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_host_socket.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_result.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_shell.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Talks to adb's background server over its socket on this computer (the
/// "host protocol", port 5037), without running the `adb` program.
///
/// It needs that server to be running already: Android Studio, a terminal
/// or the `adb` program started it. In return it works where a program
/// can't be run or can't reach USB, such as inside the macOS App Sandbox.
class AdbHostClient implements AdbBridge {
  AdbHostClient({this.port = defaultPort});

  static const int defaultPort = 5037;

  /// `S_IFREG | 0644`: a plain file its owner can write.
  static const int _fileMode = 33188;
  static const int _syncChunkSize = 64 * 1024;

  /// How long a server that is there takes to answer at most.
  static const Duration _probeTimeout = Duration(seconds: 2);
  static const Duration _commandTimeout = Duration(seconds: 20);

  /// How long one piece of a copy, or the device's answer to it, may take.
  static const Duration _syncTimeout = Duration(seconds: 30);

  final int port;

  /// Whether an adb server answers on [port].
  Future<bool> isRunning() async {
    AdbHostSocket? socket;
    try {
      final connected = await AdbHostSocket.connect(port);
      socket = connected;
      await _within(
        connected,
        _probeTimeout,
        connected.request('host:version'),
      );
      return true;
    } on SocketException {
      return false;
    } on AdbException {
      return false;
    } finally {
      socket?.close();
    }
  }

  @override
  Future<List<AdbDevice>> devices() =>
      _ask('host:devices-l').then((list) => AdbDevice.parseList(list));

  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    final total = await file.length();
    final socket = await _transport(serial);
    try {
      await _within(socket, _syncTimeout, socket.request('sync:'));
      _sendSync(socket, 'SEND', utf8.encode('$devicePath,$_fileMode'));

      var sent = 0;
      onProgress?.call(0, total);
      await for (final chunk in file.openRead()) {
        for (var start = 0; start < chunk.length; start += _syncChunkSize) {
          if (isCancelled?.call() ?? false) {
            throw const CopyCancelled();
          }

          final end = (start + _syncChunkSize).clamp(0, chunk.length);
          _sendSync(socket, 'DATA', chunk.sublist(start, end));
          await _within(socket, _syncTimeout, socket.flush());
          sent += end - start;
          onProgress?.call(sent, total);
        }
      }
      // A cancel during the last piece, or for an empty file, still stops
      // it: without DONE the device keeps no file.
      if (isCancelled?.call() ?? false) {
        throw const CopyCancelled();
      }

      final modified = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      socket.add([...ascii.encode('DONE'), ..._littleEndian(modified)]);

      await _within(socket, _syncTimeout, _readSyncStatus(socket));
    } finally {
      socket.close();
    }
  }

  /// [timeout] is for all of it: picking the device too, since a server
  /// may take the connection and then never answer.
  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) async {
    final budget = Stopwatch()..start();
    final limit = timeout ?? _commandTimeout;
    final socket = await _transport(serial, timeout: limit);
    try {
      final left = limit - budget.elapsed;
      if (left <= Duration.zero) {
        throw const AdbException('adb took too long to answer');
      }

      final output = _within(socket, left, () async {
        await socket.request('shell:${command.join(' ')}');
        return socket.readToEnd();
      }());
      return utf8.decode(await output, allowMalformed: true).trim();
    } finally {
      socket.close();
    }
  }

  @override
  Future<AdbShell> startShell(String serial, List<String> command) async {
    final socket = await _transport(serial);
    try {
      await socket.request('shell:${command.join(' ')}');
    } on AdbException {
      socket.close();
      rethrow;
    }

    final done = Completer<void>();
    final lines = socket.input
        .cast<List<int>>()
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .transform(
          StreamTransformer<String, String>.fromHandlers(
            handleDone: (sink) {
              done.complete();
              sink.close();
            },
          ),
        );

    return AdbShell(lines: lines, done: done.future, kill: socket.close);
  }

  /// Straight to the device's socket through adb's server: no port is
  /// opened on this computer, and nothing is left to take back.
  @override
  Future<AdbConnection?> open(String serial, String socketName) async {
    final AdbHostSocket socket;
    try {
      socket = await _transport(serial);
    } on AdbException {
      return null;
    }

    try {
      await socket.request('localabstract:$socketName');
      return socket;
    } on AdbException {
      socket.close();
      return null;
    }
  }

  @override
  Future<void> release(String serial, String socketName) async {}

  @override
  Future<AdbResult> pair(String address, String code) async {
    final answer = await _ask('host:pair:$code:$address');
    return AdbResult(
      succeeded: answer.contains('Successfully paired'),
      message: answer,
    );
  }

  @override
  Future<AdbResult> connect(String address) async {
    final answer = await _ask('host:connect:$address');
    final isConnected =
        answer.contains('connected to') && !answer.contains('failed');
    return AdbResult(succeeded: isConnected, message: answer);
  }

  @override
  Future<void> disconnect(String address) async {
    await _ask('host:disconnect:$address');
  }

  /// One request to the server itself, answered with one message.
  Future<String> _ask(String service) async {
    final socket = await _connect();
    try {
      final answer = _within(socket, _commandTimeout, () async {
        await socket.request(service);
        return socket.readMessage();
      }());
      return (await answer).trim();
    } finally {
      socket.close();
    }
  }

  /// [work] on [socket], which is closed when it takes longer than
  /// [timeout], so a server that stopped answering never holds a caller.
  static Future<T> _within<T>(
    AdbHostSocket socket,
    Duration timeout,
    Future<T> work,
  ) => work.timeout(
    timeout,
    onTimeout: () {
      socket.close();
      throw const AdbException('adb took too long to answer');
    },
  );

  Future<AdbHostSocket> _transport(
    String serial, {
    Duration timeout = _commandTimeout,
  }) async {
    final socket = await _connect();
    try {
      await _within(
        socket,
        timeout,
        socket.request('host:transport:$serial'),
      );
      return socket;
    } on AdbException {
      socket.close();
      rethrow;
    }
  }

  Future<AdbHostSocket> _connect() async {
    try {
      return await AdbHostSocket.connect(port);
    } on SocketException catch (error) {
      throw AdbException('No adb server on port $port: ${error.message}');
    }
  }

  static void _sendSync(AdbHostSocket socket, String id, List<int> payload) {
    socket
      ..add([...ascii.encode(id), ..._littleEndian(payload.length)])
      ..add(payload);
  }

  static Future<void> _readSyncStatus(AdbHostSocket socket) async {
    final status = await socket.read(8);
    final id = ascii.decode(status.sublist(0, 4), allowInvalid: true);
    if (id == 'OKAY') {
      return;
    }

    final length = ByteData.sublistView(status).getUint32(4, .little);
    final reason = utf8.decode(await socket.read(length), allowMalformed: true);
    throw AdbException('Push failed: $reason');
  }

  static Uint8List _littleEndian(int value) {
    final bytes = ByteData(4)..setUint32(0, value, .little);
    return bytes.buffer.asUint8List();
  }
}
