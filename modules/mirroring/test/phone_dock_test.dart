import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/protocol.dart';

import 'helpers/fake_phone_notifications.dart';

void main() {
  group('the phone\'s notifications in the dock', () {
    late FakePhoneNotifications phone;
    late PhoneDockNotifications dock;
    setUp(() {
      phone = FakePhoneNotifications();
      dock = PhoneDockNotifications(
        phone,
        deviceId: 'ABC123',
        deviceName: 'Pixel 9',
      );
    });
    tearDown(() {
      dock.dispose();
      phone.dispose();
    });

    test('are this phone\'s, newest first, named after their app', () {
      var changes = 0;
      dock.addListener(() => changes++);
      phone
        ..post(notice('a'))
        ..post(notice('tablet', deviceId: 'TAB'))
        ..post(notice('b', title: 'Sam', canReply: false));

      expect(changes, 3);
      expect(dock.source, 'Pixel 9');
      expect(dock.doNotDisturb, isNull);
      final [newest, older] = dock.notifications;
      expect(newest.id, const NotificationId('b'));
      expect(newest.lines.single.title, 'Sam');
      expect(newest.canReply, isFalse);
      expect(older.app, const AppId('com.google.android.gm'));
      expect(older.appName, 'Gmail');
      expect(older.replyHint, 'Reply');
    });

    test('answer, dismiss and clear on the phone', () async {
      phone
        ..post(notice('a'))
        ..post(notice('b'));

      await dock.reply(const NotificationId('a'), 'Sure');
      expect(phone.replies, [('a', 'Sure')]);

      phone.sends = false;
      await expectLater(
        dock.reply(const NotificationId('a'), 'Again'),
        throwsStateError,
      );

      dock.dismiss(const NotificationId('a'));
      await Future<void>.delayed(Duration.zero);
      expect(phone.dismissed, ['a']);

      dock.clear();
      await Future<void>.delayed(Duration.zero);
      expect(phone.dismissed, ['a', 'b']);
      expect(dock.notifications, isEmpty);
    });
  });

  test('the phone\'s battery is what it last said, and nothing while it is '
      'away or doesn\'t say', () async {
    final changes = StreamController<Object?>();
    Presence? presence = Presence(batteryPercent: 80, charging: true);
    final battery = PhoneBattery(
      changes: changes.stream,
      presence: () => presence,
    );
    addTearDown(battery.dispose);
    var told = 0;
    battery.addListener(() => told++);

    expect(battery.battery, (level: 80, power: PowerSource.charger));

    presence = Presence(batteryPercent: 12);
    changes.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(battery.battery, (level: 12, power: PowerSource.battery));

    // The same again tells no one.
    changes.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(told, 1);

    presence = Presence(batteryPercent: -1);
    changes.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(battery.battery, isNull);

    presence = null;
    changes.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(battery.battery, isNull);
    expect(told, 2);
  });
}
