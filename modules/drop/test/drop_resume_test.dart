import 'dart:io';

import 'package:drop/drop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:protocol/drop.dart';

import 'support/files.dart';
import 'support/linked_devices.dart';
import 'support/stubborn_store.dart';

/// A folder that fails in the middle, then goes on where it stopped.
void main() {
  late Directory root;
  late Directory folder;
  late Directory phoneInbox;
  late LinkedDevices link;

  /// The files whose bytes were sent since it was last cleared.
  final sentFiles = <int>{};

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_drop_resume');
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
    }
  }

  Future<void> startLink({ReceiveStoreFactory? phoneStore}) async {
    link = await LinkedDevices.start(
      laptopStore: folderStore(Directory(p.join(root.path, 'laptop'))),
      phoneStore: phoneStore ?? folderStore(phoneInbox),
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

  Future<void> untilFailed(String id, TransferFailure failure) async {
    await until(() => onLaptop(id)?.status == .failed);
    await until(() => onPhone(id)?.status == .failed);
    expect(onLaptop(id)?.failure, failure);
    expect(onPhone(id)?.failure, failure);
  }

  /// Both sides say [count] files arrived. The sender hears it a moment
  /// after the receiver saved them.
  Future<void> untilSaved(String id, int count) async {
    await until(() => onPhone(id)?.filesDone == count);
    await until(() => onLaptop(id)?.filesDone == count);
  }

  Future<void> untilDone(String id) async {
    await until(() => onLaptop(id)?.status == .done);
    await until(() => onPhone(id)?.status == .done);
  }

  /// Everything arrived in the one folder the first try made.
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

  test('a file that could not be read for a moment', () async {
    await startLink();
    final file = File(p.join(folder.path, '2.jpg'));
    final id = await send();
    final away = file.renameSync('${file.path}.away');
    await untilFailed(id, .sourceChanged);
    await untilSaved(id, 2);
    for (final side in [link.laptop, link.phone]) {
      final failed = side.feature.registry[id];
      expect(failed?.stoppedAt?.name, '2.jpg');
      expect(failed != null && side.feature.canResume(failed), isTrue);
    }

    away.renameSync(file.path);
    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await untilDone(id);

    expect(sentFiles, {2, 3, 4});
    expect(onLaptop(id)?.stoppedAt, isNull);
    await expectWholeFolder();
  });

  test('stopped at its first file, it starts over and says so', () async {
    await startLink();
    final file = File(p.join(folder.path, '0.jpg'));
    final id = await send();
    file.renameSync('${file.path}.away');
    await untilFailed(id, .sourceChanged);

    for (final side in [link.laptop, link.phone]) {
      final failed = side.feature.registry[id];
      if (failed == null) {
        fail('A side forgot the transfer');
      }

      expect(failed.filesDone, 0);
      expect(failed.stoppedAt?.name, '0.jpg');
      expect(side.feature.canRetry(failed), isTrue);
      expect(side.feature.canResume(failed), isFalse);
    }
  });

  test('a full disk while a file is written names it on both sides', () async {
    await startLink(
      phoneStore: (_) => FullDiskStore(() async => phoneInbox.path, fullAt: 3),
    );
    final id = await send();
    await untilFailed(id, .storage);
    await untilSaved(id, 3);

    expect(onLaptop(id)?.stoppedAt?.name, '3.jpg');
    expect(onPhone(id)?.stoppedAt?.name, '3.jpg');
  });

  test('a file edited meanwhile arrives as it is now', () async {
    await startLink();
    final file = File(p.join(folder.path, '2.jpg'));
    final id = await send();
    file.writeAsBytesSync(List.filled(5000, 7));
    await untilFailed(id, .sourceChanged);

    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await untilDone(id);

    expect(sentFiles, {2, 3, 4});
    expect(onLaptop(id)?.files[2].size, 5000);
    expect(onPhone(id)?.files[2].size, 5000);
    await expectWholeFolder();
  });

  test('the receiving device can take it up again as well', () async {
    await startLink();
    final file = File(p.join(folder.path, '2.jpg'));
    final id = await send();
    file.writeAsBytesSync(List.filled(5000, 7));
    await untilFailed(id, .sourceChanged);

    final failed = onPhone(id);
    if (failed == null) {
      fail('The phone forgot the transfer');
    }

    expect(link.phone.feature.canRetry(failed), isTrue);
    sentFiles.clear();
    await link.phone.feature.retry(id);
    await untilDone(id);

    expect(sentFiles, {2, 3, 4});
    await expectWholeFolder();
  });

  test('a file that is still missing stops it at the same place', () async {
    await startLink();
    final file = File(p.join(folder.path, '2.jpg'));
    final id = await send();
    final away = file.renameSync('${file.path}.away');
    await untilFailed(id, .sourceChanged);

    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await until(() => onLaptop(id)?.status == .failed);
    expect(onLaptop(id)?.failure, TransferFailure.sourceChanged);
    expect(sentFiles, isEmpty);

    away.renameSync(file.path);
    await link.laptop.feature.retry(id);
    await untilDone(id);
    await expectWholeFolder();
  });

  test('files saved after the one that failed are not sent twice', () async {
    final third = File(p.join(phoneInbox.path, 'Photos', '3.jpg'));
    await startLink(
      phoneStore: (_) => StubbornStore(
        () async => phoneInbox.path,
        failsAt: 1,
        before: () => until(() => third.existsSync() && third.lengthSync() > 0),
      ),
    );
    final id = await send();
    await untilFailed(id, .storage);
    expect(onLaptop(id)?.stoppedAt?.name, '1.jpg');
    expect(onPhone(id)?.stoppedAt?.name, '1.jpg');
    await until(() => onPhone(id)?.files[3].location != null);
    final arrived = {
      for (final (index, file) in (onPhone(id)?.files ?? const []).indexed)
        if (file.location != null) index,
    };
    expect(arrived, containsAll([0, 2, 3]));

    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await untilDone(id);

    expect(sentFiles.intersection(arrived), isEmpty);
    await expectWholeFolder();
  });

  test('a file that arrived damaged is sent again, the rest is not', () async {
    await startLink();
    link.onDeliver = (from, message) {
      countChunks(from, message);
      if (message is Chunk && message.fileIndex == 2) {
        link.onDeliver = countChunks;
        message.data = [...message.data]..[0] ^= 0xff;
      }
    };
    final id = await send();
    await untilFailed(id, .checksum);

    sentFiles.clear();
    await link.laptop.feature.retry(id);
    await untilDone(id);

    expect(sentFiles, containsAll([2]));
    expect(sentFiles, isNot(contains(0)));
    expect(sentFiles, isNot(contains(1)));
    await expectWholeFolder();
  });

  test('an offer with other files under the same id is refused', () async {
    await startLink();
    final file = File(p.join(folder.path, '2.jpg'));
    final id = await send();
    file.renameSync('${file.path}.away');
    await untilFailed(id, .sourceChanged);

    final answer = await link.laptop.session?.call(
      DropFeature.featureId,
      TransferOffer(
        transferId: id,
        files: [FileInfo(name: 'other.jpg')],
      ),
      TransferAnswer.new,
    );

    expect(answer?.accepted, isFalse);
    expect(answer?.reason, DeclineReason.DECLINE_REASON_INVALID);
  });
}
