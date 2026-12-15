import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ferret_mirror_scrcpy/src/adb/adb_bridge.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_connection.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_device.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_exception.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_host_client.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_result.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb_shell.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Talks to Android devices by running the `adb` program. Its first
/// command starts adb's background server when none is running.
class AdbClient implements AdbBridge {
  AdbClient(
    this.executable, {
    Map<String, String>? environment,
    this.commandTimeout = const Duration(seconds: 20),
  }) : _environment = environment ?? Platform.environment;

  /// How long a short command, such as pushing scrcpy's server, may take.
  final Duration commandTimeout;
  static const Duration _pollInterval = Duration(milliseconds: 200);
  static final RegExp _port = RegExp(r'^\d+$', multiLine: true);

  /// The path of the adb program.
  final String executable;

  final Map<String, int> _forwardedPorts = {};
  final Map<String, String> _environment;

  static const String _serverPortVariable = 'ANDROID_ADB_SERVER_PORT';

  /// Whether the program can be started at all. Inside the macOS App
  /// Sandbox it can't, wherever the file is.
  Future<bool> canRun() async {
    try {
      final result = await Process.run(executable, ['version']);
      return result.exitCode == 0;
    } on ProcessException {
      return false;
    }
  }

  @override
  Future<List<AdbDevice>> devices() async =>
      AdbDevice.parseList(await _run(['devices', '-l']));

  /// Through the server the program started, which says how far the
  /// copy is; the program itself only when that server can't be reached.
  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    final server = AdbHostClient(
      port:
          int.tryParse(_environment[_serverPortVariable] ?? '') ??
          AdbHostClient.defaultPort,
    );
    if (await server.isRunning()) {
      await server.push(
        serial,
        file,
        devicePath,
        onProgress: onProgress,
        isCancelled: isCancelled,
      );
      return;
    }

    // A copy someone follows and can cancel, such as a dropped file, may
    // take as long as it takes; any other keeps the short deadline.
    await _run(
      ['-s', serial, 'push', file.path, devicePath],
      unbounded: isCancelled != null,
      isCancelled: isCancelled,
    );
  }

  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) => _run([
    '-s',
    serial,
    'shell',
    ...command,
  ], timeout: timeout ?? commandTimeout);

  @override
  Future<AdbShell> startShell(String serial, List<String> command) async {
    final Process process;
    try {
      process = await Process.start(executable, [
        '-s',
        serial,
        'shell',
        ...command,
      ]);
    } on ProcessException catch (error) {
      throw AdbException('Could not run adb: ${error.message}');
    }

    final lines = StreamController<String>();
    var openStreams = 2;
    void closeOne() {
      openStreams--;
      if (openStreams == 0) {
        unawaited(lines.close());
      }
    }

    for (final output in [process.stdout, process.stderr]) {
      output
          .transform(const Utf8Decoder(allowMalformed: true))
          .transform(const LineSplitter())
          .listen(lines.add, onError: (Object _) {}, onDone: closeOne);
    }

    return AdbShell(
      lines: lines.stream,
      done: process.exitCode.then<void>((_) {}),
      kill: process.kill,
    );
  }

  /// Through a port adb forwards to the device, opened on the first call.
  /// Such a port takes connections even while nothing listens on the
  /// device, and then closes them.
  @override
  Future<AdbConnection?> open(String serial, String socketName) async {
    final key = '$serial $socketName';
    final port = _forwardedPorts[key] ??= await _forward(serial, socketName);
    try {
      final socket = await Socket.connect(InternetAddress.loopbackIPv4, port);
      return SocketAdbConnection(socket);
    } on SocketException {
      return null;
    }
  }

  @override
  Future<void> release(String serial, String socketName) async {
    final port = _forwardedPorts.remove('$serial $socketName');
    if (port == null) {
      return;
    }

    await _run(['-s', serial, 'forward', '--remove', 'tcp:$port']);
  }

  @override
  Future<AdbResult> pair(String address, String code) async {
    final output = await _runLenient(['pair', address, code]);
    return AdbResult(
      succeeded: output.contains('Successfully paired'),
      message: output,
    );
  }

  @override
  Future<AdbResult> connect(String address) async {
    final output = await _runLenient(['connect', address]);
    final isConnected =
        output.contains('connected to') && !output.contains('failed');
    return AdbResult(succeeded: isConnected, message: output);
  }

  @override
  Future<void> disconnect(String address) async {
    await _runLenient(['disconnect', address]);
  }

  Future<int> _forward(String serial, String socketName) async {
    final output = await _run([
      '-s',
      serial,
      'forward',
      'tcp:0',
      'localabstract:$socketName',
    ]);
    final port = int.tryParse(_port.stringMatch(output) ?? '');
    if (port == null) {
      throw AdbException('adb forward gave no port: $output');
    }

    return port;
  }

  /// Runs adb within [timeout], or [commandTimeout]; only an [unbounded]
  /// one, which can be cancelled instead, runs as long as it takes.
  Future<String> _run(
    List<String> arguments, {
    Duration? timeout,
    bool Function()? isCancelled,
    bool unbounded = false,
  }) async {
    final result = await _result(
      arguments,
      timeout: switch (unbounded) {
        true => null,
        false => timeout ?? commandTimeout,
      },
      isCancelled: isCancelled,
    );
    if (result.exitCode != 0) {
      throw AdbException(
        'adb ${arguments.first} exited with ${result.exitCode}: '
        '${_text(result.stderr)}',
      );
    }

    return _text(result.stdout);
  }

  /// For commands that say how they went in words, on either stream, with
  /// exit codes that changed between adb versions.
  Future<String> _runLenient(List<String> arguments) async {
    final result = await _result(arguments, timeout: commandTimeout);
    return '${_text(result.stdout)}\n${_text(result.stderr)}'.trim();
  }

  /// Runs adb and waits for it to exit. Past [timeout], or once
  /// [isCancelled] says so, it is killed, and only returns once it is
  /// gone, so nothing it still holds is cleaned up under it.
  Future<ProcessResult> _result(
    List<String> arguments, {
    required Duration? timeout,
    bool Function()? isCancelled,
  }) async {
    final Process process;
    try {
      process = await Process.start(executable, arguments);
    } on ProcessException catch (error) {
      throw AdbException('Could not run adb: ${error.message}');
    }

    // Nothing is typed into these commands: closing stdin lets one that
    // reads it, such as `cat`, end.
    unawaited(process.stdin.close().catchError((Object _) {}));

    // What the device prints, such as file names, comes as UTF-8 whatever
    // this computer's own encoding is. Both are followed from the start,
    // so an error in either ends up here rather than nowhere.
    final outputs = Future.wait([
      process.stdout.transform(utf8.decoder).join(),
      process.stderr.transform(utf8.decoder).join(),
    ]);
    final started = DateTime.now();
    bool late() => switch (timeout) {
      final timeout? => DateTime.now().difference(started) > timeout,
      null => false,
    };

    int? exitCode;
    while (true) {
      exitCode ??= await process.exitCode
          .then<int?>((code) => code)
          .timeout(_pollInterval, onTimeout: () => null);
      final settled = switch (exitCode) {
        final _? =>
          await outputs
              .then<List<String>?>((both) => both)
              .timeout(_pollInterval, onTimeout: () => null),
        null => null,
      };
      if ((exitCode, settled) case (final code?, [final out, final err])) {
        return ProcessResult(process.pid, code, out, err);
      }

      if (isCancelled?.call() ?? false) {
        outputs.ignore();
        await _kill(process);
        throw const CopyCancelled();
      }

      if (late()) {
        outputs.ignore();
        await _kill(process);
        throw AdbException('adb ${arguments.first} took too long');
      }
    }
  }

  static Future<void> _kill(Process process) async {
    process.kill();
    await process.exitCode;
  }

  static String _text(Object? output) => '$output'.trim();
}
