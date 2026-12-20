import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_notifications/ferret_notifications.dart';
import 'package:protocol/notifications.dart';

/// What a phone notification is about, read from its Android category.
extension NotificationKinds on NotificationKind {
  /// The kind of [notification]: a media player first, then its category,
  /// then a bar or a service when the category says nothing.
  static NotificationKind of(PlatformNotification notification) {
    if (notification.isMedia) {
      return .NOTIFICATION_KIND_MEDIA;
    }

    final NotificationKind? byCategory = switch (notification.category) {
      'call' || 'missed_call' => .NOTIFICATION_KIND_CALL,
      'navigation' => .NOTIFICATION_KIND_NAVIGATION,
      'progress' => .NOTIFICATION_KIND_PROGRESS,
      'service' || 'location_sharing' => .NOTIFICATION_KIND_SERVICE,
      'alarm' => .NOTIFICATION_KIND_ALARM,
      'stopwatch' || 'workout' => .NOTIFICATION_KIND_STOPWATCH,
      'transport' => .NOTIFICATION_KIND_MEDIA,
      _ => null,
    };
    if (byCategory case final kind?) {
      return kind;
    }

    if (notification.progressMax != null) {
      return .NOTIFICATION_KIND_PROGRESS;
    }

    if (notification.isForegroundService) {
      return .NOTIFICATION_KIND_SERVICE;
    }

    return .NOTIFICATION_KIND_UNSPECIFIED;
  }

  /// The same kind, as other features see it.
  PhoneNoticeKind get noticeKind => switch (this) {
    .NOTIFICATION_KIND_MEDIA => .media,
    .NOTIFICATION_KIND_CALL => .call,
    .NOTIFICATION_KIND_NAVIGATION => .navigation,
    .NOTIFICATION_KIND_PROGRESS => .progress,
    .NOTIFICATION_KIND_SERVICE => .service,
    .NOTIFICATION_KIND_ALARM => .alarm,
    .NOTIFICATION_KIND_STOPWATCH => .stopwatch,
    _ => .other,
  };
}
