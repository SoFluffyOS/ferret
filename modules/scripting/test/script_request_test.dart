import 'package:flutter_test/flutter_test.dart';
import 'package:scripting/scripting.dart';

void main() {
  ScriptRequest? read(Map<String, Object?> map) =>
      ScriptRequest.fromMap(ScriptSource.tasker, map);

  test('maps each command to the app command arguments', () {
    expect(
      read({'command': 'open', 'device': 'Mac', 'value': 'https://a.b'})
          ?.arguments,
      {'device': 'Mac', 'link': 'https://a.b'},
    );
    expect(
      read({'command': 'action_run', 'device': 'Mac', 'value': 'sleep'})
          ?.arguments,
      {'device': 'Mac', 'action': 'sleep'},
    );
    expect(
      read({
        'command': 'notify',
        'device': 'Mac',
        'value': 'Hi',
        'body': 'there',
      })?.arguments,
      {'device': 'Mac', 'title': 'Hi', 'body': 'there'},
    );
    expect(read({'command': 'ring', 'device': ' Mac '})?.arguments, {
      'device': 'Mac',
    });
    expect(read({'command': 'lock', 'device': 'Mac'})?.arguments, {
      'device': 'Mac',
    });
    expect(
      read({'command': 'media', 'device': 'Mac', 'value': 'toggle'})?.arguments,
      {'device': 'Mac', 'action': 'toggle'},
    );
  });

  test('text with no device goes to every connected device', () {
    expect(
      read({'command': 'clipboard_send', 'device': '', 'value': 'hi'})
          ?.arguments,
      {'text': 'hi'},
    );
  });

  test('a request with no command is ignored', () {
    expect(read({'device': 'Mac'}), isNull);
  });

  test('requests from before the app was ready run once it is', () async {
    final feature = ScriptingFeature();
    final ran = <String>[];
    final ring = read({'command': 'ring', 'device': 'Mac'});
    if (ring == null) {
      fail('should read');
    }

    feature.receive(ring);
    feature.runRequestsWith((request) async => ran.add(request.command));
    feature.receive(ring);
    await pumpEventQueue();

    expect(ran, ['ring', 'ring']);
  });

  group('a widget', () {
    test('says so in its request, and names its device', () {
      final request = read({
        'command': 'ring',
        'device': 'mac-id',
        'source': 'widget',
        'device_name': 'MacBook',
      });

      expect(request?.source, ScriptSource.widget);
      expect(request?.device, 'mac-id');
      expect(request?.deviceName, 'MacBook');
      expect(request?.arguments, {'device': 'mac-id'});
    });

    test('a request without a source keeps the one it came from', () {
      expect(
        read({'command': 'ring', 'device': 'Mac'})?.source,
        ScriptSource.tasker,
      );
      expect(
        ScriptRequest.fromMap(.shortcuts, {
          'command': 'ring',
          'device': 'Mac',
          'source': 'tasker',
        })?.source,
        ScriptSource.shortcuts,
      );
    });

    test('its failures are reported here, by its device name', () async {
      final feature = ScriptingFeature();
      final failures = <ScriptRequestFailure>[];
      final finished = <ScriptRequest>[];
      final subscriptions = [
        feature.failures.listen(failures.add),
        feature.finished.listen(finished.add),
      ];
      feature.runRequestsWith(
        (request) async => {'ok': false, 'error': 'not_connected'},
      );

      final widget = read({
        'command': 'ring',
        'device': 'mac-id',
        'source': 'widget',
        'device_name': 'MacBook',
      });
      final tasker = read({'command': 'ring', 'device': 'Mac'});
      if (widget == null || tasker == null) {
        fail('should read');
      }

      feature
        ..receive(widget)
        ..receive(tasker);
      await pumpEventQueue();
      for (final subscription in subscriptions) {
        await subscription.cancel();
      }

      expect(failures, hasLength(1));
      expect(failures.single.request.source, ScriptSource.widget);
      expect(failures.single.error, 'not_connected');
      expect(failures.single.deviceName, 'MacBook');
      expect(finished, [widget, tasker]);
    });

    test('an answer that worked is no failure', () {
      const request = ScriptRequest(source: .widget, command: 'ring');

      expect(ScriptingFeature.failureOf(request, {'ok': true}), isNull);
      expect(ScriptingFeature.failureOf(request, null), isNull);
      expect(
        ScriptingFeature.failureOf(request, {
          'ok': false,
          'error': 'unknown_device',
          'device': 'Studio',
        })?.deviceName,
        'Studio',
      );
    });

    test('a runner that throws still finishes the request', () async {
      final feature = ScriptingFeature();
      final finished = <ScriptRequest>[];
      final subscription = feature.finished.listen(finished.add);
      feature.runRequestsWith((request) async => throw StateError('boom'));

      const request = ScriptRequest(source: .widget, command: 'ring');
      feature.receive(request);
      await pumpEventQueue();
      await subscription.cancel();

      expect(finished, [request]);
    });

    test('one dropped from a full queue still finishes', () async {
      final feature = ScriptingFeature();
      final finished = <ScriptRequest>[];
      final ran = <ScriptRequest>[];
      final subscription = feature.finished.listen(finished.add);
      final requests = [
        for (var index = 0; index <= ScriptingFeature.maxWaiting; index++)
          ScriptRequest(source: .widget, command: 'ring', device: '$index'),
      ];

      requests.forEach(feature.receive);
      feature.runRequestsWith((request) async => ran.add(request));
      await pumpEventQueue();
      await subscription.cancel();

      expect(ran, requests.take(ScriptingFeature.maxWaiting));
      expect(finished, hasLength(requests.length));
      expect(finished, contains(requests.last));
    });
  });
}
