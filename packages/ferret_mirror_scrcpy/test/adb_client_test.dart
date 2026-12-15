import 'dart:io';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';

/// The adb program, played by a script that takes its time.
void main() {
  late Directory directory;
  late File program;
  late int freePort;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('adb_client');
    program = File('${directory.path}/adb');
    await program.writeAsString('#!/bin/sh\nsleep 30\n');
    await Process.run('chmod', ['+x', program.path]);
    final closed = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    freePort = closed.port;
    await closed.close();
  });

  tearDown(() => directory.delete(recursive: true));

  test('a cancelled copy through the program stops the program', () async {
    final adb = AdbClient(
      program.path,
      environment: {'ANDROID_ADB_SERVER_PORT': '$freePort'},
    );
    final file = File('${directory.path}/app.apk');
    await file.writeAsBytes([1, 2, 3]);
    var asked = 0;

    final watch = Stopwatch()..start();
    await expectLater(
      adb.push(
        'GOOD',
        file,
        '/data/local/tmp/app.apk',
        isCancelled: () => ++asked > 2,
      ),
      throwsA(isA<CopyCancelled>()),
    );
    expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
  }, skip: Platform.isWindows);

  test('a command that takes too long is stopped', () async {
    final adb = AdbClient(program.path);

    final watch = Stopwatch()..start();
    await expectLater(
      adb.shell('GOOD', ['true'], timeout: const Duration(milliseconds: 300)),
      throwsA(isA<AdbException>()),
    );
    expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
  }, skip: Platform.isWindows);

  test('a command that reads its input ends, since nothing is typed', () async {
    await program.writeAsString('#!/bin/sh\ncat\necho done\n');
    final adb = AdbClient(program.path);

    expect(await adb.shell('GOOD', ['cat']), 'done');
  }, skip: Platform.isWindows);

  test('a push nobody follows, such as scrcpy\'s server, keeps the short '
      'deadline', () async {
    final adb = AdbClient(
      program.path,
      environment: {'ANDROID_ADB_SERVER_PORT': '$freePort'},
      commandTimeout: const Duration(milliseconds: 300),
    );
    final file = File('${directory.path}/scrcpy-server');
    await file.writeAsBytes([1, 2, 3]);

    final watch = Stopwatch()..start();
    await expectLater(
      adb.push('GOOD', file, '/data/local/tmp/scrcpy-server'),
      throwsA(isA<AdbException>()),
    );
    expect(watch.elapsed, lessThan(const Duration(seconds: 10)));
  }, skip: Platform.isWindows);
}
