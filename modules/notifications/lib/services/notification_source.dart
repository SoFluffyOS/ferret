import 'package:ferret_apps/ferret_apps.dart';
import 'package:ferret_notifications/ferret_notifications.dart';
import 'package:notifications/models/models.dart';
import 'package:notifications/services/notification_access.dart';

/// Where a device reads its own notifications from. Only Android has one.
abstract interface class NotificationSource {
  /// Notifications posted or removed from now on.
  Stream<NotificationEvent> get events;

  Future<bool> isAccessGranted();

  /// The screen is on and unlocked.
  Future<bool> isDeviceInUse();

  /// The apps with a launcher icon, sorted by name, with when each last
  /// posted.
  Future<List<PickableApp>> listApps();

  Future<bool> invokeAction(String key, String actionId, {String? replyText});

  /// Runs the notification [key]'s own tap, as tapping it does. False when
  /// it is gone or has none.
  Future<bool> open(String key);

  Future<bool> cancel(String key);

  /// The ongoing notifications showing right now: ongoing work, foreground
  /// services and media players.
  Future<List<PlatformNotification>> ongoingNotifications();
}

/// A [NotificationSource] backed by the Android notification listener.
class PlatformNotificationSource
    implements NotificationSource, NotificationAccess {
  PlatformNotificationSource([FerretNotifications? platform, FerretApps? apps])
    : _platform = platform ?? FerretNotifications(),
      _apps = apps ?? FerretApps();

  final FerretNotifications _platform;
  final FerretApps _apps;

  @override
  Stream<NotificationEvent> get events => _platform.events;

  @override
  Future<bool> isAccessGranted() => _platform.isAccessGranted();

  @override
  Future<bool> mayBeRestricted() => _platform.mayBeRestricted();

  @override
  Future<void> openAccessSettings() => _platform.openAccessSettings();

  @override
  Future<void> openAppInfo() => _platform.openAppInfo();

  @override
  Future<bool> isDeviceInUse() => _platform.isDeviceInUse();

  @override
  Future<List<PickableApp>> listApps() async {
    final lastPosted = await _platform.lastPostedTimes();
    return [
      for (final app in await _apps.launcherApps())
        PickableApp(
          packageName: app.packageName,
          name: app.label,
          icon: app.icon,
          lastPostedMs: lastPosted[app.packageName],
        ),
    ];
  }

  @override
  Future<bool> invokeAction(String key, String actionId, {String? replyText}) =>
      _platform.invokeAction(key, actionId, replyText: replyText);

  @override
  Future<bool> open(String key) => _platform.openNotification(key);

  @override
  Future<bool> cancel(String key) => _platform.cancel(key);

  @override
  Future<List<PlatformNotification>> ongoingNotifications() =>
      _platform.ongoingNotifications();
}
