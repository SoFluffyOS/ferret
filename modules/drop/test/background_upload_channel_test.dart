import 'package:drop/drop.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('io.sofluffy.ferret/background_upload');
  const codec = StandardMethodCodec();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  const upload = BackgroundUpload(
    deviceId: 'laptop-id',
    deviceName: 'Laptop',
    host: '192.168.1.20',
    port: 53317,
    fingerprint: 'abc123',
    sessionId: 'session',
    files: [
      BackgroundUploadFile(
        path: '/tmp/movie.mov',
        name: 'movie.mov',
        size: 42,
        fileId: '0',
        token: 'token',
      ),
    ],
  );

  final asked = <(String, List<String>)>[];
  final cancelled = <(String, String)>[];
  late UploadTicketAnswer answer;
  late BackgroundUploadChannel uploads;

  setUp(() {
    asked.clear();
    cancelled.clear();
    answer = (upload: upload, refusal: null);
    uploads = BackgroundUploadChannel(
      (deviceId, paths) async {
        asked.add((deviceId, paths));
        return answer;
      },
      cancel: (deviceId, sessionId) async =>
          cancelled.add((deviceId, sessionId)),
    )..attach();
  });

  tearDown(() {
    uploads.detach();
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<Object?> callFromIos(String method, Object? arguments) async {
    final reply = await messenger.handlePlatformMessage(
      channel.name,
      codec.encodeMethodCall(MethodCall(method, arguments)),
      null,
    );
    if (reply == null) {
      return null;
    }

    return codec.decodeEnvelope(reply);
  }

  test('iOS gets the ticket for a device and its files', () async {
    final reply = await callFromIos('ticket', {
      'device': 'laptop-id',
      'paths': ['/tmp/movie.mov'],
    });

    expect(asked.single.$1, 'laptop-id');
    expect(asked.single.$2, ['/tmp/movie.mov']);
    expect(reply, {'ok': true, 'upload': upload.toMap()});
  });

  test('a refusal reaches iOS by name', () async {
    answer = (upload: null, refusal: UploadTicketRefusal.busy);

    final reply = await callFromIos('ticket', {
      'device': 'laptop-id',
      'paths': ['/tmp/movie.mov'],
    });

    expect(reply, {'ok': false, 'error': 'busy'});
  });

  test('iOS cancels a ticket it could not start', () async {
    await callFromIos('cancel', {'device': 'laptop-id', 'sessionId': 's1'});
    await callFromIos('cancel', {'device': '', 'sessionId': 's2'});

    expect(cancelled, [('laptop-id', 's1')]);
  });

  test('a request without a device or files is invalid', () async {
    final reply = await callFromIos('ticket', {'device': 'laptop-id'});

    expect(asked, isEmpty);
    expect(reply, {'ok': false, 'error': 'invalid'});
  });

  test('send hands the ticket to iOS', () async {
    final started = <Object?>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      started.add(call.arguments);
      return null;
    });

    final refusal = await uploads.send('laptop-id', ['/tmp/movie.mov']);

    expect(refusal, isNull);
    expect(started, [upload.toMap()]);
    expect(cancelled, isEmpty);
  });

  test('a ticket iOS would not take is cancelled on the computer', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      throw PlatformException(code: 'no_session');
    });

    final refusal = await uploads.send('laptop-id', ['/tmp/movie.mov']);

    expect(refusal, UploadTicketRefusal.failed);
    expect(cancelled, [('laptop-id', 'session')]);
  });

  test('send says why when there is no ticket', () async {
    answer = (upload: null, refusal: UploadTicketRefusal.notLocal);

    expect(
      await uploads.send('laptop-id', ['/tmp/movie.mov']),
      UploadTicketRefusal.notLocal,
    );
  });
}
