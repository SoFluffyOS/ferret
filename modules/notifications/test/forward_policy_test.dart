import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notifications/notifications.dart';
import 'package:protocol/notifications.dart';

import 'support/fakes.dart';

void main() {
  MirrorPreferences preferences([Map<String, Object?>? values]) =>
      MirrorPreferences(
        MemorySettingsStore({MirrorPreferences.enabledKey: true, ...?values}),
      );

  test('every app is mirrored by default', () {
    for (final packageName in [signal, game]) {
      expect(
        ForwardPolicy.decide(
          phoneNotification(packageName: packageName),
          preferences(),
        ),
        ForwardDecision.forward,
      );
    }
  });

  test('nothing is mirrored until mirroring is turned on', () {
    expect(
      ForwardPolicy.decide(
        phoneNotification(),
        MirrorPreferences(MemorySettingsStore()),
      ),
      ForwardDecision.disabled,
    );
  });

  test('a muted app stays on the phone', () {
    final muted = preferences({
      MirrorPreferences.appFilterKey: 'all_except',
      MirrorPreferences.excludedAppsKey: [game],
    });

    expect(
      ForwardPolicy.decide(phoneNotification(packageName: game), muted),
      ForwardDecision.appNotAllowed,
    );
    expect(
      ForwardPolicy.decide(phoneNotification(), muted),
      ForwardDecision.forward,
    );
  });

  test('only these apps leaves the others on the phone', () {
    final only = preferences({
      MirrorPreferences.appFilterKey: 'only',
      MirrorPreferences.allowedAppsKey: [game],
    });

    expect(
      ForwardPolicy.decide(phoneNotification(), only),
      ForwardDecision.appNotAllowed,
    );
    expect(
      ForwardPolicy.decide(phoneNotification(packageName: game), only),
      ForwardDecision.forward,
    );
  });

  test('noise never leaves the phone', () {
    final noisy = [
      phoneNotification(isGroupSummary: true),
      phoneNotification(isGroupSummary: true, isOngoing: true),
      phoneNotification(title: '', text: '', isForegroundService: true),
      phoneNotification(importance: 2),
      phoneNotification(importance: 0),
      phoneNotification(title: ' ', text: ''),
    ];

    for (final notification in noisy) {
      expect(
        ForwardPolicy.decide(notification, preferences()),
        ForwardDecision.noise,
      );
    }
  });

  test('live status goes through, even on a quiet channel', () {
    final live = [
      phoneNotification(isOngoing: true),
      phoneNotification(isMedia: true),
      phoneNotification(isForegroundService: true),
      phoneNotification(isOngoing: true, importance: 2),
      phoneNotification(isForegroundService: true, importance: 1),
    ];

    for (final notification in live) {
      expect(ForwardPolicy.isLive(notification), isTrue);
      expect(
        ForwardPolicy.decide(notification, preferences()),
        ForwardDecision.forward,
      );
    }

    expect(ForwardPolicy.isLive(phoneNotification()), isFalse);
  });

  test('a moving bar changes the content hash', () {
    final at10 = phoneNotification(
      isOngoing: true,
      progressCurrent: 10,
      progressMax: 100,
    );
    final at11 = phoneNotification(
      isOngoing: true,
      progressCurrent: 11,
      progressMax: 100,
    );

    expect(
      ForwardPolicy.contentHash(at10),
      isNot(ForwardPolicy.contentHash(at11)),
    );
    expect(
      ForwardPolicy.contentHash(at10),
      isNot(ForwardPolicy.contentHash(phoneNotification())),
    );
  });

  test('a kind comes from the category, then the bar or the service', () {
    expect(
      NotificationKinds.of(phoneNotification(isMedia: true, category: 'call')),
      NotificationKind.NOTIFICATION_KIND_MEDIA,
    );
    expect(
      NotificationKinds.of(phoneNotification(category: 'navigation')),
      NotificationKind.NOTIFICATION_KIND_NAVIGATION,
    );
    expect(
      NotificationKinds.of(phoneNotification(category: 'call')),
      NotificationKind.NOTIFICATION_KIND_CALL,
    );
    expect(
      NotificationKinds.of(phoneNotification(progressMax: 100)),
      NotificationKind.NOTIFICATION_KIND_PROGRESS,
    );
    expect(
      NotificationKinds.of(phoneNotification(isForegroundService: true)),
      NotificationKind.NOTIFICATION_KIND_SERVICE,
    );
    expect(
      NotificationKinds.of(phoneNotification()),
      NotificationKind.NOTIFICATION_KIND_UNSPECIFIED,
    );
    expect(
      NotificationKind.NOTIFICATION_KIND_STOPWATCH.noticeKind,
      PhoneNoticeKind.stopwatch,
    );
  });

  test('an unknown importance is not treated as quiet', () {
    expect(ForwardPolicy.isNoise(phoneNotification(importance: -1000)), false);
  });

  test('the content hash ignores the time but not the text', () {
    final first = phoneNotification(postedAtMs: 1);
    final later = phoneNotification(postedAtMs: 2);
    final edited = phoneNotification(postedAtMs: 2, text: 'Edited');

    expect(
      ForwardPolicy.contentHash(first),
      ForwardPolicy.contentHash(later),
    );
    expect(
      ForwardPolicy.contentHash(first),
      isNot(ForwardPolicy.contentHash(edited)),
    );
  });
}
