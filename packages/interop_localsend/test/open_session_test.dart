import 'dart:io';

import 'package:interop_localsend/interop_localsend.dart';
import 'package:test/test.dart';

import 'support/loopback.dart';
import 'support/recording_delegate.dart';

void main() {
  late LocalSendIdentity receiverIdentity;
  late LocalSendIdentity senderIdentity;
  late Directory inbox;
  late RecordingDelegate delegate;
  late LocalSendServer server;
  late LocalSendClient client;
  late LocalSendPeer receiver;

  setUpAll(() async {
    receiverIdentity = await LocalSendIdentity.generate();
    senderIdentity = await LocalSendIdentity.generate();
  });

  setUp(() async {
    inbox = await Directory.systemTemp.createTemp('localsend_open_session');
    delegate = RecordingDelegate(inbox);
    server = LocalSendServer(
      identity: receiverIdentity,
      self: (port) => infoFor(receiverIdentity, 'Receiver', port: port),
      delegate: delegate,
      port: 0,
      fallbackPorts: 0,
      idleTimeout: Duration.zero,
      address: InternetAddress.loopbackIPv4,
    );
    receiver = peerFor(receiverIdentity, await server.start());
    client = LocalSendClient(identity: senderIdentity);
  });

  tearDown(() async {
    client.close();
    await server.stop();
    await inbox.delete(recursive: true);
  });

  PrepareUploadResponse? open({
    InternetAddress? address,
    List<LocalSendFile> files = const [
      LocalSendFile(id: 'a', fileName: 'a.bin', size: 4),
    ],
    Duration? idleTimeout = const Duration(minutes: 1),
  }) => server.openSession(
    sender: infoFor(senderIdentity, 'Sender'),
    address: address ?? InternetAddress.loopbackIPv4,
    files: files,
    idleTimeout: idleTimeout,
  );

  Future<LocalSendFailure?> upload(
    PrepareUploadResponse? session, {
    String fileId = 'a',
    String? token,
  }) async {
    try {
      await client.upload(
        receiver,
        sessionId: session?.sessionId ?? '',
        fileId: fileId,
        token: token ?? session?.files[fileId] ?? '',
        data: Stream.value(const [1, 2, 3, 4]),
        length: 4,
      );
      return null;
    } on LocalSendException catch (error) {
      return error.failure;
    }
  }

  test('an opened session takes uploads without prepare-upload', () async {
    final session = open();

    expect(await upload(session), isNull);
    await until(() => delegate.ends.isNotEmpty);
    expect(delegate.offers, isEmpty, reason: 'nobody is asked');
    expect(delegate.saved, ['a.bin']);
    expect(delegate.ends, [LocalSendSessionEnd.finished]);
    expect(server.isBusy, isFalse);
  });

  test('its tokens are needed, and only from the address it names', () async {
    final elsewhere = open(address: InternetAddress('192.168.1.77'));

    expect(await upload(elsewhere), LocalSendFailure.rejected);
    await server.cancelSession(elsewhere?.sessionId ?? '');

    final session = open();
    expect(await upload(session, token: 'guess'), LocalSendFailure.rejected);
    expect(await upload(session), isNull);
  });

  test('a busy or stopped server opens nothing', () async {
    expect(open(), isNotNull);
    expect(open(), isNull);

    await server.stop();
    expect(open(), isNull);
  });

  test('empty or ambiguous file lists open nothing', () {
    expect(open(files: const []), isNull);
    expect(
      open(
        files: const [
          LocalSendFile(id: 'a', fileName: 'a.bin', size: 4),
          LocalSendFile(id: 'a', fileName: 'b.bin', size: 4),
        ],
      ),
      isNull,
    );
  });

  test('keeps its own idle timeout, longer than the server one', () async {
    final session = open();
    await Future<void>.delayed(const Duration(seconds: 6));

    expect(delegate.ends, isEmpty);
    expect(await upload(session), isNull);
  });

  test('without its own idle timeout, it stalls like any other', () async {
    open(idleTimeout: null);

    await until(() => delegate.ends.isNotEmpty);
    expect(delegate.ends, [LocalSendSessionEnd.stalled]);
  });
}
