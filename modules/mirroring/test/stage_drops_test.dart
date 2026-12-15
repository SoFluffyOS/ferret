import 'dart:async';
import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  group('DroppedFiles', () {
    DroppedFiles sort(List<String> paths) =>
        DroppedFiles.of(paths, isFolder: (path) => path.endsWith('/'));

    test('sorts apps, other files and folders', () {
      final dropped = sort(['/a/notes.apk', '/a/photo.jpg', '/a/maps.APK']);

      expect(dropped.apks, ['/a/notes.apk', '/a/maps.APK']);
      expect(dropped.files, ['/a/photo.jpg']);
    });

    const notes = AppPackage(packageName: 'com.example.notes', version: '2');
    const notesEnglish = AppPackage(
      packageName: 'com.example.notes',
      version: '2',
      split: 'config.en',
    );
    const maps = AppPackage(packageName: 'com.example.maps', version: '5');

    test('installs a base with its splits as one app, by what the files '
        'say', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/base.apk', notes),
          ('/a/split_config.en.apk', notesEnglish),
        ]),
        [
          ['/a/base.apk', '/a/split_config.en.apk'],
        ],
      );
    });

    test('an unrelated app dropped with a base and its splits goes on its '
        'own, whatever its name', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/base.apk', notes),
          ('/a/split_config.en.apk', notesEnglish),
          ('/a/split_maps.apk', maps),
          ('/a/unreadable.apk', null),
        ]),
        [
          ['/a/base.apk', '/a/split_config.en.apk'],
          ['/a/split_maps.apk'],
          ['/a/unreadable.apk'],
        ],
      );
    });

    test('two files of the same app without splits are two installs', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/notes.apk', notes),
          ('/a/notes-copy.apk', notes),
        ]),
        [
          ['/a/notes.apk'],
          ['/a/notes-copy.apk'],
        ],
      );
    });

    test('keeps bundles and folders apart', () {
      final dropped = sort([
        '/a/game.xapk',
        '/a/app.apks',
        '/a/tool.apkm',
        '/a/Photos/',
      ]);

      expect(dropped.bundles, ['/a/game.xapk', '/a/app.apks', '/a/tool.apkm']);
      expect(dropped.folders, ['/a/Photos/']);
      expect(dropped.apks, isEmpty);
    });
  });

  test('Shift and the shortcut key with O picks files to send', () {
    final pressed = MirrorKeys.actionOf(
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.keyO,
        logicalKey: LogicalKeyboardKey.keyO,
        timeStamp: Duration.zero,
      ),
      modifiers: const {.meta, .shift},
      abilities: const {},
    );

    expect(pressed, isA<PickFiles>());
  });

  group('over adb', () {
    late FakeDeviceFiles files;
    late StageDropsViewModel drops;
    late DropWay way;
    late List<String> picked;
    late String? stage;

    setUp(() {
      files = FakeDeviceFiles();
      way = .adb;
      picked = const [];
      stage = 'pixel';
      drops = StageDropsViewModel(
        way: () => way,
        files: () => files,
        deviceId: () => 'pixel',
        stageId: () => stage,
        pickFiles: () async => picked,
        isFolder: (path) => path.endsWith('/'),
        sizeOf: (_) async => 100,
      );
      files.apps['/a/notes.apk'] = const AppPackage(
        packageName: 'com.example.notes',
        label: 'Notes',
        version: '2.0',
      );
    });

    tearDown(() => drops.dispose());

    test('a dropped app installs, and says so with Open', () async {
      files.launchable.add('com.example.notes');

      expect(await drops.takeFiles(['/a/notes.apk']), isTrue);
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
      final notice = drops.notice;
      expect(notice, isA<AppInstalled>());
      if (notice case AppInstalled(
        :final app,
        :final updated,
        :final canOpen,
      )) {
        expect(app, 'Notes');
        expect(updated, isFalse);
        expect(canOpen, isTrue);
      }

      if (notice case final AppInstalled installed) {
        await drops.openApp(installed);
      }
      expect(files.opened, ['com.example.notes']);
    });

    test('an app that was there already is updated', () async {
      files.installed.add('com.example.notes');

      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<AppInstalled>().having(
          (notice) => notice.updated,
          'updated',
          isTrue,
        ),
      );
    });

    test('an app it can\'t read goes by its file name', () async {
      await drops.takeFiles(['/a/build-42.apk']);
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<AppInstalled>().having((notice) => notice.app, 'app', 'build-42'),
      );
    });

    test('says how far the copy is before it installs', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;
      final seen = <FilesNotice>[];
      drops.addListener(() {
        if (drops.notice case final notice?) {
          seen.add(notice);
        }
      });

      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();

      expect(seen.whereType<AppCopying>().map((notice) => notice.fraction), [
        0,
        0.5,
        1,
      ]);
      expect(drops.notice, isA<AppInstalling>());
      hold.complete();
    });

    test(
      'apps go one after another, and one dropped meanwhile waits its turn',
      () async {
        final hold = Completer<void>();
        files.holdInstall = hold;

        await drops.takeFiles(['/a/notes.apk', '/a/maps.apk']);
        await pumpEventQueue();
        expect(
          drops.notice,
          isA<AppInstalling>().having(
            (notice) => (notice.index, notice.total),
            'place',
            (1, 2),
          ),
        );

        await drops.takeFiles(['/a/chat.apk', '/a/photo.jpg']);
        await pumpEventQueue();
        expect(files.log, isEmpty);

        files.holdInstall = null;
        hold.complete();
        await pumpEventQueue();

        expect(files.log, [
          'install notes.apk',
          'install maps.apk',
          'install chat.apk',
          'copy photo.jpg',
        ]);
        expect(
          drops.notice,
          isA<AppsInstalled>().having(
            (notice) => (notice.installed, notice.failed),
            'counts',
            (3, 0),
          ),
        );
      },
    );

    test('the second app of three says where it is in the row', () async {
      final notices = <FilesNotice>[];
      drops.addListener(() {
        if (drops.notice case final AppInstalling notice) {
          notices.add(notice);
        }
      });

      await drops.takeFiles(['/a/one.apk', '/a/two.apk', '/a/three.apk']);
      await pumpEventQueue();

      expect(
        [
          for (final notice in notices.whereType<AppInstalling>())
            '${notice.index} of ${notice.total}',
        ],
        ['1 of 3', '2 of 3', '3 of 3'],
      );
    });

    test('a cancelled copy installs nothing, and the next one goes', () async {
      final hold = Completer<void>();
      files.holdCopy = hold;

      await drops.takeFiles(['/a/notes.apk']);
      await drops.takeFiles(['/a/photo.jpg']);
      await pumpEventQueue();
      expect(drops.notice, isA<AppCopying>());

      drops.cancelCopy();
      files.holdCopy = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['copy photo.jpg']);
      expect(drops.notice, isA<FilesCopied>());
    });

    test('a newer version on the device can be replaced on purpose', () async {
      files.results['/a/notes.apk'] = const InstallResult.failed(
        .versionDowngrade,
        code: 'INSTALL_FAILED_VERSION_DOWNGRADE',
      );

      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final failed = drops.notice;
      if (failed is! AppFailed) {
        fail('The install should have failed');
      }

      expect(failed.failure, InstallFailure.versionDowngrade);
      expect(failed.retried, isFalse);

      drops.installAnyway(failed);
      await pumpEventQueue();

      expect(files.log, ['install notes.apk', 'install -d notes.apk']);
      expect(
        drops.notice,
        isA<AppFailed>().having((notice) => notice.retried, 'retried', isTrue),
      );
    });

    test(
      'a row that partly failed says how many, and Show goes through them',
      () async {
        files.results['/a/two.apk'] = const InstallResult.failed(
          .insufficientStorage,
        );
        files.results['/a/three.apk'] = const InstallResult.failed(
          .other,
          code: 'INSTALL_FAILED_INVALID_APK',
        );

        await drops.takeFiles(['/a/one.apk', '/a/two.apk', '/a/three.apk']);
        await pumpEventQueue();
        expect(
          drops.notice,
          isA<AppsInstalled>().having(
            (notice) => (notice.installed, notice.failed),
            'counts',
            (1, 2),
          ),
        );

        drops.showFailures();
        expect(
          drops.notice,
          isA<AppFailed>().having((notice) => notice.app, 'app', 'two'),
        );

        drops.dismiss();
        final third = drops.notice;
        expect(
          third,
          isA<AppFailed>().having((notice) => notice.app, 'app', 'three'),
        );
        if (third case final AppFailed failed) {
          drops.showDetails(failed);
        }
        expect(
          drops.notice,
          isA<FailureDetails>().having(
            (notice) => notice.code,
            'code',
            'INSTALL_FAILED_INVALID_APK',
          ),
        );

        drops.dismiss();
        expect(drops.notice, isNull);
      },
    );

    test('files go to Downloads together, under the names they got', () async {
      await drops.takeFiles(['/a/report.pdf', '/a/photo.jpg']);
      await pumpEventQueue();

      expect(files.log, ['copy report.pdf', 'copy photo.jpg']);
      expect(
        drops.notice,
        isA<FilesCopied>().having(
          (notice) => (notice.name, notice.count),
          'what',
          ('report.pdf', 2),
        ),
      );
    });

    test('a bundle is copied, since it can\'t install yet', () async {
      await drops.takeFiles(['/a/game.xapk']);
      await pumpEventQueue();

      expect(files.log, ['copy game.xapk']);
      expect(
        drops.notice,
        isA<BundleCopied>().having(
          (notice) => notice.extension,
          'extension',
          'xapk',
        ),
      );
    });

    test('only folders: says they can\'t go yet', () async {
      await drops.takeFiles(['/a/Photos/']);
      await pumpEventQueue();

      expect(files.log, isEmpty);
      expect(drops.notice, isA<FoldersSkipped>());
    });

    test('Send file sends what was picked, like a drop', () async {
      picked = ['/a/report.pdf'];

      await drops.pickAndSend();
      await pumpEventQueue();

      expect(files.log, ['copy report.pdf']);
    });

    test('after a while installing, says the phone may be asking', () {
      fakeAsync((async) {
        files.holdInstall = Completer<void>();
        unawaited(drops.takeFiles(['/a/notes.apk']));
        async.flushMicrotasks();
        expect(
          drops.notice,
          isA<AppInstalling>().having((notice) => notice.slow, 'slow', isFalse),
        );

        async.elapse(const Duration(seconds: 5));

        expect(
          drops.notice,
          isA<AppInstalling>().having((notice) => notice.slow, 'slow', isTrue),
        );
      });
    });

    test('a line that is done goes after a while; one about failure stays', () {
      fakeAsync((async) {
        unawaited(drops.takeFiles(['/a/notes.apk']));
        async.flushMicrotasks();
        expect(drops.notice, isA<AppInstalled>());

        async.elapse(const Duration(seconds: 10));
        expect(drops.notice, isNull);

        files.results['/a/notes.apk'] = const InstallResult.failed(.olderSdk);
        unawaited(drops.takeFiles(['/a/notes.apk']));
        async.flushMicrotasks();
        async.elapse(const Duration(minutes: 1));
        expect(drops.notice, isA<AppFailed>());
      });
    });

    test('what was dropped goes to the phone it was dropped on, even once '
        'another shows', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;
      final first = files;

      await drops.takeFiles(['/a/notes.apk', '/a/maps.apk']);
      await pumpEventQueue();
      files = FakeDeviceFiles();
      files.holdInstall = null;
      first.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(first.log, ['install notes.apk', 'install maps.apk']);
      expect(files.log, isEmpty);
    });

    test('Open and Try anyway act on the phone the app went to', () async {
      final original = files;
      original.results['/a/notes.apk'] = const InstallResult.failed(
        .versionDowngrade,
      );
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final failed = drops.notice;
      files = FakeDeviceFiles();

      if (failed case final AppFailed failure) {
        drops.installAnyway(failure);
      }
      await pumpEventQueue();

      expect(original.log, ['install notes.apk', 'install -d notes.apk']);
      expect(files.log, isEmpty);
    });

    test('leaving a stage lets go of what still waits for it', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;

      await drops.takeFiles(['/a/notes.apk', '/a/maps.apk', '/a/photo.jpg']);
      await pumpEventQueue();
      drops.leave('pixel');
      stage = null;
      files.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
      expect(drops.notice, isNull);
    });

    test('a file gone since the drop fails on its own, and the rest still '
        'goes', () async {
      drops.dispose();
      drops = StageDropsViewModel(
        way: () => way,
        files: () => files,
        deviceId: () => 'pixel',
        stageId: () => stage,
        isFolder: (path) => path.endsWith('/'),
        sizeOf: (path) async => switch (path) {
          '/a/gone.pdf' => throw const FileSystemException('gone'),
          _ => 100,
        },
      );

      await drops.takeFiles(['/a/gone.pdf']);
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
    });

    test('hovering shows only where a drop would go', () {
      drops.hover(over: true);
      expect(drops.hovering, isTrue);

      way = .none;
      expect(drops.hovering, isFalse);
    });
  });

  group('over Ferret\'s own connection', () {
    late StageDropsViewModel drops;
    late DropWay way;
    late StreamController<FilesSendProgress> progress;
    late List<(List<String>, String)> sent;

    setUp(() {
      way = .ferretAndroid;
      progress = StreamController();
      sent = [];
      drops =
          StageDropsViewModel(
              way: () => way,
              files: () => null,
              deviceId: () => 'pixel',
              stageId: () => 'pixel',
              isFolder: (path) => path.endsWith('/'),
            )
            ..sendWithDrop = (paths, deviceId) async {
              sent.add((paths, deviceId));
              return progress.stream;
            };
    });

    tearDown(() => drops.dispose());

    test('an app goes with Drop and isn\'t installed, with a hint', () async {
      await drops.takeFiles(['/a/notes.apk']);
      progress.add(const FilesSending(0.5));
      await pumpEventQueue();
      expect(
        drops.notice,
        isA<FilesCopying>().having(
          (notice) => notice.overAdb,
          'over adb',
          isFalse,
        ),
      );

      progress.add(const FilesSent());
      await pumpEventQueue();

      expect(sent.single.$1, ['/a/notes.apk']);
      expect(sent.single.$2, 'pixel');
      expect(
        drops.notice,
        isA<FilesSentWithDrop>().having((notice) => notice.app, 'app', isTrue),
      );
    });

    test('folders go too, since Drop sends them', () async {
      await drops.takeFiles(['/a/Photos/']);

      expect(sent.single.$1, ['/a/Photos/']);
    });

    test('a device that isn\'t an Android gets the plain line', () async {
      way = .ferret;

      await drops.takeFiles(['/a/notes.apk']);
      progress.add(const FilesSent());
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<FilesSentWithDrop>().having(
          (notice) => (notice.android, notice.app),
          'kind',
          (false, false),
        ),
      );
    });

    test('says so when Drop couldn\'t send', () async {
      await drops.takeFiles(['/a/report.pdf']);
      progress.add(const FilesSendFailed('offline'));
      await pumpEventQueue();

      expect(drops.notice, isA<FilesFailed>());
    });

    test('an older send that answers late is let go', () async {
      final slow = Completer<Stream<FilesSendProgress>?>();
      final fast = StreamController<FilesSendProgress>();
      var calls = 0;
      drops.sendWithDrop = (paths, deviceId) {
        calls++;
        return switch (calls) {
          1 => slow.future,
          _ => Future.value(fast.stream),
        };
      };

      unawaited(drops.takeFiles(['/a/first.pdf']));
      await drops.takeFiles(['/a/second.pdf']);
      final late = StreamController<FilesSendProgress>();
      slow.complete(late.stream);
      await pumpEventQueue();
      late.add(const FilesSent());
      fast.add(const FilesSending(0.5));
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<FilesCopying>().having(
          (notice) => notice.name,
          'name',
          'second.pdf',
        ),
      );
    });

    test('a send whose progress breaks says it failed', () async {
      await drops.takeFiles(['/a/report.pdf']);
      progress.addError(StateError('gone'));
      await pumpEventQueue();

      expect(drops.notice, isA<FilesFailed>());
    });

    test('takes nothing where nothing can go', () async {
      way = .none;

      expect(await drops.takeFiles(['/a/report.pdf']), isFalse);
      expect(sent, isEmpty);
    });
  });
}
