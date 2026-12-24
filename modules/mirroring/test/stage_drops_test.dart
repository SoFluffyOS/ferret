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

    test('a split of another build of the same app is not its part', () {
      const build41 = AppPackage(
        packageName: 'com.example.notes',
        version: '2',
        versionCode: 41,
      );
      const split42 = AppPackage(
        packageName: 'com.example.notes',
        version: '2',
        versionCode: 42,
        split: 'config.en',
      );

      expect(
        DroppedFiles.appsOf([('/a/base.apk', build41), ('/a/en.apk', split42)]),
        [
          ['/a/base.apk'],
          ['/a/en.apk'],
        ],
      );
    });

    test('two bases for the same splits are no one app', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/base.apk', notes),
          ('/a/base-copy.apk', notes),
          ('/a/split_config.en.apk', notesEnglish),
        ]),
        [
          ['/a/base.apk'],
          ['/a/base-copy.apk'],
          ['/a/split_config.en.apk'],
        ],
      );
    });

    test('the base goes first, whatever its file is called', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/split_config.en.apk', notesEnglish),
          ('/a/Notes-2.apk', notes),
        ]),
        [
          ['/a/Notes-2.apk', '/a/split_config.en.apk'],
        ],
      );
    });

    test('two files that say they are the same split are no one app', () {
      expect(
        DroppedFiles.appsOf([
          ('/a/base.apk', notes),
          ('/a/en.apk', notesEnglish),
          ('/a/en-copy.apk', notesEnglish),
        ]),
        [
          ['/a/base.apk'],
          ['/a/en.apk'],
          ['/a/en-copy.apk'],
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
    late Future<List<String>> Function() picker;
    late Map<String, String> stamps;

    setUp(() {
      files = FakeDeviceFiles();
      way = .adb;
      picked = const [];
      stage = 'pixel';
      picker = () async => picked;
      stamps = {};
      drops = StageDropsViewModel(
        way: () => way,
        files: () => files,
        deviceId: () => 'pixel',
        stageId: () => stage,
        pickFiles: () => picker(),
        isFolder: (path) => path.endsWith('/'),
        sizeOf: (_) async => 100,
        stampOf: (path) async => stamps[path] ?? path,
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

    test('Send file sends to the phone that asked: picked once another '
        'shows, nothing goes', () async {
      final picking = Completer<List<String>>();
      picker = () => picking.future;

      final sending = drops.pickAndSend();
      stage = 'tablet';
      picking.complete(['/a/report.pdf']);
      await sending;
      await pumpEventQueue();

      expect(files.log, isEmpty);
    });

    test('Send file asks on the stage\'s own window when it has one', () async {
      var appPicker = 0;
      picker = () async {
        appPicker++;
        return ['/a/photo.jpg'];
      };
      drops.pickInWindow = () async => ['/a/report.pdf'];

      await drops.pickAndSend();
      await pumpEventQueue();
      expect(files.log, ['copy report.pdf']);
      expect(appPicker, 0);

      drops.pickInWindow = () async => null;
      await drops.pickAndSend();
      await pumpEventQueue();
      expect(files.log, ['copy report.pdf', 'copy photo.jpg']);
      expect(appPicker, 1);
    });

    test('an app dropped with a file keeps its Open: its line comes back '
        'after the file\'s', () {
      fakeAsync((async) {
        files.launchable.add('com.example.notes');
        unawaited(drops.takeFiles(['/a/notes.apk', '/a/report.pdf']));
        async.flushMicrotasks();

        expect(files.log, ['install notes.apk', 'copy report.pdf']);
        expect(drops.notice, isA<FilesCopied>());

        async.elapse(const Duration(seconds: 10));
        expect(
          drops.notice,
          isA<AppInstalled>().having(
            (notice) => notice.canOpen,
            'Open',
            isTrue,
          ),
        );
      });
    });

    test('a picker that fails sends nothing and says nothing', () async {
      picker = () => Future.error(StateError('no dialog'));

      await drops.pickAndSend();

      expect(files.log, isEmpty);
      expect(drops.notice, isNull);
    });

    test('a drop still reading its apps when its stage closes goes '
        'nowhere', () async {
      final reading = Completer<void>();
      files.holdRead = reading;

      final taking = drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      drops.leave('pixel');
      files.holdRead = null;
      reading.complete();

      expect(await taking, isFalse);
      await pumpEventQueue();
      expect(files.log, isEmpty);
    });

    test('drops go in the order they were made, however long reading '
        'takes', () async {
      final reading = Completer<void>();
      files.holdRead = reading;

      final first = drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      files.holdRead = null;
      final second = drops.takeFiles(['/a/maps.apk']);
      await pumpEventQueue();
      reading.complete();
      await first;
      await second;
      await pumpEventQueue();

      expect(files.log, ['install notes.apk', 'install maps.apk']);
    });

    test(
      'an install that ends after its stage closed counts nowhere',
      () async {
        final hold = Completer<void>();
        files.holdInstall = hold;

        await drops.takeFiles(['/a/notes.apk']);
        await pumpEventQueue();
        drops.leave('pixel');
        stage = 'tablet';
        await drops.takeFiles(['/a/one.apk', '/a/two.apk']);
        files.holdInstall = null;
        hold.complete();
        await pumpEventQueue();

        expect(
          drops.notice,
          isA<AppsInstalled>().having(
            (notice) => (notice.installed, notice.failed),
            'counts',
            (2, 0),
          ),
        );
      },
    );

    test('an app that fails comes back after the files that went on, which '
        'could be cancelled meanwhile', () async {
      files.results['/a/notes.apk'] = const InstallResult.failed(.olderSdk);
      final seen = <FilesNotice>[];
      drops.addListener(() {
        if (drops.notice case final notice?) {
          seen.add(notice);
        }
      });

      await drops.takeFiles(['/a/notes.apk', '/a/report.pdf']);
      await pumpEventQueue();

      expect(files.log, ['install notes.apk', 'copy report.pdf']);
      expect(seen.whereType<FilesCopying>(), isNotEmpty);
      expect(drops.notice, isA<FilesCopied>());
      drops.dismiss();
      expect(drops.notice, isA<AppFailed>());
    });

    test('a try again keeps the failures still to deal with, and going '
        'through them goes on after', () async {
      files.results['/a/one.apk'] = const InstallResult.failed(
        .versionDowngrade,
      );
      files.results['/a/two.apk'] = const InstallResult.failed(.olderSdk);
      fakeAsync((async) {
        unawaited(drops.takeFiles(['/a/one.apk', '/a/two.apk']));
        async.flushMicrotasks();
        drops.showFailures();
        final first = drops.notice;
        if (first is! AppFailed) {
          fail('The first app should have failed');
        }

        files.results.remove('/a/one.apk');
        drops.installAnyway(first);
        async.flushMicrotasks();
        expect(drops.notice, isA<AppInstalled>());

        async.elapse(const Duration(seconds: 10));
        expect(
          drops.notice,
          isA<AppFailed>().having((notice) => notice.app, 'app', 'two'),
        );

        drops.dismiss();
        drops.showFailures();
        expect(
          drops.notice,
          isA<AppFailed>().having((notice) => notice.app, 'app', 'two'),
        );
      });
    });

    test('Try anyway installs nothing when the file changed since', () async {
      files.results['/a/notes.apk'] = const InstallResult.failed(
        .versionDowngrade,
      );
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final failed = drops.notice;
      if (failed is! AppFailed) {
        fail('The install should have failed');
      }

      stamps['/a/notes.apk'] = 'rebuilt';
      drops.installAnyway(failed);
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
      expect(
        drops.notice,
        isA<AppFailed>().having(
          (notice) => notice.code,
          'code',
          'FILE_CHANGED',
        ),
      );
    });

    test('one file that can\'t go leaves the others to, and the line says '
        'both', () async {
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
        stampOf: (path) async => path,
      );

      await drops.takeFiles(['/a/gone.pdf', '/a/report.pdf']);
      await pumpEventQueue();

      expect(files.log, ['copy report.pdf']);
      expect(
        drops.notice,
        isA<FilesFailed>().having((notice) => notice.name, 'name', 'gone.pdf'),
      );
      drops.dismiss();
      expect(drops.notice, isA<FilesCopied>());
    });

    test('Open opens nothing once Ferret locked while the phone was '
        'asked', () async {
      files.launchable.add('com.example.notes');
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final installed = drops.notice;
      if (installed is! AppInstalled) {
        fail('The app should have installed');
      }

      final opening = drops.openApp(installed);
      drops
        ..setLocked(true)
        ..setLocked(false);
      await opening;

      expect(files.opened, isEmpty);
    });

    test('a drop turned away keeps the line with Open', () async {
      files.launchable.add('com.example.notes');
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final installed = drops.notice;
      if (installed is! AppInstalled) {
        fail('The app should have installed');
      }

      files.identityNow = null;
      await drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();

      expect(drops.notice, same(installed));
      drops.dismiss();
      expect(drops.notice, isA<FilesFailed>());
    });

    test('Open opens nothing on another phone at the same address', () async {
      files.launchable.add('com.example.notes');
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final installed = drops.notice;
      if (installed is! AppInstalled) {
        fail('The app should have installed');
      }

      files.identityNow = 'ANOTHER';
      await drops.openApp(installed);

      expect(files.opened, isEmpty);
      expect(drops.notice, same(installed));
    });

    test('an app opened while its line waits behind a copy doesn\'t come '
        'back', () async {
      files.launchable.add('com.example.notes');
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final installed = drops.notice;
      if (installed is! AppInstalled) {
        fail('The app should have installed');
      }

      final hold = Completer<void>();
      files.holdCopy = hold;
      await drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();
      expect(drops.notice, isA<FilesCopying>());

      await drops.openApp(installed);
      files.holdCopy = null;
      hold.complete();
      await pumpEventQueue();
      expect(drops.notice, isA<FilesCopied>());

      drops.dismiss();
      expect(drops.notice, isNull);
    });

    test('Open keeps the line when the phone doesn\'t open the app', () async {
      files.launchable.add('com.example.notes');
      files.failOpen = true;
      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      final installed = drops.notice;
      if (installed is! AppInstalled) {
        fail('The app should have installed');
      }

      await drops.openApp(installed);

      expect(drops.notice, same(installed));
    });

    test('a drop waiting behind another whose stage closes goes nowhere, '
        'not even its line', () async {
      final reading = Completer<void>();
      files.holdRead = reading;

      final first = drops.takeFiles(['/a/notes.apk']);
      final second = drops.takeFiles(['/a/Photos/']);
      await pumpEventQueue();
      drops.leave('pixel');
      files.holdRead = null;
      reading.complete();

      expect(await first, isFalse);
      expect(await second, isFalse);
      expect(drops.notice, isNull);
    });

    test('a stop while the files are measured holds', () async {
      final measuring = Completer<int>();
      drops.dispose();
      drops = StageDropsViewModel(
        way: () => way,
        files: () => files,
        deviceId: () => 'pixel',
        stageId: () => stage,
        isFolder: (path) => path.endsWith('/'),
        sizeOf: (_) => measuring.future,
        stampOf: (path) async => path,
      );

      await drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();
      drops.leave('pixel');
      measuring.complete(100);
      await pumpEventQueue();

      expect(files.log, isEmpty);
    });

    test('an app in several files is named after its base', () async {
      files.apps
        ..['/a/Notes-2.apk'] = const AppPackage(
          packageName: 'com.example.notes',
          label: 'Notes',
          versionCode: 2,
        )
        ..['/a/split_config.en.apk'] = const AppPackage(
          packageName: 'com.example.notes',
          versionCode: 2,
          split: 'config.en',
        );

      await drops.takeFiles(['/a/split_config.en.apk', '/a/Notes-2.apk']);
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<AppInstalled>().having((notice) => notice.app, 'app', 'Notes'),
      );
    });

    test('a failed Open keeps its line its full time', () {
      fakeAsync((async) {
        files.launchable.add('com.example.notes');
        files.failOpen = true;
        unawaited(drops.takeFiles(['/a/notes.apk']));
        async.flushMicrotasks();
        final installed = drops.notice;
        if (installed is! AppInstalled) {
          fail('The app should have installed');
        }

        async.elapse(const Duration(seconds: 9));
        unawaited(drops.openApp(installed));
        async.flushMicrotasks();
        async.elapse(const Duration(seconds: 5));

        expect(drops.notice, same(installed));
      });
    });

    test('locking lets go of a drop still reading its apps', () async {
      final reading = Completer<void>();
      files.holdRead = reading;

      final taking = drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      drops.setLocked(true);
      files.holdRead = null;
      reading.complete();

      expect(await taking, isFalse);
      await pumpEventQueue();
      expect(files.log, isEmpty);
    });

    test('locking stops what waits its turn; the one going ends', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;

      await drops.takeFiles(['/a/notes.apk', '/a/maps.apk', '/a/report.pdf']);
      await pumpEventQueue();
      drops.setLocked(true);
      files.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
    });

    test('locked, nothing is taken; unlocked, it is again', () async {
      drops.setLocked(true);
      expect(await drops.takeFiles(['/a/report.pdf']), isFalse);

      drops.setLocked(false);
      await drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();
      expect(files.log, ['copy report.pdf']);
    });

    test(
      'a job still getting ready when Ferret locks writes nothing',
      () async {
        final stamping = Completer<String>();
        drops.dispose();
        drops = StageDropsViewModel(
          way: () => way,
          files: () => files,
          deviceId: () => 'pixel',
          stageId: () => stage,
          isFolder: (path) => path.endsWith('/'),
          sizeOf: (_) async => 100,
          stampOf: (_) => stamping.future,
        );

        await drops.takeFiles(['/a/notes.apk']);
        await pumpEventQueue();
        drops.setLocked(true);
        stamping.complete('same');
        await pumpEventQueue();

        expect(files.log, isEmpty);
      },
    );

    test('a phone that is another one by the time its turn comes gets '
        'nothing', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;

      await drops.takeFiles(['/a/notes.apk', '/a/report.pdf']);
      await pumpEventQueue();
      files.identityNow = 'ANOTHER';
      files.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
      expect(drops.notice, isA<FilesFailed>());
    });

    test('a phone that won\'t say which it is gets nothing', () async {
      files.identityNow = null;

      await drops.takeFiles(['/a/notes.apk', '/a/report.pdf']);
      await pumpEventQueue();

      expect(files.log, isEmpty);
      expect(
        drops.notice,
        isA<FilesFailed>().having((notice) => notice.count, 'count', 2),
      );
    });

    test('which phone it is is asked when the drop is taken, not once an '
        'earlier drop is in', () async {
      final reading = Completer<void>();
      files.holdRead = reading;

      final first = drops.takeFiles(['/a/notes.apk']);
      final second = drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();
      files.identityNow = 'ANOTHER';
      files.holdRead = null;
      reading.complete();
      await Future.wait([first, second]);
      await pumpEventQueue();

      expect(files.log, isEmpty);
    });

    test('an app turned away by another phone counts as failed in its '
        'row', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;

      await drops.takeFiles(['/a/notes.apk', '/a/maps.apk']);
      await pumpEventQueue();
      files.identityNow = 'ANOTHER';
      files.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['install notes.apk']);
      expect(
        drops.notice,
        isA<AppsInstalled>().having(
          (notice) => (notice.installed, notice.failed),
          'counts',
          (1, 1),
        ),
      );
    });

    test('files turned away by another phone halfway say which, and the ones '
        'that went still show', () async {
      final hold = Completer<void>();
      files.holdCopy = hold;

      await drops.takeFiles(['/a/report.pdf', '/a/photo.jpg', '/a/song.mp3']);
      await pumpEventQueue();
      files.identityNow = 'ANOTHER';
      files.holdCopy = null;
      hold.complete();
      await pumpEventQueue();

      expect(files.log, ['copy report.pdf']);
      expect(
        drops.notice,
        isA<FilesFailed>().having(
          (notice) => (notice.name, notice.count),
          'unsent',
          ('photo.jpg', 2),
        ),
      );
      drops.dismiss();
      expect(drops.notice, isA<FilesCopied>());
    });

    test('locking takes a line about something going on away', () async {
      final hold = Completer<void>();
      files.holdCopy = hold;

      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      expect(drops.notice, isA<AppCopying>());

      drops.setLocked(true);
      expect(drops.notice, isNull);
      files.holdCopy = null;
      hold.complete();
    });

    test('a stage closed and opened again hears nothing from before', () async {
      final hold = Completer<void>();
      files.holdInstall = hold;
      files.launchable.add('com.example.notes');

      await drops.takeFiles(['/a/notes.apk']);
      await pumpEventQueue();
      drops.leave('pixel');
      files.holdInstall = null;
      hold.complete();
      await pumpEventQueue();

      expect(drops.notice, isNull);
    });

    test('leaving another stage keeps this one\'s line', () async {
      await drops.takeFiles(['/a/report.pdf']);
      await pumpEventQueue();

      drops.leave('tablet');

      expect(drops.noticeFor('pixel'), isA<FilesCopied>());
      expect(drops.noticeFor('tablet'), isNull);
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
              return FilesSend(progress.stream);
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
        isA<FilesSentWithDrop>().having((notice) => notice.app, 'app', isFalse),
      );
    });

    test('says so when Drop couldn\'t send', () async {
      await drops.takeFiles(['/a/report.pdf']);
      progress.add(const FilesSendFailed('offline'));
      await pumpEventQueue();

      expect(drops.notice, isA<FilesFailed>());
    });

    test('a send stopped in Activity takes its line away', () async {
      await drops.takeFiles(['/a/report.pdf']);
      progress.add(const FilesSending(0.5));
      await pumpEventQueue();
      progress.add(const FilesSendCancelled());
      await pumpEventQueue();

      expect(drops.notice, isNull);
    });

    test('an older send that answers late is let go', () async {
      final slow = Completer<FilesSend?>();
      final fast = StreamController<FilesSendProgress>();
      var calls = 0;
      drops.sendWithDrop = (paths, deviceId) {
        calls++;
        return switch (calls) {
          1 => slow.future,
          _ => Future.value(FilesSend(fast.stream)),
        };
      };

      unawaited(drops.takeFiles(['/a/first.pdf']));
      await drops.takeFiles(['/a/second.pdf']);
      final late = StreamController<FilesSendProgress>();
      slow.complete(FilesSend(late.stream));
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

    test('says what Drop sent, not what was asked', () async {
      await drops.takeFiles(['/a/report.pdf', '/a/gone.pdf']);
      progress.add(const FilesSent(names: ['report.pdf']));
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<FilesSentWithDrop>().having(
          (notice) => (notice.name, notice.count),
          'what',
          ('report.pdf', 1),
        ),
      );
    });

    test(
      'several files with an app: the count, then the app\'s hint',
      () async {
        await drops.takeFiles(['/a/report.pdf', '/a/notes.apk']);
        progress.add(const FilesSent(names: ['report.pdf', 'notes.apk']));
        await pumpEventQueue();

        expect(
          drops.notice,
          isA<FilesSentWithDrop>().having((notice) => notice.count, 'count', 2),
        );
        drops.dismiss();
        expect(
          drops.notice,
          isA<FilesSentWithDrop>()
              .having((notice) => notice.app, 'app', isTrue)
              .having((notice) => notice.name, 'name', 'notes.apk'),
        );
      },
    );

    test('a bundle gets no cable hint, since a cable wouldn\'t install it '
        'either', () async {
      await drops.takeFiles(['/a/game.xapk']);
      progress.add(const FilesSent(names: ['game.xapk']));
      await pumpEventQueue();

      expect(
        drops.notice,
        isA<FilesSentWithDrop>().having((notice) => notice.app, 'app', isFalse),
      );
    });

    test('a send that fails to start says it failed', () async {
      drops.sendWithDrop = (paths, deviceId) => Future.error(StateError('x'));

      await drops.takeFiles(['/a/report.pdf']);

      expect(drops.notice, isA<FilesFailed>());
    });

    test('closing another stage leaves this stage\'s send alone', () async {
      await drops.takeFiles(['/a/report.pdf']);
      drops.leave('tablet');
      progress.add(const FilesSent(names: ['report.pdf']));
      await pumpEventQueue();

      expect(drops.notice, isA<FilesSentWithDrop>());
    });

    test('locked, nothing goes out with Drop', () async {
      drops.setLocked(true);

      expect(await drops.takeFiles(['/a/report.pdf']), isFalse);
      expect(sent, isEmpty);
    });

    test('takes nothing where nothing can go', () async {
      way = .none;

      expect(await drops.takeFiles(['/a/report.pdf']), isFalse);
      expect(sent, isEmpty);
    });
  });
}
