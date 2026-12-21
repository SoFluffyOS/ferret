import 'package:pigeon/pigeon.dart';

// Regenerate with `dart run pigeon --input pigeon/messages.dart` from the
// package folder. Reading other apps' notifications is Android only.
@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'ferret_notifications',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut: 'android/src/main/kotlin/io/sofluffy/ferret_notifications/Messages.g.kt',
    kotlinOptions: KotlinOptions(package: 'io.sofluffy.ferret_notifications'),
  ),
)
/// A button on a notification.
class PlatformNotificationAction {
  PlatformNotificationAction({
    required this.id,
    required this.title,
    required this.isReply,
  });

  /// The action's index on the notification, as text.
  String id;
  String title;

  /// The action takes free-form text through a RemoteInput.
  bool isReply;
}

/// A notification another app posted.
class PlatformNotification {
  PlatformNotification({
    required this.key,
    required this.packageName,
    required this.appName,
    required this.title,
    required this.text,
    required this.postedAtMs,
    required this.appIcon,
    required this.isConversation,
    required this.isOngoing,
    required this.isForegroundService,
    required this.isGroupSummary,
    required this.isMedia,
    required this.importance,
    required this.actions,
    this.progressCurrent,
    this.progressMax,
    this.progressIndeterminate,
    this.category,
  });

  String key;
  String packageName;
  String appName;
  String title;
  String text;
  int postedAtMs;

  /// A small PNG of the app's icon, or null when it could not be drawn.
  Uint8List? appIcon;
  bool isConversation;
  bool isOngoing;
  bool isForegroundService;
  bool isGroupSummary;

  /// A media player's controls, such as a paused song.
  bool isMedia;

  /// The channel importance (`NotificationManager.IMPORTANCE_*`), or -1000
  /// when unknown.
  int importance;
  List<PlatformNotificationAction> actions;

  /// The progress bar's position, or null when it has no bar.
  int? progressCurrent;

  /// The progress bar's end; 0 for a bar without one.
  int? progressMax;

  /// The bar only shows something is going on.
  bool? progressIndeterminate;

  /// `Notification.category`, such as "call" or "navigation".
  String? category;
}

@HostApi()
abstract class NotificationsHostApi {
  /// Whether the person turned on notification access for this app.
  bool isAccessGranted();

  /// Whether Android 13+ probably blocks the access toggle because the app
  /// was installed from a file ("restricted settings"). Best effort.
  bool mayBeRestricted();

  /// Opens the notification access page for this app.
  void openAccessSettings();

  /// Opens this app's App info page, where "Allow restricted settings" is.
  void openAppInfo();

  /// The screen is on and unlocked.
  bool isDeviceInUse();

  /// When each app's newest notification still showing was posted, by
  /// package name, in milliseconds since the epoch. Apps without one are
  /// left out. The apps themselves come from `ferret_apps`.
  Map<String, int> lastPostedTimes();

  /// Runs action [actionId] of the notification [key], with [replyText] for a
  /// reply action. Returns false when the notification or action is gone.
  bool invokeAction(String key, String actionId, String? replyText);

  /// Runs the notification [key]'s own tap, as tapping it does: it opens
  /// what it is about. Returns false when it is gone or has no tap.
  bool openNotification(String key);

  /// The ongoing notifications showing right now (ongoing work, foreground
  /// services, media players), for a receiver that just connected.
  @async
  List<PlatformNotification> ongoingNotifications();

  /// Dismisses the notification [key]. Returns false when the listener isn't
  /// connected.
  bool cancel(String key);
}

@FlutterApi()
abstract class NotificationsFlutterApi {
  void onPosted(PlatformNotification notification);

  void onRemoved(String key);

  /// The system connected or disconnected the listener service.
  void onListenerChanged(bool connected);
}
