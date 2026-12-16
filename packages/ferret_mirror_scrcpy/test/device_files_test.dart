import 'dart:io';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'support/apk_builder.dart';
import 'support/fake_adb_bridge.dart';

void main() {
  late Directory directory;
  late FakeAdbBridge adb;
  late AdbDeviceFiles files;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('device_files');
    adb = FakeAdbBridge();
    files = AdbDeviceFiles(
      adb: () async => adb,
      serial: 'GOOD',
      clock: () => DateTime.fromMillisecondsSinceEpoch(1000),
    );
  });

  tearDown(() => directory.delete(recursive: true));

  Future<String> fileOf(String name, [int size = 10]) async {
    final file = File(p.join(directory.path, name));
    await file.writeAsBytes(List.filled(size, 1));
    return file.path;
  }

  group('PmOutput', () {
    test('reads Success', () {
      expect(
        PmOutput.resultOf('Performing Streamed Install\nSuccess\n').succeeded,
        isTrue,
      );
    });

    test('reads the failure code Android gives', () {
      final result = PmOutput.resultOf(
        'Failure [INSTALL_FAILED_VERSION_DOWNGRADE: Downgrade detected: '
        'Update version code 1 is older than current 2]',
      );

      expect(result.failure, InstallFailure.versionDowngrade);
      expect(result.code, 'INSTALL_FAILED_VERSION_DOWNGRADE');
    });

    test('knows the failures people can act on', () {
      InstallFailure? failureOf(String code) =>
          PmOutput.resultOf('Failure [$code]').failure;

      expect(
        failureOf('INSTALL_FAILED_UPDATE_INCOMPATIBLE: x'),
        InstallFailure.updateIncompatible,
      );
      expect(
        failureOf('INSTALL_FAILED_INSUFFICIENT_STORAGE'),
        InstallFailure.insufficientStorage,
      );
      expect(
        failureOf('INSTALL_FAILED_NO_MATCHING_ABIS: arm64'),
        InstallFailure.noMatchingAbis,
      );
      expect(failureOf('INSTALL_FAILED_OLDER_SDK'), InstallFailure.olderSdk);
      expect(
        failureOf('INSTALL_FAILED_USER_RESTRICTED: Install canceled by user'),
        InstallFailure.userRestricted,
      );
      expect(failureOf('INSTALL_PARSE_FAILED_NOT_APK'), InstallFailure.other);
    });

    test('keeps what was said when it is no code', () {
      final result = PmOutput.resultOf('Error: java.lang.SecurityException\n');

      expect(result.failure, InstallFailure.other);
      expect(result.code, 'Error: java.lang.SecurityException');
    });

    test('reads the session pm install-create made', () {
      expect(
        PmOutput.sessionOf('Success: created install session [1234]'),
        1234,
      );
      expect(
        PmOutput.sessionOf('Failure [INSTALL_FAILED_INTERNAL_ERROR]'),
        isNull,
      );
    });
  });

  group('DownloadName', () {
    test('keeps a name nobody has', () {
      expect(DownloadName.free('photo.jpg', {'other.jpg'}), 'photo.jpg');
    });

    test('numbers a name that is taken, before its extension', () {
      expect(DownloadName.free('photo.jpg', {'photo.jpg'}), 'photo (1).jpg');
      expect(
        DownloadName.free('photo.jpg', {'photo.jpg', 'photo (1).jpg'}),
        'photo (2).jpg',
      );
    });

    test('numbers a name without an extension, or a hidden one', () {
      expect(DownloadName.free('notes', {'notes'}), 'notes (1)');
      expect(DownloadName.free('.env', {'.env'}), '.env (1)');
    });

    test('keeps names in other languages as they are', () {
      expect(
        DownloadName.free('Ảnh chụp 夏.png', {'Ảnh chụp 夏.png'}),
        'Ảnh chụp 夏 (1).png',
      );
    });
  });

  test('ShellQuote keeps a name with quotes and spaces as one word', () {
    expect(ShellQuote.quote("it's a file.txt"), r"'it'\''s a file.txt'");
  });

  group('copyToDownloads', () {
    setUp(() => adb.answers['if (set -C'] = 'FERRET_MOVED');

    test('copies under a hidden name, claims a free one without replacing '
        'anything, moves the copy there, then has it scanned', () async {
      adb.answers['ls -1a'] = 'report.pdf\r\nreport (1).pdf\r\n';
      final path = await fileOf('report.pdf');

      final name = await files.copyToDownloads(path);

      expect(name, 'report (2).pdf');
      expect(adb.pushed.keys, ['/sdcard/Download/.ferret-1000.part']);
      expect(
        adb.commands,
        contains(
          "if (set -C; printf %s 'ferret-claim-.ferret-1000.part-0' > "
          "'/sdcard/Download/report (2).pdf') 2>/dev/null; then if mv -f "
          "'/sdcard/Download/.ferret-1000.part' "
          "'/sdcard/Download/report (2).pdf'; then echo FERRET_MOVED; "
          'else if [ "\$(cat \'/sdcard/Download/report (2).pdf\' 2>/dev/null)" '
          "= 'ferret-claim-.ferret-1000.part-0' ]; then rm -f "
          "'/sdcard/Download/report (2).pdf'; fi; echo FERRET_FAILED; fi; "
          'else echo FERRET_TAKEN; fi 2>&1 || true',
        ),
      );
      expect(
        adb.commands.last,
        'am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE '
        "-d 'file:///sdcard/Download/report%20(2).pdf' 2>&1 || true",
      );
    });

    test(
      'a name someone took meanwhile is kept: the next number goes',
      () async {
        adb.answersInTurn['if (set -C'] = ['FERRET_TAKEN', 'FERRET_MOVED'];
        final path = await fileOf('report.pdf');

        expect(await files.copyToDownloads(path), 'report (1).pdf');
      },
    );

    test('keeps names that start with a space apart', () async {
      adb.answers['ls -1a'] = ' notes.txt\r\n';
      final path = await fileOf('notes.txt');

      expect(await files.copyToDownloads(path), 'notes.txt');
    });

    test('says how far the copy is', () async {
      final path = await fileOf('song.mp3', 12);
      final progress = <(int, int)>[];

      await files.copyToDownloads(
        path,
        onProgress: (sent, total) => progress.add((sent, total)),
      );

      expect(progress, [(4, 12), (8, 12), (12, 12)]);
    });

    test('takes a cancelled copy back off the device', () async {
      final path = await fileOf('movie.mkv', 12);

      await expectLater(
        files.copyToDownloads(path, isCancelled: () => true),
        throwsA(isA<CopyCancelled>()),
      );
      expect(
        adb.commands.last,
        "rm -f '/sdcard/Download/.ferret-1000.part' 2>&1 || true",
      );
    });

    test('a copy that breaks half way is taken back too', () async {
      adb.failPush = true;
      final path = await fileOf('movie.mkv', 12);

      await expectLater(
        files.copyToDownloads(path),
        throwsA(isA<AdbException>()),
      );
      expect(adb.pushed.keys, ['/sdcard/Download/.ferret-1000.part']);
      expect(adb.onDevice, isEmpty);
    });

    test(
      'an answer lost after the move is found again, not sent twice',
      () async {
        adb.failOn = 'if (set -C';
        adb.answers['if [ -e'] = 'FERRET_MOVED';
        final path = await fileOf('report.pdf');

        expect(await files.copyToDownloads(path), 'report.pdf');
        expect(
          adb.commands.where((command) => command.startsWith('if (set -C')),
          hasLength(1),
        );
      },
    );

    test('an answer lost before the move fails, and takes the copy and '
        'Ferret\'s claim back, never a file someone else put there', () async {
      adb.failOn = 'if (set -C';
      adb.answers['if [ -e'] = 'FERRET_PENDING';
      final path = await fileOf('report.pdf');

      await expectLater(
        files.copyToDownloads(path),
        throwsA(isA<AdbException>()),
      );
      expect(
        adb.commands.firstWhere((command) => command.startsWith('if [ -e')),
        contains(
          'if [ "\$(cat \'/sdcard/Download/report.pdf\' 2>/dev/null)" = '
          "'ferret-claim-.ferret-1000.part-0' ]; then rm -f "
          "'/sdcard/Download/report.pdf'; fi",
        ),
      );
      expect(adb.onDevice, isEmpty);
    });

    test('when the device can\'t say where the copy is, nothing is '
        'removed', () async {
      adb.failOn = 'if ';
      final path = await fileOf('report.pdf');

      await expectLater(
        files.copyToDownloads(path),
        throwsA(isA<AdbException>()),
      );
      expect(
        adb.commands.where((command) => command.startsWith('rm')),
        isEmpty,
      );
    });

    test(
      'an answer it doesn\'t know fails, and leaves no copy behind',
      () async {
        adb.answers['if (set -C'] = 'sh: syntax error';
        final path = await fileOf('report.pdf');

        await expectLater(
          files.copyToDownloads(path),
          throwsA(isA<AdbException>()),
        );
        expect(
          adb.commands.last,
          "rm -f '/sdcard/Download/.ferret-1000.part' 2>&1 || true",
        );
      },
    );
  });

  group('install', () {
    test(
      'copies first, then installs for the person using the device',
      () async {
        adb.answers['pm install'] = 'Success';
        final path = await fileOf('notes.apk', 8);
        final steps = <String>[];

        final result = await files.install(
          [path],
          onProgress: (sent, total) => steps.add('copy $sent/$total'),
          onInstalling: () => steps.add('installing'),
        );

        expect(result.succeeded, isTrue);
        expect(steps, ['copy 4/8', 'copy 8/8', 'installing']);
        expect(adb.pushed.keys, ['/data/local/tmp/ferret-1000-0.apk']);
        expect(adb.commands, [
          "pm install -r -t --user current '/data/local/tmp/ferret-1000-0.apk' 2>&1 || true",
          "rm -f '/data/local/tmp/ferret-1000-0.apk' 2>&1 || true",
        ]);
      },
    );

    test('lets an older version in only when asked', () async {
      adb.answers['pm install'] = 'Success';
      final path = await fileOf('notes.apk');

      await files.install([path], allowDowngrade: true);

      expect(
        adb.commands.first,
        startsWith('pm install -r -t --user current -d '),
      );
    });

    test('says why it failed', () async {
      adb.answers['pm install'] =
          'Failure [INSTALL_FAILED_OLDER_SDK: Requires newer sdk version #35]';
      final path = await fileOf('notes.apk');

      final result = await files.install([path]);

      expect(result.failure, InstallFailure.olderSdk);
      expect(adb.commands.last, startsWith('rm -f'));
    });

    test('installs a base and its splits in one session', () async {
      adb.answers
        ..['pm install-create'] = 'Success: created install session [77]'
        ..['pm install-write'] = 'Success: streamed 10 bytes'
        ..['pm install-commit'] = 'Success';
      final base = await fileOf('base.apk');
      final split = await fileOf('split_config.arm64_v8a.apk');

      final result = await files.install([base, split]);

      expect(result.succeeded, isTrue);
      expect(adb.commands, [
        'pm install-create -r -t --user current -S 20 2>&1 || true',
        "pm install-write -S 10 77 split0.apk '/data/local/tmp/ferret-1000-0.apk' 2>&1 || true",
        "pm install-write -S 10 77 split1.apk '/data/local/tmp/ferret-1000-1.apk' 2>&1 || true",
        'pm install-commit 77 2>&1 || true',
        "rm -f '/data/local/tmp/ferret-1000-0.apk' '/data/local/tmp/ferret-1000-1.apk' 2>&1 || true",
      ]);
    });

    test('lets a split session go when a part is refused', () async {
      adb.answers
        ..['pm install-create'] = 'Success: created install session [77]'
        ..['pm install-write'] = 'Failure [INSTALL_FAILED_INVALID_APK]';
      final base = await fileOf('base.apk');
      final split = await fileOf('split_config.en.apk');

      final result = await files.install([base, split]);

      expect(result.code, 'INSTALL_FAILED_INVALID_APK');
      expect(adb.commands, contains('pm install-abandon 77 2>&1 || true'));
      expect(adb.commands, isNot(contains(startsWith('pm install-commit'))));
    });

    test('a session cut short is a failure, never an install', () async {
      adb.answers['pm install-create'] = 'Success';
      final base = await fileOf('base.apk');
      final split = await fileOf('split_config.en.apk');

      final result = await files.install([base, split]);

      expect(result.succeeded, isFalse);
      expect(result.code, 'INSTALL_CREATE_FAILED');
    });

    test('a device gone during a split install lets its session go', () async {
      adb.answers['pm install-create'] =
          'Success: created install session [77]';
      adb.failOn = 'pm install-write';
      final base = await fileOf('base.apk');
      final split = await fileOf('split_config.en.apk');

      await expectLater(
        files.install([base, split]),
        throwsA(isA<AdbException>()),
      );
      expect(adb.commands, contains('pm install-abandon 77 2>&1 || true'));
    });

    test('cancelled once copied, before Android starts, nothing is '
        'installed', () async {
      final path = await fileOf('notes.apk');
      var copied = false;

      await expectLater(
        files.install(
          [path],
          onProgress: (sent, total) => copied = sent == total,
          isCancelled: () => copied,
        ),
        throwsA(isA<CopyCancelled>()),
      );
      expect(
        adb.commands.where((command) => command.startsWith('pm ')),
        isEmpty,
      );
    });

    test('a session whose commit fails is let go', () async {
      adb.answers
        ..['pm install-create'] = 'Success: created install session [77]'
        ..['pm install-write'] = 'Success: streamed 10 bytes'
        ..['pm install-commit'] = 'Failure [INSTALL_FAILED_INVALID_APK]';
      final base = await fileOf('base.apk');
      final split = await fileOf('split_config.en.apk');

      final result = await files.install([base, split]);

      expect(result.succeeded, isFalse);
      expect(adb.commands, contains('pm install-abandon 77 2>&1 || true'));
    });

    test('cancelled during the copy, nothing is installed', () async {
      final path = await fileOf('notes.apk');

      await expectLater(
        files.install([path], isCancelled: () => true),
        throwsA(isA<CopyCancelled>()),
      );
      expect(
        adb.commands.where((command) => command.startsWith('pm ')),
        isEmpty,
      );
    });
  });

  group('open', () {
    test('opens the activity the launcher opens', () async {
      adb.answers['cmd package resolve-activity'] = 'priority=0 preferredOrder=0 match=0x108000\ncom.example.notes/.MainActivity\n';
      adb.answers['am start'] =
          'Starting: Intent { cmp=com.example.notes/.MainActivity }';

      expect(await files.canOpen('com.example.notes'), isTrue);
      await files.open('com.example.notes');

      expect(
        adb.commands.last,
        "am start -n 'com.example.notes/.MainActivity' 2>&1 || true",
      );
    });

    test('an app whose name says Exception still opens', () async {
      adb.answers['cmd package resolve-activity'] =
          'com.example.notes/.ExceptionReporterActivity\n';
      adb.answers['am start'] = 'Starting: Intent { cmp=com.example.notes/.ExceptionReporterActivity }';

      await files.open('com.example.notes');
    });

    test('says so when the device doesn\'t open it', () async {
      adb.answers['cmd package resolve-activity'] =
          'com.example.notes/.MainActivity\n';
      adb.answers['am start'] =
          'Error: Activity not started, unable to resolve';

      await expectLater(
        files.open('com.example.notes'),
        throwsA(isA<AdbException>()),
      );
    });

    test('no answer at all isn\'t taken for opened', () async {
      adb.answers['cmd package resolve-activity'] =
          'com.example.notes/.MainActivity\n';

      await expectLater(
        files.open('com.example.notes'),
        throwsA(isA<AdbException>()),
      );
    });

    test('has nothing to open for an app without a launcher icon', () async {
      adb.answers['cmd package resolve-activity'] = 'No activity found\n';

      expect(await files.canOpen('com.example.service'), isFalse);
    });
  });

  test('says which phone it is by the serial the phone keeps', () async {
    adb.answers['getprop ro.serialno'] = 'R58N12345\n';

    expect(await files.identity(), 'R58N12345');
    adb.answers['getprop ro.serialno'] = '';
    expect(await files.identity(), isNull);
  });

  test('knows an app that is there already', () async {
    adb.answers["pm path --user current 'com.example.notes'"] =
        'package:/data/app/base.apk';

    expect(await files.isInstalled('com.example.notes'), isTrue);
    expect(await files.isInstalled('com.example.other'), isFalse);
  });

  group('readApp', () {
    test('reads the package, the version and a plain name', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'notes.apk'),
        packageName: 'com.example.notes',
        version: '2.1.0',
        label: 'Notes',
      );

      final app = await files.readApp(apk.path);

      expect(app?.packageName, 'com.example.notes');
      expect(app?.version, '2.1.0');
      expect(app?.label, 'Notes');
    });

    test('reads strings stored as UTF-8', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'notes.apk'),
        packageName: 'com.example.notes',
        label: 'Ghi chú',
        utf8Strings: true,
      );

      expect((await files.readApp(apk.path))?.label, 'Ghi chú');
    });

    test('finds a name kept in resources, in the default language', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'notes.apk'),
        packageName: 'com.example.notes',
        resourceLabels: {'fr': 'Bloc-notes', '': 'Notes'},
      );

      expect((await files.readApp(apk.path))?.label, 'Notes');
    });

    test(
      'keeps what the manifest says when the resources are damaged',
      () async {
        final apk = await ApkBuilder.write(
          p.join(directory.path, 'notes.apk'),
          packageName: 'com.example.notes',
          version: '2.1.0',
          resourceLabels: {'': 'Notes'},
          damageResources: true,
        );

        final app = await files.readApp(apk.path);

        expect(app?.packageName, 'com.example.notes');
        expect(app?.version, '2.1.0');
        expect(app?.label, isNull);
      },
    );

    test('reads the version code, and a name given as a reference even '
        'with its text beside it', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'notes.apk'),
        packageName: 'com.example.notes',
        versionCode: 42,
        resourceLabels: {'': 'Notes'},
        rawReference: true,
      );

      final app = await files.readApp(apk.path);

      expect(app?.versionCode, 42);
      expect(app?.label, 'Notes');
    });

    test('a version code with a major word is the whole number', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'notes.apk'),
        packageName: 'com.example.notes',
        versionCode: 7,
        versionCodeMajor: 1,
      );

      expect((await files.readApp(apk.path))?.versionCode, (1 << 32) | 7);
    });

    test('a zero in the resource map is no resource', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'split.apk'),
        packageName: 'com.example.notes',
        split: 'config.en',
        zeroIds: true,
      );

      final app = await files.readApp(apk.path);

      expect(app?.packageName, 'com.example.notes');
      expect(app?.split, 'config.en');
    });

    test('says which part of an app in several files it is', () async {
      final apk = await ApkBuilder.write(
        p.join(directory.path, 'split_config.en.apk'),
        packageName: 'com.example.notes',
        version: '2.1.0',
        split: 'config.en',
      );

      final app = await files.readApp(apk.path);

      expect(app?.split, 'config.en');
      expect(app?.packageName, 'com.example.notes');
    });

    test('gives nothing for a file that is no app', () async {
      final path = await fileOf('fake.apk');

      expect(await files.readApp(path), isNull);
    });
  });
}
