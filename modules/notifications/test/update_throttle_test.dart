import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notifications/notifications.dart';

void main() {
  test('the first update goes at once, then one a second, ending on the '
      'last', () {
    fakeAsync((async) {
      final sent = <String>[];
      final throttle = UpdateThrottle<String>(
        sent.add,
        clock: async.getClock(DateTime(2026)).now,
      );

      throttle.add('download', '1%');
      for (var percent = 2; percent <= 30; percent++) {
        async.elapse(const Duration(milliseconds: 50));
        throttle.add('download', '$percent%');
      }

      async.elapse(const Duration(seconds: 2));
      expect(sent, ['1%', '20%', '30%']);
      throttle.dispose();
    });
  });

  test('keys are throttled apart', () {
    fakeAsync((async) {
      final sent = <String>[];
      final throttle = UpdateThrottle<String>(
        sent.add,
        clock: async.getClock(DateTime(2026)).now,
      );

      throttle
        ..add('download', 'd1')
        ..add('route', 'r1')
        ..add('download', 'd2');

      expect(sent, ['d1', 'r1']);
      async.elapse(const Duration(seconds: 1));
      expect(sent, ['d1', 'r1', 'd2']);
      throttle.dispose();
    });
  });

  test('forgetting a key drops what it held back', () {
    fakeAsync((async) {
      final sent = <String>[];
      final throttle = UpdateThrottle<String>(
        sent.add,
        clock: async.getClock(DateTime(2026)).now,
      );

      throttle
        ..add('download', '1%')
        ..add('download', '2%')
        ..forget('download');
      async.elapse(const Duration(seconds: 2));
      expect(sent, ['1%']);

      throttle.add('download', '3%');
      expect(sent, ['1%', '3%']);
      throttle.dispose();
    });
  });
}
