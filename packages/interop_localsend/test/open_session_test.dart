import 'dart:io';

import 'package:interop_localsend/interop_localsend.dart';
import 'package:test/test.dart';

import 'support/loopback.dart';
import 'support/recording_delegate.dart';

void main() {
  const idleCheck = Duration(milliseconds: 20);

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

  Future<void> startServer({bool ticketOnly = false}) async {
    server = LocalSendServer(
      identity: receiverIdentity,
      self: (port) => infoFor(receiverIdentity, 'Receiver', port: port),
      delegate: delegate,
      port: 0,
      fallbackPorts: 0,
      idleTimeout: Duration.zero,
      idleCheck: idleCheck,
      ticketOnly: ticketOnly,
      address: InternetAddress.loopbackIPv4,
    );
    receiver = peerFor(receiverIdentity, await server.start());
  }

  setUp(() async {
    inbox = await Directory.systemTemp.createTemp('localsend_open_session');
    delegate = RecordingDelegate(inbox);
    await startServer();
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
    await Future<void>.delayed(idleCheck * 5);

    expect(delegate.ends, isEmpty);
    expect(await upload(session), isNull);
  });

  test('without its own idle timeout, it stalls like any other', () async {
    open(idleTimeout: null);

    await until(() => delegate.ends.isNotEmpty);
    expect(delegate.ends, [LocalSendSessionEnd.stalled]);
  });

  group('ticket only', () {
    setUp(() async {
      await server.stop();
      await startServer(ticketOnly: true);
    });

    Future<int> status(String method, String path) async {
      final http = HttpClient(context: SecurityContext(withTrustedRoots: false))
        ..badCertificateCallback = (_, _, _) => true;
      addTearDown(() => http.close(force: true));
      final request = await http.openUrl(
        method,
        Uri.parse('https://127.0.0.1:${receiver.port}$path'),
      );
      final response = await request.close();
      await response.drain<void>();
      return response.statusCode;
    }

    test('answers nothing but uploads and cancels', () async {
      expect(
        await status('GET', '/api/localsend/v2/info'),
        HttpStatus.notFound,
      );
      expect(
        await status('POST', '/api/localsend/v2/register'),
        HttpStatus.notFound,
      );
      expect(
        await status('POST', '/api/localsend/v2/prepare-upload'),
        HttpStatus.notFound,
      );
      expect(
        await status('GET', '/api/localsend/v1/info'),
        HttpStatus.notFound,
      );
      expect(
        await status('POST', '/api/localsend/v2/upload'),
        HttpStatus.badRequest,
      );
      expect(await status('POST', '/api/localsend/v2/cancel'), HttpStatus.ok);
    });

    test('an opened session still takes its uploads', () async {
      final session = open();

      expect(await upload(session), isNull);
      await until(() => delegate.ends.isNotEmpty);
      expect(delegate.saved, ['a.bin']);
    });

    test('the sender can cancel its session', () async {
      final session = open();

      await client.cancel(receiver, sessionId: session?.sessionId);

      await until(() => delegate.ends.isNotEmpty);
      expect(delegate.ends, [LocalSendSessionEnd.cancelledBySender]);
      expect(server.isBusy, isFalse);
    });
  });
}
