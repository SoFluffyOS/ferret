import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'ferret_system',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut:
        'android/src/main/kotlin/io/sofluffy/ferret_system/Messages.g.kt',
    kotlinOptions: KotlinOptions(package: 'io.sofluffy.ferret_system'),
    swiftOut: 'macos/ferret_system/Sources/ferret_system/Messages.g.swift',
  ),
)
/// What changed about the network this device is on.
enum NetworkChange {
  /// A network came up, such as joining Wi-Fi.
  available,

  /// The network went away.
  lost,

  /// The same network got new addresses or a new router.
  changed,

  /// The device woke from sleep or the screen turned on.
  wake,
}

/// How a request to add the Quick Settings tile ended.
enum AddTileResult { added, alreadyAdded, notAdded, unsupported }

/// Whether Ferret may reach devices on the local network, which Android 17
/// asks about for apps that target it.
enum LocalNetworkAccess {
  /// Nothing to ask: an older Android, or Ferret doesn't target Android 17
  /// yet, so the network is open to it.
  notNeeded,

  granted,

  /// Not allowed yet, and Android will still show its question.
  notGranted,

  /// Turned down, and Android won't ask again: only Settings can allow it.
  blocked,
}

/// How putting a clip from the Recent clips widget on the clipboard went.
enum ClipCopyResult {
  copied,

  /// Ferret no longer has it, such as after it restarted.
  gone,

  /// Ferret couldn't answer, such as while it isn't running, or the
  /// clipboard didn't take it: the clip may still be there.
  unavailable,
}

/// Something the user asked for from outside the app, such as the Quick
/// Settings tile or a notification action.
class SystemActionMessage {
  SystemActionMessage({required this.id, required this.data});

  String id;
  Map<String, String> data;
}

/// Whether Ferret is paused, and until when (null: until resumed).
class PauseMessage {
  PauseMessage({required this.paused, this.untilMs});

  bool paused;
  int? untilMs;
}

/// A paired device, as the home screen widgets show it.
class WidgetDeviceMessage {
  WidgetDeviceMessage({
    required this.id,
    required this.name,
    required this.connected,
    required this.computer,
    this.seenAtMs,
  });

  String id;
  String name;
  bool connected;
  bool computer;

  /// When it was last connected, or null when it never was.
  int? seenAtMs;
}

/// A clip that arrived from another device, as the Recent clips widget
/// shows it: one line of it, never a private clip or a one-time code.
class WidgetClipMessage {
  WidgetClipMessage({
    required this.id,
    required this.preview,
    required this.deviceName,
    required this.atMs,
  });

  String id;
  String preview;
  String deviceName;
  int atMs;
}

/// What the home screen widgets show.
class WidgetSnapshotMessage {
  WidgetSnapshotMessage({
    required this.devices,
    required this.clips,
    this.computerId,
  });

  List<WidgetDeviceMessage> devices;

  /// Newest first.
  List<WidgetClipMessage> clips;

  /// The computer the Your computer widget shows, or null when none is
  /// paired.
  String? computerId;
}

@HostApi()
abstract class SystemHostApi {
  /// Lets the app receive multicast packets (Android drops them otherwise).
  void acquireMulticastLock();

  void releaseMulticastLock();

  bool isMulticastLockHeld();

  /// Dart is ready: deliver actions queued while it started.
  void listenForActions();

  /// Starts or stops reporting [SystemFlutterApi.onNetworkChange].
  void setNetworkWatching(bool watching);

  /// Runs the foreground service that keeps Ferret alive in the background.
  void startService();

  void stopService();

  bool isServiceRunning();

  void setStartOnBoot(bool enabled);

  /// Names of the devices connected right now, for the notification and the
  /// Quick Settings tile.
  void updateStatus(List<String> connectedDevices);

  /// Shows [snapshot] in the home screen widgets. Clips stay in memory
  /// only, like the history they come from.
  void updateWidgets(WidgetSnapshotMessage snapshot);

  /// A request a home screen widget made was answered, so the service
  /// that kept Ferret running for it may stop.
  void widgetRequestDone();

  void setPause(PauseMessage pause);

  PauseMessage pauseState();

  bool isIgnoringBatteryOptimizations();

  /// Shows the system dialog that exempts Ferret from battery optimization.
  /// Returns false when nothing could be opened.
  bool requestIgnoreBatteryOptimizations();

  /// The device maker as Android reports it, such as `samsung`.
  String manufacturer();

  /// Opens the maker's own background or autostart settings, or the app's
  /// details page when there is none. Returns false when nothing opened.
  bool openMakerBatterySettings();

  /// Whether the user set Ferret's battery use to Restricted. Android then
  /// drops the service as soon as the app leaves the screen.
  bool isBackgroundRestricted();

  /// Opens Android's page for this app, where battery use is set. Returns
  /// false when nothing opened.
  bool openAppSettings();

  /// When Android stopped the service without being asked, in milliseconds
  /// since the epoch, over the last week.
  List<int> recentServiceStops();

  bool canRequestAddTile();

  @async
  AddTileResult requestAddTile();

  bool areNotificationsAllowed();

  @async
  bool requestNotificationPermission();

  /// Android 17: whether Ferret may reach devices on this network.
  LocalNetworkAccess localNetworkAccess();

  /// Shows Android's question about the local network, and says how it
  /// ended. Asks nothing where [localNetworkAccess] isn't [notGranted].
  @async
  LocalNetworkAccess requestLocalNetworkAccess();

  /// Whether the person is at this computer: the screen is unlocked and
  /// this account is the one in front (not switched away from). Always true
  /// where there is no such thing.
  bool isScreenSessionActive();

  /// Tells Android 13 and later the language picked in the app, such as
  /// `vi`, so its own notices and the system's per-app language agree.
  /// Empty follows the system again.
  void setAppLanguage(String languageTag);

  /// This phone's Ferret device id, which a computer it is plugged into
  /// reads over adb to know which paired phone is on the cable.
  void setDeviceId(String deviceId);

  /// macOS 13 and later: whether Ferret opens when the user logs in.
  bool isLoginItem();

  /// macOS 13 and later: opens Ferret at login, or stops. False when the
  /// system said no or can't.
  bool setLoginItem(bool enabled);
}

@FlutterApi()
abstract class SystemFlutterApi {
  void onAction(SystemActionMessage action);

  void onNetworkChange(NetworkChange change);

  /// The user paused or resumed from the notification, or a pause ran out.
  void onPauseChanged(PauseMessage pause);

  /// The screen locked or unlocked, or another account took over the
  /// screen or gave it back.
  void onScreenSessionChanged(bool active);

  /// A clip in the Recent clips widget was tapped: puts the clip with [id]
  /// on the clipboard.
  @async
  ClipCopyResult copyClip(String id);
}
