import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/protocol.dart';

import 'helpers/fake_phone_media.dart';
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

    test('ongoing ones carry their bar and stay through Dismiss and Clear '
        'all', () async {
      phone
        ..post(
          notice(
            'download',
            ongoing: true,
            progress: const PhoneNoticeProgress(current: 45, max: 100),
          ),
        )
        ..post(
          notice(
            'sync',
            ongoing: true,
            progress: const PhoneNoticeProgress(
              current: 0,
              max: 0,
              indeterminate: true,
            ),
          ),
        )
        ..post(notice('chat'));

      final [chat, sync, download] = dock.notifications;
      expect(chat.ongoing, isFalse);
      expect(chat.progress, isNull);
      expect(sync.ongoing, isTrue);
      expect(sync.progress, const NotificationProgress.indeterminate());
      expect(download.ongoing, isTrue);
      expect(
        download.progress,
        const NotificationProgress(current: 45, max: 100),
      );

      dock
        ..dismiss(const NotificationId('download'))
        ..clear();
      await Future<void>.delayed(Duration.zero);
      expect(phone.dismissed, ['chat']);
      expect(dock.notifications.map((item) => item.id.value), [
        'sync',
        'download',
      ]);
    });

    test('a player\'s notification hides while the media control shows '
        'it', () {
      final media = FakePhoneMedia();
      final control = PhoneDockMedia(media, deviceId: 'ABC123');
      final withMedia = PhoneDockNotifications(
        phone,
        deviceId: 'ABC123',
        deviceName: 'Pixel 9',
        media: control,
      );
      addTearDown(() {
        withMedia.dispose();
        control.dispose();
        media.dispose();
      });
      var changes = 0;
      withMedia.addListener(() => changes++);
      phone.post(
        notice(
          'player',
          appPackage: 'com.spotify.music',
          ongoing: true,
          kind: PhoneNoticeKind.media,
        ),
      );
      expect(withMedia.notifications, hasLength(1));

      media.play(song());
      expect(changes, 2);
      expect(withMedia.notifications, isEmpty);

      media.play(song(appPackage: 'org.videolan.vlc'));
      expect(withMedia.notifications, hasLength(1));
    });
  });

  group('what the phone plays, in the media control', () {
    late FakePhoneMedia phone;
    late PhoneDockMedia media;
    setUp(() {
      phone = FakePhoneMedia();
      media = PhoneDockMedia(phone, deviceId: 'ABC123');
    });
    tearDown(() {
      media.dispose();
      phone.dispose();
    });

    test('is this phone\'s, as the desktop shows it', () {
      expect(media.nowPlaying, isNull);
      phone.play(song(deviceId: 'TAB'));
      expect(media.nowPlaying, isNull);

      phone.play(song(artist: ''));
      final playing = media.nowPlaying;
      expect(playing?.app, const AppId('com.spotify.music'));
      expect(playing?.appName, 'Spotify');
      expect(playing?.title, 'Song');
      expect(playing?.artist, isNull);
      expect(playing?.playing, isTrue);
      expect(playing?.position, const Duration(seconds: 30));
      expect(playing?.positionAt, DateTime(2026, 12, 19, 9));
      expect(playing?.duration, const Duration(minutes: 3));
      expect(playing?.commands, {
        MediaCommand.play,
        MediaCommand.pause,
        MediaCommand.next,
      });
      expect(media.plays('com.spotify.music'), isTrue);
      expect(media.plays('org.videolan.vlc'), isFalse);
    });

    test('sends its buttons to the phone, and nothing when nothing '
        'plays', () async {
      media.play();
      expect(phone.sent, isEmpty);

      phone.play(song());
      media
        ..pause()
        ..next()
        ..previous()
        ..seek(const Duration(seconds: 90));
      await Future<void>.delayed(Duration.zero);

      expect(phone.sent, [
        ('spotify', PhoneMediaCommand.pause, Duration.zero),
        ('spotify', PhoneMediaCommand.next, Duration.zero),
        ('spotify', PhoneMediaCommand.previous, Duration.zero),
        ('spotify', PhoneMediaCommand.seek, const Duration(seconds: 90)),
      ]);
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
