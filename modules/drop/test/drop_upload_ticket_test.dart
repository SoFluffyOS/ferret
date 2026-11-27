import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:drop/drop.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interop_localsend/interop_localsend.dart';
import 'package:path/path.dart' as p;
import 'package:protocol/drop.dart';

import 'support/files.dart';
import 'support/linked_devices.dart';

void main() {
  late LocalSendIdentity laptopIdentity;
  late LocalSendIdentity strangerIdentity;
  late Directory root;
  late Directory sources;
  late Directory laptopInbox;
  late LinkedDevices link;
  late LocalSendClient client;

  setUpAll(() async {
    laptopIdentity = await LocalSendIdentity.generate();
    strangerIdentity = await LocalSendIdentity.generate();
  });

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_upload_ticket');
    sources = await Directory(p.join(root.path, 'sources')).create();
    laptopInbox = Directory(p.join(root.path, 'laptop'));
    client = LocalSendClient(identity: strangerIdentity);
  });

  tearDown(() async {
    client.close();
    await link.phone.feature.stop();
    await link.laptop.feature.stop();
    await root.delete(recursive: true);
  });

  Future<void> startLink({
    Map<String, Object?> laptopSettings = const {},
    int? laptopFreeBytes,
  }) async {
    final secrets = MemorySecretStore();
    await secrets.write('drop.localsend_identity', laptopIdentity.encode());
    link = await LinkedDevices.start(
      laptopStore: switch (laptopFreeBytes) {
        final free? => (_) => FolderReceiveStore(
          () async => laptopInbox.path,
          freeSpace: (_) async => free,
        ),
        null => folderStore(laptopInbox),
      },
      phoneStore: folderStore(Directory(p.join(root.path, 'phone'))),
      laptopSettings: laptopSettings,
      laptopSecrets: secrets,
      localSend: LocalSendOptions(
        port: 0,
        bindAddress: InternetAddress.loopbackIPv4,
        useMulticast: false,
        scanAddresses: false,
      ),
    );
  }

  Future<void> upload(BackgroundUpload upload, File file, {int index = 0}) {
    final slot = upload.files[index];
    return client.upload(
      LocalSendPeer(
        info: LocalSendInfo(
          alias: upload.deviceName,
          fingerprint: upload.fingerprint,
          port: upload.port,
          protocol: LocalSendDefaults.https,
        ),
        address: InternetAddress(upload.host),
        lastSeen: DateTime.now(),
      ),
      sessionId: upload.sessionId,
      fileId: slot.fileId,
      token: slot.token,
      data: file.openRead(),
      length: slot.size,
    );
  }

  Transfer? onLaptop() => link.laptop.feature.transfers.firstOrNull;

  test('a paired phone uploads over LocalSend without any prompt', () async {
    await startLink();
    final movie = await randomFile(sources, 'movie.mov', 200 * 1024 + 3);
    final notes = await randomFile(sources, 'notes.txt', 0);

    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
      notes.path,
    ]);
    final ticket = answer.upload;
    if (ticket == null) {
      fail('No ticket: ${answer.refusal}');
    }

    expect(ticket.host, '127.0.0.1');
    expect(ticket.fingerprint, laptopIdentity.fingerprint.toLowerCase());
    expect(
      [for (final file in ticket.files) file.name],
      [
        'movie.mov',
        'notes.txt',
      ],
    );
    expect(onLaptop()?.deviceId, 'phone-id');
    expect(onLaptop()?.isLocalSend, isFalse);
    expect(onLaptop()?.needsAnswer, isFalse);
    expect(onLaptop()?.status, TransferStatus.transferring);
    expect(
      link.laptop.feature.localSend.receiveState.isOn,
      isFalse,
      reason: 'LocalSend receiving stays off for everyone else',
    );

    await upload(ticket, movie);
    await upload(ticket, notes, index: 1);

    await until(() => onLaptop()?.status == TransferStatus.done);
    expect(
      await File(p.join(laptopInbox.path, 'movie.mov')).readAsBytes(),
      await movie.readAsBytes(),
    );
    expect(File(p.join(laptopInbox.path, 'notes.txt')).existsSync(), isTrue);
  });

  test('the ticket only works with its tokens', () async {
    await startLink();
    final movie = await randomFile(sources, 'movie.mov', 1024);
    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    final ticket = answer.upload;
    if (ticket == null) {
      fail('No ticket: ${answer.refusal}');
    }

    final forged = BackgroundUpload(
      deviceId: ticket.deviceId,
      deviceName: ticket.deviceName,
      host: ticket.host,
      port: ticket.port,
      fingerprint: ticket.fingerprint,
      sessionId: ticket.sessionId,
      files: [
        BackgroundUploadFile(
          path: movie.path,
          name: 'movie.mov',
          size: 1024,
          fileId: '0',
          token: 'guessed',
        ),
      ],
    );

    await expectLater(
      upload(forged, movie),
      throwsA(
        isA<LocalSendException>().having(
          (error) => error.failure,
          'failure',
          LocalSendFailure.rejected,
        ),
      ),
    );
    await upload(ticket, movie);
    await until(() => onLaptop()?.status == TransferStatus.done);
  });

  test('the next ticket works once the last upload is over', () async {
    await startLink();
    final first = await randomFile(sources, 'first.bin', 64);
    final second = await randomFile(sources, 'second.bin', 64);

    final one = await link.phone.feature.requestUploadTicket('laptop-id', [
      first.path,
    ]);
    final busy = await link.phone.feature.requestUploadTicket('laptop-id', [
      second.path,
    ]);
    expect(busy.refusal, UploadTicketRefusal.busy);

    final ticket = one.upload;
    if (ticket == null) {
      fail('No ticket: ${one.refusal}');
    }

    await upload(ticket, first);
    await until(() => onLaptop()?.status == TransferStatus.done);

    final two = await link.phone.feature.requestUploadTicket('laptop-id', [
      second.path,
    ]);
    expect(two.upload, isNotNull);
  });

  test('a computer that asks first waits for a yes', () async {
    await startLink(laptopSettings: {DropSettings.autoAccept: false});
    final movie = await randomFile(sources, 'movie.mov', 64);

    final asked = link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    await until(() => onLaptop()?.needsAnswer ?? false);
    link.laptop.feature.answer(onLaptop()?.id ?? '', accept: true);

    expect((await asked).upload, isNotNull);
    expect(onLaptop()?.status, TransferStatus.transferring);
  });

  test('files that would not fit on the computer get no ticket', () async {
    await startLink(laptopFreeBytes: 1024);
    final movie = await randomFile(sources, 'movie.mov', 64);

    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);

    expect(answer.refusal, UploadTicketRefusal.storage);
    expect(onLaptop(), isNull);
  });

  test('a no on the computer is a declined ticket', () async {
    await startLink(laptopSettings: {DropSettings.autoAccept: false});
    final movie = await randomFile(sources, 'movie.mov', 64);

    final asked = link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    await until(() => onLaptop()?.needsAnswer ?? false);
    link.laptop.feature.answer(onLaptop()?.id ?? '', accept: false);

    expect((await asked).refusal, UploadTicketRefusal.declined);
  });

  test('a phone that is not on the local network gets no ticket', () async {
    await startLink();
    link.laptop.session?.remoteHost = '8.8.8.8';
    final movie = await randomFile(sources, 'movie.mov', 64);

    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);

    expect(answer.refusal, UploadTicketRefusal.notLocal);
    expect(onLaptop(), isNull);
  });

  test('an older computer without tickets is told apart', () async {
    await startLink();
    link.laptop.announcedFlags = const ['send', 'receive', 'resume'];
    final movie = await randomFile(sources, 'movie.mov', 64);

    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);

    expect(answer.refusal, UploadTicketRefusal.unsupported);
  });

  test('nothing to send and nobody connected are told apart', () async {
    await startLink();

    expect(
      (await link.phone.feature.requestUploadTicket('laptop-id', [
        p.join(sources.path, 'missing.bin'),
      ])).refusal,
      UploadTicketRefusal.nothingToSend,
    );
    expect(
      (await link.phone.feature.requestUploadTicket('desktop-id', [
        p.join(sources.path, 'missing.bin'),
      ])).refusal,
      UploadTicketRefusal.notConnected,
    );
  });

  test('the server for a ticket answers nothing but its uploads', () async {
    await startLink();
    final movie = await randomFile(sources, 'movie.mov', 64);
    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    final ticket = answer.upload;
    if (ticket == null) {
      fail('No ticket: ${answer.refusal}');
    }

    final peer = LocalSendPeer(
      info: LocalSendInfo(
        alias: 'Laptop',
        fingerprint: ticket.fingerprint,
        port: ticket.port,
        protocol: LocalSendDefaults.https,
      ),
      address: InternetAddress(ticket.host),
      lastSeen: DateTime.now(),
    );
    await expectLater(client.info(peer), throwsA(isA<LocalSendException>()));
    await expectLater(
      client.register(
        peer,
        LocalSendInfo(
          alias: 'Stranger',
          fingerprint: strangerIdentity.fingerprint,
        ),
      ),
      throwsA(isA<LocalSendException>()),
    );
  });

  test('nothing listens until the computer said yes', () async {
    await startLink(laptopSettings: {DropSettings.autoAccept: false});
    final movie = await randomFile(sources, 'movie.mov', 64);

    final asked = link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    await until(() => onLaptop()?.needsAnswer ?? false);
    expect(link.laptop.feature.localSend.ticketPort, isNull);

    link.laptop.feature.answer(onLaptop()?.id ?? '', accept: true);
    final ticket = (await asked).upload;
    expect(ticket?.port, link.laptop.feature.localSend.ticketPort);
  });

  test(
    'tickets asked for at once share one server, which stops after',
    () async {
      await startLink();
      final first = await randomFile(sources, 'first.bin', 64);
      final second = await randomFile(sources, 'second.bin', 64);

      final answers = await Future.wait([
        link.phone.feature.requestUploadTicket('laptop-id', [first.path]),
        link.phone.feature.requestUploadTicket('laptop-id', [second.path]),
      ]);
      final tickets = [
        for (final answer in answers) ?answer.upload,
      ];
      expect(tickets, hasLength(1));
      expect(
        [for (final answer in answers) ?answer.refusal],
        [UploadTicketRefusal.busy],
      );

      await upload(tickets.single, switch (answers.first.upload) {
        null => second,
        _ => first,
      });
      await until(() => onLaptop()?.status == TransferStatus.done);
      await until(() => link.laptop.feature.localSend.ticketPort == null);
    },
  );

  test('a ticket the phone cancels takes no uploads', () async {
    await startLink();
    final movie = await randomFile(sources, 'movie.mov', 64);
    final answer = await link.phone.feature.requestUploadTicket('laptop-id', [
      movie.path,
    ]);
    final ticket = answer.upload;
    if (ticket == null) {
      fail('No ticket: ${answer.refusal}');
    }

    await link.phone.feature.cancelUploadTicket('laptop-id', ticket.sessionId);

    await until(() => onLaptop()?.status == TransferStatus.cancelled);
    await expectLater(
      upload(ticket, movie),
      throwsA(isA<LocalSendException>()),
    );
    await until(() => link.laptop.feature.localSend.ticketPort == null);
  });

  test('a phone gone before the yes leaves no session behind', () async {
    await startLink(laptopSettings: {DropSettings.autoAccept: false});
    final movie = await randomFile(sources, 'movie.mov', 64);

    unawaited(
      link.phone.feature.requestUploadTicket('laptop-id', [movie.path]),
    );
    await until(() => onLaptop()?.needsAnswer ?? false);
    final waiting = onLaptop()?.id ?? '';
    link.drop();

    link.laptop.feature.answer(waiting, accept: true);

    await until(() => onLaptop()?.status == TransferStatus.cancelled);
    await until(() => link.laptop.feature.localSend.ticketPort == null);
  });

  test('files with sizes nobody has get no ticket', () async {
    await startLink();

    Future<UploadTicket> ask(int size) async {
      final session = link.phone.session;
      if (session == null) {
        fail('Not linked');
      }

      return session.call(
        DropFeature.featureId,
        UploadTicketRequest(
          files: [
            FileInfo(name: 'a.bin', size: Int64(size)),
            FileInfo(name: 'b.bin', size: Int64(size)),
          ],
        ),
        UploadTicket.new,
      );
    }

    expect(
      (await ask(UploadTickets.maxFileBytes + 1)).reason,
      DeclineReason.DECLINE_REASON_INVALID,
    );
    expect((await ask(-1)).reason, DeclineReason.DECLINE_REASON_INVALID);
    expect(onLaptop(), isNull);
  });
}
