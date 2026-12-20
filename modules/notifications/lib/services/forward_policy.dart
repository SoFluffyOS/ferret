import 'package:ferret_notifications/ferret_notifications.dart';
import 'package:notifications/models/models.dart';
import 'package:notifications/services/mirror_preferences.dart';

/// Decides which phone notifications are worth showing on a computer.
abstract final class ForwardPolicy {
  /// Below `NotificationManager.IMPORTANCE_DEFAULT`: silent, minimized or
  /// blocked notifications.
  static const _quietBelow = 3;

  /// Android reports -1000 when it doesn't know the importance.
  static const _unknownImportance = -1000;

  /// Everything except whether the phone is in use, which needs the platform.
  static ForwardDecision decide(
    PlatformNotification notification,
    MirrorPreferences preferences,
  ) {
    if (!preferences.enabled) {
      return .disabled;
    }

    if (isNoise(notification)) {
      return .noise;
    }

    if (!preferences.isAllowed(notification.packageName)) {
      return .appNotAllowed;
    }

    return .forward;
  }

  /// Live status rather than news: ongoing work such as a download or a
  /// route, a foreground service, or a media player. Receivers list it
  /// apart and never pop it up.
  static bool isLive(PlatformNotification notification) =>
      notification.isOngoing ||
      notification.isForegroundService ||
      notification.isMedia;

  /// Group summaries and empty notifications never leave the phone, nor do
  /// quiet ones (the phone's own "Silent" section, such as offers and
  /// suggestions) unless they are [isLive]: most downloads and services
  /// post on a quiet channel.
  static bool isNoise(PlatformNotification notification) {
    final importance = notification.importance;
    final isQuiet =
        importance != _unknownImportance && importance < _quietBelow;
    final isEmpty =
        notification.title.trim().isEmpty && notification.text.trim().isEmpty;

    return notification.isGroupSummary ||
        isEmpty ||
        (isQuiet && !isLive(notification));
  }

  /// Changes when anything the receiver shows changes, so re-posts of the
  /// same content (such as a sort or a sound update) are dropped.
  static int contentHash(PlatformNotification notification) => Object.hashAll([
    notification.packageName,
    notification.appName,
    notification.title,
    notification.text,
    notification.isConversation,
    isLive(notification),
    notification.progressCurrent,
    notification.progressMax,
    notification.progressIndeterminate,
    notification.category,
    for (final action in notification.actions) ...[
      action.id,
      action.title,
      action.isReply,
    ],
  ]);
}
