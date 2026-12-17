import 'dart:async';

import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';
import 'package:transport/transport.dart';

/// Holds every send until [release], then asks whether it is still wanted,
/// as the real channel's queue does.
class _QueuedChannel implements SecureChannel {
  final Completer<void> _turn = Completer();
  final List<List<int>> sent = [];

  void release() => _turn.complete();

  @override
  Future<void> send(List<int> message, {bool Function()? stillWanted}) async {
    await _turn.future;
    if (stillWanted != null && !stillWanted()) {
      throw const SendWithdrawnException();
    }

    sent.add(message);
  }

  @override
  Future<void> close() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('a message withdrawn as access is taken back fails as a blocked '
      'feature does, and never goes', () async {
    final channel = _QueuedChannel();
    final blocked = <String>{};
    final messages = StreamController<List<int>>();
    final session = Session(
      channel: channel,
      messages: messages.stream,
      remoteDeviceId: 'phone',
      initiatedByLocal: true,
      initiatorDeviceId: 'laptop',
      isBlocked: blocked.contains,
    );
    addTearDown(messages.close);
    addTearDown(session.close);

    final sending = session.send('drop', Ping());
    blocked.add('drop');
    channel.release();

    await expectLater(
      sending,
      throwsA(
        isA<RemoteErrorException>().having(
          (error) => error.code,
          'code',
          ErrorCode.ERROR_CODE_UNSUPPORTED,
        ),
      ),
    );
    expect(channel.sent, isEmpty);
  });
}
