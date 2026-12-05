import 'package:ferret/wiring/wiring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a failed send goes again until it lands', (tester) async {
    final sent = <String>[];
    var failures = 2;
    final sender = LatestSender<String>((value) async {
      sent.add(value);
      if (failures > 0) {
        failures--;
        throw StateError('channel down');
      }
    }, retryAfter: const Duration(seconds: 1));

    sender.send('locked');
    await tester.pump(const Duration(seconds: 5));
    sender.send('locked');
    await tester.pump();

    expect(sent, ['locked', 'locked', 'locked']);
  });

  testWidgets('the same value is not sent twice once it landed', (
    tester,
  ) async {
    final sent = <String>[];
    final sender = LatestSender<String>((value) async => sent.add(value));

    sender
      ..send('locked')
      ..send('locked');
    await tester.pump();

    expect(sent, ['locked']);
  });

  testWidgets('a newer value replaces the retry of an older one', (
    tester,
  ) async {
    final sent = <String>[];
    final sender = LatestSender<String>((value) async {
      sent.add(value);
      if (value == 'clips') {
        throw StateError('channel down');
      }
    }, retryAfter: const Duration(seconds: 1));

    sender.send('clips');
    await tester.pump();
    sender.send('locked');
    await tester.pump(const Duration(seconds: 5));

    expect(sent, ['clips', 'locked']);
  });

  testWidgets('nothing goes again after dispose', (tester) async {
    final sent = <String>[];
    final sender = LatestSender<String>((value) async {
      sent.add(value);
      throw StateError('channel down');
    }, retryAfter: const Duration(seconds: 1));

    sender.send('locked');
    await tester.pump();
    sender.dispose();
    await tester.pump(const Duration(seconds: 5));

    expect(sent, ['locked']);
  });
}
