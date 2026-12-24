import 'dart:io';

import 'package:drop/drop.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:protocol/drop.dart' show Chunk;

import 'support/files.dart';
import 'support/linked_devices.dart';

class _FakeEngine implements FerretEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Deletes [folder], again if an offer cancelled right away still made a
/// folder in it meanwhile.
Future<void> _deleteOnceQuiet(Directory folder) async {
  for (var attempt = 0; attempt < 20; attempt++) {
    try {
      await folder.delete(recursive: true);
      return;
    } on FileSystemException {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  await folder.delete(recursive: true);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;
  late LinkedDevices link;
  late DropFeatureUi ui;
  late File source;
  final context = FeatureContext(
    engine: _FakeEngine(),
    navigatorKey: GlobalKey<NavigatorState>(),
    notifier: _FakeNotifier(),
  );

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_drop_dropped');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => root.path,
        );
    link = await LinkedDevices.start(
      laptopStore: folderStore(Directory(p.join(root.path, 'laptop'))),
      phoneStore: folderStore(Directory(p.join(root.path, 'phone'))),
    );
    ui = DropFeatureUi(
      feature: link.laptop.feature,
      copies: DropCopies(root: root, supported: true),
    );
    source = await randomFile(root, 'photo.jpg', 2048);
  });

  tearDown(() async {
    // The phone may still write what the laptop just stopped.
    await until(
      () => [
        ...link.laptop.feature.transfers,
        ...link.phone.feature.transfers,
      ].every((transfer) => !transfer.status.isActive),
    );
    await ui.dispose();
    await _deleteOnceQuiet(root);
  });

  test('files dropped on a device go to that device', () async {
    final send = await ui.onFilesDropped(context, [
      source.path,
    ], deviceId: 'phone-id');

    expect(
      await send?.progress.last,
      isA<FilesSent>().having((sent) => sent.names, 'names', ['photo.jpg']),
    );
    expect(link.laptop.feature.transfers, hasLength(1));
    expect(link.laptop.feature.transfers.single.deviceId, 'phone-id');
  });

  test('says only what was sent, not a file that was gone', () async {
    final send = await ui.onFilesDropped(context, [
      source.path,
      p.join(root.path, 'gone.jpg'),
    ], deviceId: 'phone-id');

    expect(
      await send?.progress.last,
      isA<FilesSent>().having((sent) => sent.names, 'names', ['photo.jpg']),
    );
  });

  test('a copy made of something dropped goes once it was sent, never a '
      'file of the person\'s own', () async {
    final folder = Directory(p.join(root.path, 'ferret-drops', 'one'));
    await folder.create(recursive: true);
    final copy = await source.copy(p.join(folder.path, 'Image.png'));

    final own = await ui.onFilesDropped(context, [
      source.path,
    ], deviceId: 'phone-id');
    await own?.progress.last;
    final copied = await ui.onFilesDropped(context, [
      copy.path,
    ], deviceId: 'phone-id');
    expect(await copied?.progress.last, isA<FilesSent>());

    await until(() => !copy.existsSync());
    expect(source.existsSync(), isTrue);
  });

  test('files dropped anywhere else go to every connected device', () async {
    final send = await ui.onFilesDropped(context, [source.path]);
    await send?.progress.last;

    expect(
      [for (final transfer in link.laptop.feature.transfers) transfer.deviceId],
      ['phone-id'],
    );
  });

  test('files dropped on a device that is gone are not sent', () async {
    final send = await ui.onFilesDropped(context, [
      source.path,
    ], deviceId: 'tablet-id');

    expect(link.laptop.feature.transfers, isEmpty);
    expect(await send?.progress.last, isA<FilesSendFailed>());
  });

  test('whoever stops following the progress lets it go, and the files '
      'still arrive', () async {
    final send = await ui.onFilesDropped(context, [
      source.path,
    ], deviceId: 'phone-id');
    final listening = send?.progress.listen((_) {});
    await listening?.cancel();

    await until(
      () =>
          link.laptop.feature.transfers.firstOrNull?.status ==
          TransferStatus.done,
    );
    expect(link.laptop.feature.transfers.single.status.isActive, isFalse);
  });

  group('cancelled', () {
    test('it stops the transfer, and isn\'t a failure', () async {
      final send = await ui.onFilesDropped(context, [
        (await randomFile(root, 'video.mp4', 512 * 1024)).path,
      ], deviceId: 'phone-id');
      final outcome = send?.progress.last;
      await until(() => link.laptop.feature.transfers.isNotEmpty);

      await send?.cancel?.call();

      expect(await outcome, isA<FilesSendCancelled>());
      expect(
        link.laptop.feature.transfers.single.status,
        TransferStatus.cancelled,
      );
    });

    test('before the files were read, nothing is ever offered', () async {
      final send = await ui.onFilesDropped(context, [
        source.path,
      ], deviceId: 'phone-id');
      expect(link.laptop.feature.transfers, isEmpty);

      final outcome = send?.progress.last;
      await send?.cancel?.call();

      expect(await outcome, isA<FilesSendCancelled>());
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(link.laptop.feature.transfers, isEmpty);
    });

    test('in Activity, it isn\'t a failure either', () async {
      final send = await ui.onFilesDropped(context, [
        (await randomFile(root, 'video.mp4', 512 * 1024)).path,
      ], deviceId: 'phone-id');
      final outcome = send?.progress.last;
      await until(() => link.laptop.feature.transfers.isNotEmpty);

      await link.laptop.feature.cancel(
        link.laptop.feature.transfers.single.id,
      );

      expect(await outcome, isA<FilesSendCancelled>());
    });

    test('by the other device, it says so', () async {
      final send = await ui.onFilesDropped(context, [
        (await randomFile(root, 'video.mp4', 512 * 1024)).path,
      ], deviceId: 'phone-id');
      final outcome = send?.progress.last;
      await until(() => link.phone.feature.transfers.isNotEmpty);

      await link.phone.feature.cancel(link.phone.feature.transfers.single.id);

      expect(await outcome, isA<FilesSendFailed>());
    });
  });

  group('tried again', () {
    /// Breaks the link after a few chunks of [path], and waits for the
    /// failure.
    Future<FilesSend> sendUntilCut(String path) async {
      var chunks = 0;
      link.onDeliver = (from, message) {
        if (message is Chunk && ++chunks == 20) {
          link.drop();
        }
      };
      final send = await ui.onFilesDropped(context, [
        path,
      ], deviceId: 'phone-id');
      expect(await send?.progress.last, isA<FilesSendFailed>());
      link.onDeliver = null;

      return send ?? (throw StateError('nothing sent'));
    }

    test('it goes on with the same transfer, from where it stopped', () async {
      final video = await randomFile(root, 'video.mp4', 64 * 1024);
      final send = await sendUntilCut(video.path);
      link.connect();

      final again = send.retry?.call();

      expect(await again?.progress.last, isA<FilesSent>());
      expect(link.laptop.feature.transfers, hasLength(1));
      expect(
        Directory(p.join(root.path, 'phone'))
            .listSync()
            .whereType<File>()
            .map((file) => p.basename(file.path)),
        ['video.mp4'],
      );
    });

    test('Cancel leaves nothing that resumes on its own', () async {
      final video = await randomFile(root, 'video.mp4', 512 * 1024);
      final send = await sendUntilCut(video.path);
      link.connect();

      final again = send.retry?.call();
      final outcome = again?.progress.last;
      await again?.cancel?.call();
      expect(await outcome, isA<FilesSendCancelled>());

      // Longer than the sender waits before it resumes by itself.
      await Future<void>.delayed(const Duration(milliseconds: 3500));
      expect(
        [
          for (final device in [link.laptop, link.phone])
            for (final each in device.feature.transfers) each.status,
        ],
        [TransferStatus.cancelled, TransferStatus.cancelled],
      );
    });

    test('still offline, it fails again', () async {
      final video = await randomFile(root, 'video.mp4', 64 * 1024);
      final send = await sendUntilCut(video.path);

      expect(
        await send.retry?.call().progress.last,
        isA<FilesSendFailed>(),
      );
      expect(link.laptop.feature.transfers, hasLength(1));
    });
  });

  group('to several devices', () {
    DroppedFiles toBoth(String path) => DroppedFiles(
      feature: link.laptop.feature,
      // Two transfers to one device stand in for two devices.
      deviceIds: ['phone-id', 'phone-id'],
      paths: [path],
      temporary: false,
      l10n: lookupDropLocalizations(const Locale('en')),
      mayGo: () => true,
    );

    test('cancel stops every transfer', () async {
      final video = await randomFile(root, 'video.mp4', 512 * 1024);
      final send = toBoth(video.path).send();
      final outcome = send.progress.last;
      await until(() => link.laptop.feature.transfers.length == 2);

      await send.cancel?.call();

      expect(await outcome, isA<FilesSendCancelled>());
      expect(
        [for (final each in link.laptop.feature.transfers) each.status],
        [TransferStatus.cancelled, TransferStatus.cancelled],
      );
    });

    test('one stopped in Activity leaves the other to arrive', () async {
      final video = await randomFile(root, 'video.mp4', 512 * 1024);
      final send = toBoth(video.path).send();
      final outcome = send.progress.last;
      await until(() => link.laptop.feature.transfers.length == 2);

      await link.laptop.feature.cancel(
        link.laptop.feature.transfers.first.id,
      );

      expect(
        await outcome,
        isA<FilesSent>().having((sent) => sent.names, 'names', ['video.mp4']),
      );
    });

    test('trying again leaves alone what arrived', () async {
      final laptop = link.laptop.feature;
      final cut = laptop.updates
          .firstWhere((transfer) => transfer.status == .done)
          .then((_) => link.drop());
      final send = toBoth(source.path).send();
      expect(await send.progress.last, isA<FilesSendFailed>());
      await cut;
      expect(
        laptop.transfers.map((transfer) => transfer.status),
        unorderedEquals([TransferStatus.done, TransferStatus.failed]),
      );

      link.connect();
      expect(await send.retry?.call().progress.last, isA<FilesSent>());
      expect(
        laptop.transfers.map((transfer) => transfer.status),
        [TransferStatus.done, TransferStatus.done],
      );
    });

    test('it is sent only once every device has it', () async {
      final outcome = await toBoth(source.path).send().progress.last;

      expect(outcome, isA<FilesSent>());
      expect(
        [for (final each in link.laptop.feature.transfers) each.status],
        [TransferStatus.done, TransferStatus.done],
      );
    });
  });

  test('locked while the files were read, nothing is offered', () async {
    final send = DroppedFiles(
      feature: link.laptop.feature,
      deviceIds: ['phone-id'],
      paths: [source.path],
      temporary: false,
      l10n: lookupDropLocalizations(const Locale('en')),
      mayGo: () => false,
    ).send();

    expect(await send.progress.last, isA<FilesSendFailed>());
    expect(link.laptop.feature.transfers, isEmpty);
  });
}
