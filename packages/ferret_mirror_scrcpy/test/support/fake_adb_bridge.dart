import 'dart:io';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// adb in memory: what was copied where, what the shell was asked, and
/// what it answers, by the start of the command.
class FakeAdbBridge implements AdbBridge {
  final Map<String, List<int>> pushed = {};
  final Set<String> removed = {};

  /// What is on the device now: what was pushed, less what was removed.
  Iterable<String> get onDevice =>
      pushed.keys.where((path) => !removed.contains(path));
  final List<String> commands = [];
  final Map<String, String> answers = {};

  /// Answers given one at a time, before [answers], by the command's start.
  final Map<String, List<String>> answersInTurn = {};

  /// A command that throws, as when the device goes away, by its start.
  String? failOn;

  /// Pushes break half way, as when the cable comes out: the first piece
  /// is on the device already.
  bool failPush = false;

  /// Bytes each push reports at a time.
  int chunk = 4;

  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    final bytes = await file.readAsBytes();
    if (failPush) {
      pushed[devicePath] = bytes.take(chunk).toList();
      throw const AdbException('device offline');
    }

    for (var sent = 0; sent < bytes.length; sent += chunk) {
      if (isCancelled?.call() ?? false) {
        throw const CopyCancelled();
      }

      onProgress?.call((sent + chunk).clamp(0, bytes.length), bytes.length);
    }
    if (isCancelled?.call() ?? false) {
      throw const CopyCancelled();
    }

    pushed[devicePath] = bytes;
  }

  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) async {
    final line = command.join(' ');
    commands.add(line);
    // `rm -f 'a' 'b'` takes those files off, as the device would.
    if (line.startsWith('rm -f ')) {
      for (final match in RegExp("'([^']*)'").allMatches(line)) {
        removed.add(match.group(1) ?? '');
      }
    }
    if (failOn case final start? when line.startsWith(start)) {
      throw const AdbException('device offline');
    }

    for (final MapEntry(:key, :value) in answersInTurn.entries) {
      if (line.startsWith(key) && value.isNotEmpty) {
        return value.removeAt(0);
      }
    }
    for (final MapEntry(:key, :value) in answers.entries) {
      if (line.startsWith(key)) {
        return value;
      }
    }

    return '';
  }

  @override
  Future<List<AdbDevice>> devices() async => const [];

  @override
  Future<AdbShell> startShell(String serial, List<String> command) =>
      throw UnimplementedError();

  @override
  Future<AdbConnection?> open(String serial, String socketName) async => null;

  @override
  Future<void> release(String serial, String socketName) async {}

  @override
  Future<AdbResult> pair(String address, String code) =>
      throw UnimplementedError();

  @override
  Future<AdbResult> connect(String address) => throw UnimplementedError();

  @override
  Future<void> disconnect(String address) async {}
}
