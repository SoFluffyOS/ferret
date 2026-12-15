@Tags(['emulator'])
library;

import 'dart:io';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// Files and apps put on a real Android emulator over adb's server. The
/// install needs an app to put on it, signed: set `FERRET_TEST_APK` to its
/// path, such as a QA build of Ferret.
///
///     FERRET_TEST_APK=… flutter test --run-skipped --tags emulator \
///       test/device_files_emulator_test.dart
void main() {
  final adb = AdbHostClient();
  late String serial;
  late AdbDeviceFiles files;
  late Directory directory;

  setUpAll(() async {
    final devices = await adb.devices();
    serial = devices
        .firstWhere((device) => device.serial.startsWith('emulator-'))
        .serial;
    files = AdbDeviceFiles(adb: () async => adb, serial: serial);
    directory = await Directory.systemTemp.createTemp('device_files');
  });

  tearDownAll(() => directory.delete(recursive: true));

  test(
    'copies into Download twice, keeping both, names in any language',
    () async {
      final name = 'Ảnh chụp 夏 ${DateTime.now().millisecondsSinceEpoch}.txt';
      final file = File(p.join(directory.path, name));
      await file.writeAsString('hello');
      final progress = <int>[];

      final first = await files.copyToDownloads(
        file.path,
        onProgress: (sent, _) => progress.add(sent),
      );
      final second = await files.copyToDownloads(file.path);
      addTearDown(
        () => adb.shell(serial, [
          "rm -f '/sdcard/Download/$first' '/sdcard/Download/$second'",
        ]),
      );

      expect(first, name);
      expect(second, '${p.basenameWithoutExtension(name)} (1).txt');
      expect(progress.last, 5);
      final listed = await adb.shell(serial, ['ls -1 /sdcard/Download/ | cat']);
      expect(listed, contains(first));
      expect(listed, contains(second));
    },
  );

  test(
    'installs an app, sees it there, and opens it',
    () async {
      final apk = Platform.environment['FERRET_TEST_APK'] ?? '';
      final app = await files.readApp(apk);
      if (app == null) {
        fail('FERRET_TEST_APK should be an app');
      }

      final result = await files.install([apk]);

      expect(result.succeeded, isTrue, reason: result.code);
      expect(await files.isInstalled(app.packageName), isTrue);
      expect(await files.canOpen(app.packageName), isTrue);
      await files.open(app.packageName);
      await adb.shell(serial, ['am force-stop ${app.packageName}']);
    },
    skip: switch (Platform.environment['FERRET_TEST_APK']) {
      null => 'Set FERRET_TEST_APK to an app to install',
      _ => false,
    },
  );

  test('the route that shows the emulator puts files on it too', () async {
    final route = ScrcpyRoute(findAdb: () async => adb);
    addTearDown(route.dispose);
    final targets = await route.targets.firstWhere(
      (targets) => targets.any((target) => target.id == serial),
    );
    final shown = targets.firstWhere((target) => target.id == serial);
    final routeFiles = route.filesFor(shown);
    if (routeFiles == null) {
      fail('The route should put files on what it shows');
    }

    final file = File(p.join(directory.path, 'from the route.txt'));
    await file.writeAsString('hi');
    final name = await routeFiles.copyToDownloads(file.path);
    addTearDown(() => adb.shell(serial, ["rm -f '/sdcard/Download/$name'"]));

    expect(
      await adb.shell(serial, ['ls -1 /sdcard/Download/ | cat']),
      contains(name),
    );
  });
}
