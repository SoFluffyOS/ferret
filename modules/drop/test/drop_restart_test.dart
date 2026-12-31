import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drop/drop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:protocol/drop.dart';
import 'package:protocol/protocol.dart' hide Platform;

import 'support/files.dart';
import 'support/linked_devices.dart';
import 'support/stubborn_store.dart';

/// Ferret quits on either side in the middle of a folder, then goes on.
void main() {
  late Directory root;
  late Directory folder;
  late Directory notes;
  late Directory phoneInbox;
  late LinkedDevices link;
  final sentFiles = <int>{};

  /// Where the bytes of file 3 were taken up again.
  int? takenUpAt;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_drop_restart');
    notes = Directory(p.join(root.path, 'notes'));
    phoneInbox = Directory(p.join(root.path, 'phone'));
    folder = await Directory(
      p.join(root.path, 'sources', 'Photos'),
    ).create(recursive: true);
    for (var index = 0; index < 5; index++) {
      await randomFile(folder, '$index.jpg', 3000 + index);
    }

    sentFiles.clear();
  });

  tearDown(() => root.delete(recursive: true));

  void countChunks(String from, Object message) {
    if (message is Chunk) {
      sentFiles.add(message.fileIndex);
      if (message.fileIndex == 3) {
        takenUpAt ??= message.offset.toInt();
      }
    }
  }

  Future<void> startLink({ReceiveStoreFactory? phoneStore}) async {
    link = await LinkedDevices.start(
      laptopStore: folderStore(Directory(p.join(root.path, 'laptop'))),
      phoneStore: phoneStore ?? folderStore(phoneInbox),
      notes: notes,
    );
    link.onDeliver = countChunks;
  }

  Transfer? onPhone(String id) => link.phone.feature.registry[id];

  Transfer? onLaptop(String id) => link.laptop.feature.registry[id];

  Future<String> send() async {
    final transfer = await link.laptop.feature.sendFiles(
      link.phone.id,
      [folder.path],
    );
    if (transfer == null) {
      throw StateError('Nothing to send');
    }

    return transfer.id;
  }

  /// Sends the folder and drops the link on the second chunk of file 3,
  /// once the first three are saved.
  Future<String> sendUntilDropped() async {
    link.onDeliver = (from, message) {
      countChunks(from, message);
      if (message is Chunk &&
          message.fileIndex == 3 &&
          message.offset.toInt() == 1024) {
        link
          ..onDeliver = countChunks
          ..drop();
      }
    };
    final id = await send();
    await until(() => onPhone(id)?.isPaused ?? false);
    await until(() => onLaptop(id)?.isPaused ?? false);
    await until(() => onPhone(id)?.filesDone == 3);
    sentFiles.clear();
    takenUpAt = null;
    return id;
  }

  Future<void> untilDone(String id) async {
    await until(() => onLaptop(id)?.status == .done);
    await until(() => onPhone(id)?.status == .done);
  }

  Future<void> expectWholeFolder() async {
    final arrived = [
      for (final entry in phoneInbox.listSync(recursive: true))
        if (entry is File) p.relative(entry.path, from: phoneInbox.path),
    ]..sort();
    expect(arrived, [
      for (var index = 0; index < 5; index++) p.join('Photos', '$index.jpg'),
    ]);
    for (final path in arrived) {
      expect(
        await File(p.join(phoneInbox.path, path)).readAsBytes(),
        await File(p.join(folder.path, p.basename(path))).readAsBytes(),
      );
    }
  }

  List<String> notesOf(String device) {
    final kept = Directory(p.join(notes.path, device));
    if (!kept.existsSync()) {
      return const [];
    }

    return [for (final entry in kept.listSync()) entry.path];
  }

  test('the receiving side restarts', () async {
    await startLink();
    final id = await sendUntilDropped();

    await link.restartPhone();
    expect(onPhone(id)?.isPaused, isTrue);
    expect(onPhone(id)?.filesDone, 3);
    expect(onPhone(id)?.folderName, 'Photos');

    link.connect();
    await untilDone(id);
    expect(sentFiles, {3, 4});
    expect(takenUpAt, 1024);
    await expectWholeFolder();
  });

  test('the sending side restarts', () async {
    await startLink();
    final id = await sendUntilDropped();

    await link.restartLaptop();
    final paused = onLaptop(id);
    expect(paused?.isPaused, isTrue);
    expect(paused?.folderName, 'Photos');
    expect(paused != null && link.laptop.feature.canResume(paused), isTrue);

    link.connect();
    await untilDone(id);
    expect(sentFiles, {3, 4});
    expect(takenUpAt, 1024);
    await expectWholeFolder();
  });

  test('both sides restart, and nothing is noted once it is over', () async {
    await startLink();
    final id = await sendUntilDropped();
    expect(notesOf('laptop'), hasLength(1));
    expect(notesOf('phone'), hasLength(1));

    await link.restartLaptop();
    await link.restartPhone();
    link.connect();
    await untilDone(id);

    expect(sentFiles, {3, 4});
    await expectWholeFolder();
    await until(() => notesOf('laptop').isEmpty && notesOf('phone').isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  /// How many files the receiving side's notes on disk say were saved.
  int savedInNotes() =>
      Directory(p.join(notes.path, 'phone'))
          .listSync()
          .whereType<File>()
          .expand((file) => file.readAsLinesSync())
          .where((line) => line.startsWith('{"saved":'))
          .length;

  /// Runs [crash] with file 3 half there, once the first three are saved.
  Future<String> sendUntilCrash(Future<void> Function() crash) async {
    link.onDeliver = (from, message) {
      countChunks(from, message);
      if (message is Chunk &&
          message.fileIndex == 3 &&
          message.offset.toInt() == 1024) {
        link.onDeliver = countChunks;
        link.laptop.session?.stalled = true;
      }
    };
    final id = await send();
    await until(() => link.laptop.session?.stalled ?? false);
    await until(() => onPhone(id)?.filesDone == 3);
    // A file saved but not noted yet when Ferret crashes arrives twice.
    await until(() => savedInNotes() == 3);
    await crash();
    sentFiles.clear();
    takenUpAt = null;
    return id;
  }

  test('the receiving side crashes', () async {
    await startLink();
    final id = await sendUntilCrash(() => link.crashPhone());
    expect(onPhone(id)?.isPaused, isTrue);

    link.connect();
    await untilDone(id);
    expect(sentFiles, isNot(contains(0)));
    expect(sentFiles, contains(4));
    await expectWholeFolder();
  });

  test('the sending side crashes', () async {
    await startLink();
    final id = await sendUntilCrash(() => link.crashLaptop());
    expect(onLaptop(id)?.isPaused, isTrue);

    link.connect();
    await untilDone(id);
    expect(sentFiles, isNot(contains(0)));
    expect(sentFiles, contains(4));
    await expectWholeFolder();
  });

  File halfWritten() => File(
    p.join(phoneInbox.path, '.ferret-partial', partFiles(phoneInbox).single),
  );

  test('bytes lost in a crash are asked for again, from the last one that '
      'is there', () async {
    await startLink();
    final id = await sendUntilDropped();
    await link.phone.feature.stop();
    halfWritten().writeAsBytesSync(
      halfWritten().readAsBytesSync().sublist(0, 500),
    );

    await link.crashPhone();
    link.connect();
    await untilDone(id);

    expect(takenUpAt, 500);
    expect(sentFiles, {3, 4});
    await expectWholeFolder();
  });

  test('a half-written file damaged in a crash is caught, and only that '
      'one is sent whole', () async {
    await startLink();
    final id = await sendUntilDropped();
    await link.phone.feature.stop();
    final length = halfWritten().lengthSync();
    halfWritten().writeAsBytesSync(List.filled(length, 0));

    await link.crashPhone();
    link.connect();
    await until(() => onLaptop(id)?.failure == .checksum);
    await until(() => onPhone(id)?.failure == .checksum);
    expect(onLaptop(id)?.stoppedAt?.name, '3.jpg');

    sentFiles.clear();
    takenUpAt = null;
    await link.laptop.feature.retry(id);
    await untilDone(id);
    expect(takenUpAt, 0);
    expect(sentFiles.difference({3, 4}), isEmpty);
    await expectWholeFolder();
  });

  test('without its notes the receiver takes everything again, apart from '
      'the first try', () async {
    await startLink();
    final id = await sendUntilDropped();
    await link.phone.feature.stop();
    for (final path in notesOf('phone')) {
      File(path).writeAsBytesSync(List.filled(200, 0));
    }

    await link.crashPhone();
    expect(onPhone(id), isNull);
    link.connect();
    await untilDone(id);

    expect(sentFiles, {0, 1, 2, 3, 4});
    expect(onPhone(id)?.folderName, 'Photos (2)');
  });

  test('left open for a week, it lets go as well', () async {
    await startLink();
    final id = await sendUntilDropped();
    await link.laptop.feature.sweep();
    await link.phone.feature.sweep();
    expect(onLaptop(id), isNotNull);
    expect(partFiles(phoneInbox), hasLength(1));

    final later = DateTime.now().add(const Duration(days: 8));
    await link.laptop.feature.sweep(now: later);
    await link.phone.feature.sweep(now: later);

    expect(onLaptop(id), isNull);
    expect(onPhone(id), isNull);
    expect(notesOf('laptop'), isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
    expect(File(p.join(phoneInbox.path, 'Photos', '0.jpg')).existsSync(), true);
  });

  test('old parts nobody knows of go when files arrive', () async {
    await startLink();
    final parts = await Directory(
      p.join(phoneInbox.path, '.ferret-partial'),
    ).create(recursive: true);
    final orphan = File(p.join(parts.path, 'gone-0.part'))
      ..writeAsStringSync('x')
      ..setLastModifiedSync(
        DateTime.now().subtract(const Duration(days: 8)),
      );
    final recent = File(p.join(parts.path, 'recent-0.part'))
      ..writeAsStringSync('x');

    final id = await send();
    await untilDone(id);

    await until(() => !orphan.existsSync());
    expect(recent.existsSync(), isTrue);
  });

  test(
    'no clean-up ever touches a file that is not a half-written one',
    () async {
      await startLink();
      final long = DateTime.now().subtract(const Duration(days: 30));
      final mine = <File>[];
      Future<void> keep(String path) async {
        final file = File(p.join(phoneInbox.path, path));
        await file.parent.create(recursive: true);
        file
          ..writeAsStringSync('mine')
          ..setLastModifiedSync(long);
        mine.add(file);
      }

      await keep('report.pdf');
      await keep('Photos/0.jpg');
      await keep('movie-1.part');
      await keep('.ferret-partial/notes.txt');
      await keep('.ferret-partial/my film.part');
      final sources = [
        for (final entry in folder.listSync())
          if (entry is File) entry,
      ];

      // The folder is taken, so it lands in "Photos (2)".
      for (final cleanUp in <Future<void> Function(String id)>[
        (id) => link.phone.feature.cancel(id),
        (id) => link.laptop.feature.cancel(id),
        (_) => link.phone.feature.forgetAll(),
        (_) => link.phone.feature.onPairedDevices(const {}),
        (_) async {
          final later = DateTime.now().add(const Duration(days: 8));
          await link.laptop.feature.sweep(now: later);
          await link.phone.feature.sweep(now: later);
        },
      ]) {
        final id = await sendUntilDropped();
        final arrived = [
          for (final file in onPhone(id)?.files ?? const <TransferFile>[])
            if (file.location case final path?) File(path),
        ];
        expect(arrived, hasLength(3));

        await cleanUp(id);
        expect([
          for (final file in [...mine, ...sources, ...arrived])
            if (!file.existsSync()) file.path,
        ], isEmpty);
        await link.laptop.feature.forgetAll();
        await link.phone.feature.forgetAll();
        link.connect();
      }
    },
  );

  test('what went wrong is still known, and Resume goes on', () async {
    await startLink(
      phoneStore: (_) => StubbornStore(() async => phoneInbox.path, failsAt: 2),
    );
    final id = await send();
    await until(() => onLaptop(id)?.status == .failed);
    await until(() => onPhone(id)?.status == .failed);
    await until(() => (onPhone(id)?.filesDone ?? 0) >= 2);

    await link.restartLaptop();
    await link.restartPhone();
    for (final side in [link.laptop, link.phone]) {
      final failed = side.feature.registry[id];
      expect(failed?.failure, TransferFailure.storage);
      expect(failed?.stoppedAt?.name, '2.jpg');
      expect(failed != null && side.feature.canResume(failed), isTrue);
    }

    // It waits for a yes rather than failing over and over by itself. The
    // store fails once more, being new as well.
    link.connect();
    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await until(() => onLaptop(id)?.status == .failed);
    await link.laptop.feature.retry(id);
    await untilDone(id);
    expect(sentFiles, isNot(contains(0)));
    expect(sentFiles, isNot(contains(1)));
    await expectWholeFolder();
  });

  test('a file edited while Ferret was closed arrives as it is now', () async {
    await startLink();
    final id = await sendUntilDropped();

    await link.restartLaptop();
    File(p.join(folder.path, '3.jpg')).writeAsBytesSync(List.filled(4000, 7));
    link.connect();
    await untilDone(id);

    expect(sentFiles, {3, 4});
    await expectWholeFolder();
  });

  test('the receiver still hears of an edited file when the sender crashes '
      'as it tells', () async {
    await startLink();
    final id = await sendUntilDropped();
    File(p.join(folder.path, '3.jpg')).writeAsBytesSync(List.filled(6000, 7));
    link.onDeliver = (from, message) {
      if (message is TransferOffer && message.files[3].size.toInt() == 6000) {
        link
          ..onDeliver = countChunks
          ..drop();
      }
    };
    link.connect();
    await until(() => onLaptop(id)?.files[3].size == 6000);
    await until(() => onLaptop(id)?.isPaused ?? false);
    await link.restartLaptop();

    link.connect();
    await link.phone.feature.retry(id);
    await untilDone(id);
    await expectWholeFolder();
  });

  test(
    'everything arrived but the sender never heard: no second copy',
    () async {
      await startLink();
      link.onDeliver = (from, message) {
        if (message is TransferComplete) {
          link
            ..onDeliver = countChunks
            ..drop();
        }
      };
      final id = await send();
      await until(() => onPhone(id)?.status == .done);
      await until(() => onLaptop(id)?.isPaused ?? false);

      await link.restartPhone();
      expect(link.phone.feature.transfers, isEmpty);
      link.connect();
      await until(() => onLaptop(id)?.status == .done);

      expect(sentFiles, isEmpty);
      await expectWholeFolder();
      await until(() => notesOf('phone').isEmpty);
    },
  );

  test('cancelled while the sender was away stays cancelled', () async {
    await startLink();
    final id = await sendUntilDropped();
    await link.phone.feature.cancel(id);

    await link.restartPhone();
    link.connect();
    await until(() => onLaptop(id)?.failure == .declined);

    expect(sentFiles, isEmpty);
    expect(link.phone.feature.transfers, isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('taken off the list, it stays off until it goes on', () async {
    await startLink();
    final id = await sendUntilDropped();
    link.phone.feature.clearFinished();

    await link.restartPhone();
    expect(link.phone.feature.transfers, isEmpty);

    link.connect();
    await untilDone(id);
    expect(sentFiles, {3, 4});
    await expectWholeFolder();
  });

  test('cleared in Activity it stays away after a restart, unless that is '
      'undone or it goes on', () async {
    await startLink(
      phoneStore: (_) => StubbornStore(() async => phoneInbox.path, failsAt: 2),
    );
    final id = await send();
    await until(() => onPhone(id)?.status == .failed);
    await until(() => onLaptop(id)?.status == .failed);
    link.phone.feature.setHidden(id, isHidden: true);
    link.laptop.feature
      ..setHidden(id, isHidden: true)
      ..setHidden(id, isHidden: false);

    await link.restartPhone();
    await link.restartLaptop();
    expect(onPhone(id), isNull);
    expect(onLaptop(id), isNotNull);

    // The new store fails once more, which is news.
    link.connect();
    await link.laptop.feature.retry(id);
    await until(() => onPhone(id)?.status == .failed);
    await link.restartPhone();
    expect(onPhone(id)?.failure, TransferFailure.storage);
  });

  test('after a week it is forgotten, with its half-written file', () async {
    await startLink();
    final id = await sendUntilDropped();
    expect(partFiles(phoneInbox), hasLength(1));
    link.drop();
    await link.laptop.feature.stop();
    await link.phone.feature.stop();
    final longAgo = DateTime.now().subtract(const Duration(days: 8));
    for (final path in [...notesOf('laptop'), ...notesOf('phone')]) {
      File(path).setLastModifiedSync(longAgo);
    }

    await startLink();

    expect(onLaptop(id), isNull);
    expect(onPhone(id), isNull);
    expect(notesOf('laptop'), isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
    expect(File(p.join(phoneInbox.path, 'Photos', '0.jpg')).existsSync(), true);
  });

  test('a device that is no longer paired leaves nothing behind', () async {
    await startLink();
    await sendUntilDropped();

    await link.laptop.feature.onPairedDevices(const {});
    await link.phone.feature.onPairedDevices(const {});

    expect(notesOf('laptop'), isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('starting over forgets unfinished transfers', () async {
    await startLink();
    await sendUntilDropped();

    await link.phone.feature.forgetAll();

    expect(link.phone.feature.transfers, isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('unpairing in the middle leaves nothing behind either', () async {
    await startLink();
    Future<void>? forgotten;
    link.onDeliver = (from, message) {
      if (message is Chunk && message.fileIndex == 3) {
        forgotten ??= Future.wait([
          link.laptop.feature.onPairedDevices(const {}),
          link.phone.feature.onPairedDevices(const {}),
        ]).then((_) => link.drop());
      }
    };
    final id = await send();
    await until(() => forgotten != null);
    await forgotten;
    await link.restartLaptop();
    await link.restartPhone();

    expect(onLaptop(id), isNull);
    expect(onPhone(id), isNull);
    expect(notesOf('laptop'), isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('starting over in the middle forgets it too', () async {
    await startLink();
    Future<void>? forgotten;
    link.onDeliver = (from, message) {
      if (message is Chunk && message.fileIndex == 3) {
        forgotten ??= link.phone.feature.forgetAll();
      }
    };
    await send();
    await until(() => forgotten != null);
    await forgotten;
    link.drop();

    expect(link.phone.feature.transfers, isEmpty);
    expect(notesOf('phone'), isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('a receive folder out of reach at start is waited for', () async {
    var isThere = true;
    await startLink(
      phoneStore: (_) => FolderReceiveStore(() async {
        if (!isThere) {
          throw const FileSystemException('Not there');
        }

        return phoneInbox.path;
      }),
    );
    final id = await sendUntilDropped();

    isThere = false;
    await link.restartPhone();
    expect(onPhone(id), isNull);
    expect(notesOf('phone'), hasLength(1));

    link.connect();
    await until(() => onLaptop(id)?.failure == .storage);
    expect(notesOf('phone'), hasLength(1));

    isThere = true;
    await link.laptop.feature.retry(id);
    await untilDone(id);
    expect(sentFiles, {3, 4});
    expect(takenUpAt, 1024);
    await expectWholeFolder();
  });

  group('while the receive folder is out of reach', () {
    late String id;

    setUp(() async {
      var isThere = true;
      await startLink(
        phoneStore: (_) => FolderReceiveStore(() async {
          if (!isThere) {
            throw const FileSystemException('Not there');
          }

          return phoneInbox.path;
        }),
      );
      id = await sendUntilDropped();
      isThere = false;
      await link.restartPhone();
      expect(notesOf('phone'), hasLength(1));
    });

    test('its notes still go after a week', () async {
      await link.phone.feature.sweep();
      expect(notesOf('phone'), hasLength(1));

      await link.phone.feature.sweep(
        now: DateTime.now().add(const Duration(days: 8)),
      );
      expect(notesOf('phone'), isEmpty);
    });

    test('the sender can still cancel', () async {
      link.connect();
      await link.laptop.feature.cancel(id);
      await until(() => notesOf('phone').isEmpty);
    });

    test('unpairing still forgets it', () async {
      await link.phone.feature.onPairedDevices(const {});
      expect(notesOf('phone'), isEmpty);
    });
  });

  test('unpaired while the receive folder is made ready, nothing is '
      'noted', () async {
    final asked = Completer<void>();
    final ready = Completer<void>();
    await startLink(
      phoneStore: (_) => FolderReceiveStore(() async {
        if (!asked.isCompleted) {
          asked.complete();
        }

        await ready.future;
        return phoneInbox.path;
      }),
    );
    final id = await send();
    await asked.future;
    await link.phone.feature.onPairedDevices(const {});
    ready.complete();
    await until(() => onLaptop(id)?.failure == .declined);

    expect(notesOf('phone'), isEmpty);
    expect(link.phone.feature.transfers, isEmpty);
  });

  test('offered again while it is let go of, it waits for that', () async {
    final mayDelete = Completer<void>();
    await startLink(
      phoneStore: (_) => SlowDeleteStore(
        () async => phoneInbox.path,
        mayDelete: mayDelete.future,
      ),
    );
    final id = await sendUntilDropped();
    final swept = link.phone.feature.sweep(
      now: DateTime.now().add(const Duration(days: 8)),
    );
    link.connect();
    await link.laptop.feature.retry(id);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(sentFiles, isEmpty);

    mayDelete.complete();
    await swept;
    await untilDone(id);
    expect(sentFiles, {0, 1, 2, 3, 4});
  });

  test(
    'when the sender cannot forget it, the receiver is not told to',
    () async {
      await startLink();
      final kept = p.join(notes.path, 'laptop');
      addTearDown(() => Process.runSync('chmod', ['755', kept]));
      var hasTold = false;
      link.onDeliver = (from, message) {
        if (message is FileComplete && message.fileIndex == 4) {
          Process.runSync('chmod', ['555', kept]);
        }

        hasTold = hasTold || message is TransferComplete;
      };
      final id = await send();
      await untilDone(id);

      expect(hasTold, isFalse);
      expect(notesOf('phone'), hasLength(1));
      await expectWholeFolder();
    },
    skip: Platform.isWindows,
  );

  test('the half-written file is found after the receive folder was '
      'changed', () async {
    var inbox = phoneInbox;
    await startLink(
      phoneStore: (_) => FolderReceiveStore(() async => inbox.path),
    );
    final id = await sendUntilDropped();

    inbox = Directory(p.join(root.path, 'elsewhere'));
    await link.restartPhone();
    link.connect();
    await untilDone(id);

    expect(takenUpAt, 1024);
    expect(partFiles(phoneInbox), isEmpty);
    expect(
      File(p.join(inbox.path, 'Photos', '3.jpg')).readAsBytesSync(),
      File(p.join(folder.path, '3.jpg')).readAsBytesSync(),
    );
  });

  test('taken off both lists, it still goes on after a restart', () async {
    await startLink();
    final id = await sendUntilDropped();
    for (final device in [link.phone, link.laptop]) {
      device.feature
        ..setHidden(id, isHidden: true)
        ..clearFinished();
    }

    await link.restartPhone();
    await link.restartLaptop();
    expect(onPhone(id), isNull);
    expect(onLaptop(id), isNull);

    link.connect();
    await untilDone(id);
    expect(sentFiles, {3, 4});
    await expectWholeFolder();
  });

  test('the sender can cancel what the receiver took off its list', () async {
    await startLink(
      phoneStore: (_) => FullDiskStore(() async => phoneInbox.path, fullAt: 3),
    );
    final id = await send();
    await until(() => onPhone(id)?.status == .failed);
    await until(() => onLaptop(id)?.status == .failed);
    link.phone.feature.setHidden(id, isHidden: true);
    await link.restartPhone();
    expect(onPhone(id), isNull);
    expect(notesOf('phone'), hasLength(1));

    link.connect();
    await link.laptop.feature.cancel(id);
    await until(() => notesOf('phone').isEmpty);
  });

  test(
    'an offer that comes before the notes are read waits for them',
    () async {
      await startLink();
      final sent = link.laptop.session?.sent;
      await sendUntilDropped();
      final offer = sent?.whereType<TransferOffer>().first;
      await link.phone.feature.stop();

      final readable = Completer<void>();
      final phone = DropFeature(
        store: folderStore(phoneInbox),
        notesFolder: () async {
          await readable.future;
          return Directory(p.join(notes.path, 'phone'));
        },
      );
      final started = phone.start(link.phone);
      final session = LinkedSession(link, from: link.phone, to: link.laptop);
      phone.onSessionOpened(session);
      var hasAnswered = false;
      final answer = phone
          .onEnvelope(
            session,
            Envelope(
              feature: DropFeature.featureId,
              type: offer?.payloadType,
              payload: offer?.toPayload(),
            ),
          )
          .whenComplete(() => hasAnswered = true);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(hasAnswered, isFalse);

      readable.complete();
      await started;
      expect(
        await answer,
        isA<TransferAnswer>()
            .having((answer) => answer.accepted, 'accepted', isTrue)
            .having((answer) => answer.fileIndex, 'fileIndex', 3),
      );
      await phone.stop();
    },
  );

  test('an offer whose link broke before the notes were read is '
      'ignored', () async {
    await startLink();
    final sent = link.laptop.session?.sent;
    final id = await sendUntilDropped();
    final offer = sent?.whereType<TransferOffer>().first;
    await link.phone.feature.stop();

    final readable = Completer<void>();
    final phone = DropFeature(
      store: folderStore(phoneInbox),
      notesFolder: () async {
        await readable.future;
        return Directory(p.join(notes.path, 'phone'));
      },
    );
    final started = phone.start(link.phone);
    final session = LinkedSession(link, from: link.phone, to: link.laptop);
    final answer = phone.onEnvelope(
      session,
      Envelope(
        feature: DropFeature.featureId,
        type: offer?.payloadType,
        payload: offer?.toPayload(),
      ),
    );
    session.cut();
    phone.onSessionClosed(session);
    readable.complete();
    await started;

    expect(await answer, isNull);
    expect(phone.registry[id]?.isPaused, isTrue);
    await phone.stop();
  });

  test('a cancel that got lost on the way is not forgotten', () async {
    await startLink();
    final id = await sendUntilDropped();
    link.connect();
    link.phone.session?.closedByTest = true;
    await link.phone.feature.cancel(id);

    await link.restartPhone();
    await link.restartLaptop();
    link.connect();
    await until(() => onLaptop(id)?.failure == .declined);

    expect(link.phone.feature.transfers, isEmpty);
    expect(partFiles(phoneInbox), isEmpty);
  });

  test('cancelled while a file is put in place, no empty file stays', () async {
    final synced = Completer<void>();
    final cancelled = Completer<void>();
    await startLink(
      phoneStore: (_) => PausingStore(
        () async => phoneInbox.path,
        pausesAt: 1,
        onSynced: () {
          synced.complete();
          return cancelled.future;
        },
      ),
    );
    final id = await send();
    await synced.future;
    // Another transfer's file keeps the parts folder there.
    final other = File(
      p.join(phoneInbox.path, '.ferret-partial', 'other-0.part'),
    )..writeAsStringSync('x');
    await link.phone.feature.cancel(id);
    await until(() => onLaptop(id)?.status == .cancelled);
    // Quitting waits for files being put in place.
    var hasQuit = false;
    final quitting = link.phone.feature.stop().then((_) => hasQuit = true);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(hasQuit, isFalse);
    cancelled.complete();
    await quitting;

    expect(partFiles(phoneInbox), [p.basename(other.path)]);
    expect(
      File(p.join(phoneInbox.path, 'Photos', '1.jpg')).existsSync(),
      isFalse,
    );
  });

  test('the sender forgets it before the receiver may', () async {
    await startLink();
    List<String>? notedThen;
    link.onDeliver = (from, message) {
      if (message is TransferComplete) {
        notedThen = notesOf('laptop');
      }
    };
    final id = await send();
    await untilDone(id);

    expect(notedThen, isEmpty);
  });

  test('text is never noted', () async {
    await startLink();
    final sent = link.laptop.feature.sendText(link.phone.id, 'a secret');
    await until(() => onLaptop(sent.id)?.status == .done);

    expect(notesOf('laptop'), isEmpty);
    expect(notesOf('phone'), isEmpty);
  });

  group('the notes', () {
    test('a line cut off by a crash is ignored', () async {
      final journal = TransferJournal(() async => notes);
      final record = journal.start('in-a', {'first': 1})..add({'second': 2});
      await record.flushed;
      final file = File(p.join(notes.path, 'in-a.jsonl'));
      file.writeAsStringSync('{"third": ', mode: FileMode.append);

      final [saved] = await journal.load('in-');
      expect(saved.id, 'a');
      expect(saved.lines, [
        {'first': 1},
        {'second': 2},
      ]);
      expect(await journal.load('out-'), isEmpty);

      // What comes after the cut isn't lost to it.
      saved.record.add({'fourth': 4});
      await saved.record.flushed;
      final [again] = await journal.load('in-');
      expect(again.lines, [
        {'first': 1},
        {'second': 2},
        {'fourth': 4},
      ]);
    });

    test(
      'they go away when a line that matters cannot be written',
      () async {
        final journal = TransferJournal(() async => notes);
        final record = journal.start('in-a', {'first': 1});
        await record.flushed;
        final path = p.join(notes.path, 'in-a.jsonl');
        Process.runSync('chmod', ['444', path]);

        record.add({'progress': 1});
        await record.flushed;
        expect(File(path).existsSync(), isTrue);

        await record.require(IncomingNotes.saving(0));
        expect(File(path).existsSync(), isFalse);
      },
      skip: Platform.isWindows,
    );

    test('a cut inside a character spoils only its line', () async {
      final journal = TransferJournal(() async => notes);
      final record = journal.start('in-a', {'first': 1});
      await record.flushed;
      File(p.join(notes.path, 'in-a.jsonl')).writeAsBytesSync(
        [...utf8.encode('{"name": "caf'), 0xc3],
        mode: FileMode.append,
      );

      final [saved] = await journal.load('in-');
      expect(saved.lines, [
        {'first': 1},
      ]);
    });

    test(
      'a line that could not be written goes along with the next',
      () async {
        final journal = TransferJournal(() async => notes);
        final record = journal.start('in-a', {'first': 1});
        await record.flushed;
        final path = p.join(notes.path, 'in-a.jsonl');
        Process.runSync('chmod', ['444', path]);
        record.add({'second': 2});
        await record.flushed;
        Process.runSync('chmod', ['644', path]);
        record.add({'third': 3});
        await record.flushed;

        final [saved] = await journal.load('in-');
        expect(saved.lines, [
          {'first': 1},
          {'second': 2},
          {'third': 3},
        ]);
      },
      skip: Platform.isWindows,
    );

    test(
      'nothing goes ahead when they can neither be written nor go away',
      () async {
        final journal = TransferJournal(() async => notes);
        final record = journal.start('in-a', {'first': 1});
        await record.flushed;
        final path = p.join(notes.path, 'in-a.jsonl');
        Process.runSync('chmod', ['444', path]);
        Process.runSync('chmod', ['555', notes.path]);
        addTearDown(() => Process.runSync('chmod', ['755', notes.path]));

        final saving = IncomingNotes.saving(0);
        await expectLater(record.require(saving), throwsException);
        await expectLater(record.require(saving), throwsException);
      },
      skip: Platform.isWindows,
    );

    test('notes that make no sense are thrown away at start', () async {
      for (final device in ['laptop', 'phone']) {
        final folder = await Directory(
          p.join(notes.path, device),
        ).create(recursive: true);
        for (final name in ['in-x', 'out-x']) {
          File(p.join(folder.path, '$name.jsonl'))
              .writeAsStringSync('{"device": 7}\n');
        }
      }

      await startLink();

      expect(link.laptop.feature.transfers, isEmpty);
      expect(notesOf('laptop'), isEmpty);
      expect(notesOf('phone'), isEmpty);
    });
  });
}
