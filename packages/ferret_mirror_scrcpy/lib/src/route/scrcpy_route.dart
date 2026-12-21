import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb.dart';
import 'package:ferret_mirror_scrcpy/src/apps/apps.dart';
import 'package:ferret_mirror_scrcpy/src/files/files.dart';
import 'package:ferret_mirror_scrcpy/src/route/scrcpy_feed.dart';
import 'package:ferret_mirror_scrcpy/src/route/scrcpy_sound_feed.dart';
import 'package:ferret_mirror_scrcpy/src/server/server.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Shows an Android device's screen on a computer through adb, with
/// scrcpy's own server doing the capture on the device. The device needs
/// USB or wireless debugging turned on, and nothing installed: no root, no
/// Shizuku, no Ferret.
///
/// Computers only. On a phone, [status] is [RouteUnsupported].
///
/// [toolsDirectory] is where downloaded platform tools and scrcpy's server
/// go; it defaults to a `mirror_scrcpy` folder in the app support folder.
class ScrcpyRoute
    implements
        ToolInstaller,
        AppDisplayRoute,
        AppClosingRoute,
        DeviceFilesRoute,
        SoundRoute {
  ScrcpyRoute({
    Future<Directory> Function()? toolsDirectory,
    Future<AdbBridge?> Function()? findAdb,
    Map<String, String>? environment,
    AdbLocator? locator,
    AdbHostClient? hostAdb,
    ScrcpyServerBundle? serverBundle,
    String? operatingSystem,
    bool Function(String deviceId)? isPairedHere,
    this.pollInterval = const Duration(seconds: 2),
  }) : _isPairedHere = isPairedHere ?? _nonePaired,
       _toolsDirectory = toolsDirectory ?? _defaultToolsDirectory,
       _findAdbOverride = findAdb,
       _hostAdb = hostAdb ?? AdbHostClient(),
       _environment = environment ?? Platform.environment,
       _locatorOverride = locator,
       _operatingSystem = operatingSystem ?? Platform.operatingSystem {
    _installer = AdbInstaller(
      directory: _toolsDirectory,
      operatingSystem: _operatingSystem,
    );
    _serverBundle =
        serverBundle ?? ScrcpyServerBundle(directory: _toolsDirectory);
    _changes = .broadcast(onListen: _startPolling, onCancel: _stopPolling);
  }

  static const String routeId = 'adb';

  /// [RouteNeedsSetup.detail] with [RouteSetup.installTool]: there is no
  /// adb on this computer.
  static const String needsAdb = 'adb';

  /// [RouteNeedsSetup.detail] with [RouteSetup.installTool]: this app isn't
  /// allowed to start adb, as inside the macOS App Sandbox. The user has
  /// to start it: open Android Studio, or run `adb start-server` in a
  /// terminal. Installing anything from here wouldn't help.
  static const String needsAdbStarted = 'adb start-server';

  static const String _sandboxVariable = 'APP_SANDBOX_CONTAINER_ID';
  static const Set<String> _computers = {'macos', 'windows', 'linux'};

  /// The apps whose Ferret says over adb which device it is: the one
  /// people install, then a test build.
  static const List<String> ferretPackages = [
    'io.sofluffy.ferret',
    'io.sofluffy.ferret.qa',
  ];

  /// Polls before a phone that didn't say which Ferret it is is asked
  /// again, about half a minute at the usual pace.
  static const int askIdAgainAfter = 15;

  static final RegExp _deviceIdPattern = RegExp('device_id=([a-z0-9]+)');

  /// Android 10: the first with displays an app can be put on.
  static const int appDisplaySdk = 29;

  /// How long what is open on a phone is known before it is asked again:
  /// several windows of one phone share one look.
  static const Duration tasksFreshFor = Duration(seconds: 1);

  /// How often `adb devices` is asked while someone listens to [targets].
  final Duration pollInterval;

  /// Whether this computer is paired with the Ferret device [deviceId]: of
  /// a phone with several Ferrets (the one people install and a test
  /// build), the one paired here is the one it is.
  final bool Function(String deviceId) _isPairedHere;

  final Future<Directory> Function() _toolsDirectory;
  final Future<AdbBridge?> Function()? _findAdbOverride;
  final AdbHostClient _hostAdb;
  final Map<String, String> _environment;
  final AdbLocator? _locatorOverride;
  final String _operatingSystem;
  late final AdbInstaller _installer;
  late final ScrcpyServerBundle _serverBundle;
  late final StreamController<List<MirrorTarget>> _changes;
  final Set<MirrorFeed> _feeds = {};

  final Map<String, ({DateTime at, Future<TaskLook> look})> _looks = {};

  AdbClient? _program;
  final Set<String> _blockedPrograms = {};
  Timer? _poll;
  List<MirrorTarget>? _lastTargets;
  bool _isPolling = false;
  int _polls = 0;

  /// The Ferret devices each phone adb sees said it is, one per Ferret on
  /// it, by serial, and the poll they were asked on. A phone without a
  /// recent Ferret says nothing, and is asked again now and then: Ferret
  /// may be installed meanwhile.
  final Map<String, ({List<String> deviceIds, int poll})> _ferretIds = {};

  @override
  String get id => routeId;

  bool get isSupported => _computers.contains(_operatingSystem);

  /// Whether this app runs in the macOS App Sandbox. There it can talk to
  /// an adb server that is already running, but can't start adb itself:
  /// not the user's own, and not one it downloaded.
  bool get isSandboxed => _environment.containsKey(_sandboxVariable);

  /// Whether [installAdb] can help here. Offer the download only when it
  /// does.
  bool get canInstallAdb => isSupported && !isSandboxed;

  @override
  bool get canInstallTool => canInstallAdb;

  @override
  String get toolNotStartedDetail => needsAdbStarted;

  @override
  Future<void> installTool() => installAdb();

  @override
  Future<RouteStatus> status() async {
    if (!isSupported) {
      return const RouteUnsupported();
    }

    final adb = await _locateAdb();
    if (adb == null) {
      return RouteNeedsSetup(.installTool, detail: _missingAdbDetail);
    }

    final devices = await _devicesOf(adb);
    if (devices.any((device) => device.state == .ready)) {
      return const RouteReady();
    }

    for (final device in devices) {
      if (device.state == .unauthorized) {
        return RouteNeedsSetup(.authorizeComputer, detail: device.name);
      }
    }

    return const RouteNeedsSetup(.enableDebugging);
  }

  /// The devices that are ready to show. A device that hasn't allowed this
  /// computer yet isn't one: [status] and [devices] tell about it.
  @override
  Stream<List<MirrorTarget>> get targets {
    return .multi((listener) {
      if (_lastTargets case final known?) {
        listener.add(known);
      }

      final subscription = _changes.stream.listen(
        listener.addSync,
        onDone: listener.closeSync,
      );
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<MirrorFeed> open(MirrorTarget target, FeedOptions options) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw StateError('adb is not installed: check status() first');
    }

    late final ScrcpyFeed feed;
    feed = ScrcpyFeed(
      target: target,
      adb: adb,
      serverBundle: _serverBundle,
      options: options,
      onEnded: () => _feeds.remove(feed),
    );
    _feeds.add(feed);
    return feed;
  }

  @override
  Future<MirrorFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  ) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw StateError('adb is not installed: check status() first');
    }

    late final ScrcpySoundFeed feed;
    feed = ScrcpySoundFeed(
      target: target,
      adb: adb,
      serverBundle: _serverBundle,
      codecs: codecs,
      onEnded: () => _feeds.remove(feed),
    );
    _feeds.add(feed);
    return feed;
  }

  /// How long the phone may take to pause what plays.
  static const pauseTimeout = Duration(seconds: 1);

  @override
  Future<bool> pausePlayback(MirrorTarget target) async {
    final adb = await _locateAdb();
    if (adb == null || target.routeId != routeId) {
      return false;
    }

    try {
      await adb.shell(target.id, [
        'cmd',
        'media_session',
        'dispatch',
        'pause',
      ], timeout: pauseTimeout);
      return true;
    } on AdbException catch (error) {
      printDebug('Pausing the phone failed: ${error.message}');
      return false;
    }
  }

  @override
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target) async {
    final adb = await _locateAdb();
    if (adb == null) {
      return const AppDisplayUnreachable();
    }

    try {
      final answer = await adb.shell(target.id, [
        'getprop',
        'ro.build.version.sdk',
      ]);
      final sdk = int.tryParse(answer.trim());
      if (sdk == null) {
        return const AppDisplayUnreachable();
      }

      if (sdk < appDisplaySdk) {
        return AppDisplayNeedsAndroid10(sdk);
      }

      return const AppDisplaySupported();
    } on AdbException {
      return const AppDisplayUnreachable();
    }
  }

  /// Asks scrcpy's server, which prints each launcher app's name and
  /// package and ends. Throws when adb or the server fails on the way: a
  /// phone that couldn't be asked isn't a phone with no apps.
  @override
  Future<List<PhoneApp>> apps(MirrorTarget target) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw const AdbException('adb is not installed');
    }

    final options = ScrcpyServerOptions(scid: Random.secure().nextInt(1 << 31));
    try {
      final serverFile = await _serverBundle.ensure();
      await adb.push(target.id, serverFile, options.devicePath);
      final output = await adb.shell(target.id, options.listAppsCommand);
      return AppList.parse(output);
    } on AdbException catch (error) {
      printWarning('Listing the apps of ${target.id} failed: ${error.message}');
      rethrow;
    } on ScrcpyServerException catch (error) {
      printWarning('Listing apps needs the server: ${error.message}');
      rethrow;
    } finally {
      await _quietly(
        () => adb.shell(target.id, ['rm', '-f', options.devicePath]),
      );
    }
  }

  @override
  Future<Set<String>> launcherPackages(MirrorTarget target) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw const AdbException('adb is not installed');
    }

    return LauncherPackages.parse(
      await adb.shell(target.id, LauncherPackages.command),
    );
  }

  /// Every window of a phone asks; they share one `am stack list` a
  /// second.
  @override
  Future<List<PhoneTask>> tasks(MirrorTarget target) async =>
      (await taskLook(target, fresh: false)).tasks;

  /// What is open on [target], and when it was asked: [fresh] asks the
  /// phone now, otherwise a look under a second old answers.
  Future<TaskLook> taskLook(MirrorTarget target, {required bool fresh}) {
    final known = _looks[target.id];
    final now = DateTime.now();
    if (!fresh && known != null && now.difference(known.at) < tasksFreshFor) {
      return known.look;
    }

    final look = _askTasks(target.id, now);
    _looks[target.id] = (at: now, look: look);
    return look;
  }

  @override
  Future<MirrorFeed> openApp(
    MirrorTarget target,
    AppDisplayOptions options,
  ) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw StateError('adb is not installed: check status() first');
    }

    late final ScrcpyFeed feed;
    feed = ScrcpyFeed.app(
      target: target,
      adb: adb,
      serverBundle: _serverBundle,
      app: options,
      tasks: ({required fresh}) => taskLook(target, fresh: fresh),
      onEnded: () => _feeds.remove(feed),
    );
    _feeds.add(feed);
    return feed;
  }

  @override
  Future<bool> isLocked(MirrorTarget target) async {
    final adb = await _locateAdb();
    if (adb == null || target.routeId != routeId) {
      return false;
    }

    try {
      final policy = await adb.shell(
        target.id,
        PhoneLock.command,
        timeout: ScrcpyFeed.lockCheckTimeout,
      );
      return PhoneLock.isShowing(policy);
    } on AdbException catch (error) {
      printDebug('Whether the phone is locked is unknown: ${error.message}');
      return false;
    }
  }

  /// Sends the phone's own screen the intent its launcher sends for the
  /// app, flags and all, so its task comes forward as it was.
  @override
  Future<bool> showOnPhone(MirrorTarget target, String packageName) async {
    if (target.routeId != routeId || !PhoneApp.isPackageName(packageName)) {
      return false;
    }

    final adb = await _locateAdb();
    if (adb == null) {
      return false;
    }

    try {
      final resolved = await adb.shell(target.id, [
        'cmd',
        'package',
        'resolve-activity',
        '--brief',
        '-a',
        'android.intent.action.MAIN',
        '-c',
        'android.intent.category.LAUNCHER',
        packageName,
      ]);
      final component = _componentOf(resolved, packageName);
      if (component == null) {
        return false;
      }

      // The very intent its task started with, so Android brings that
      // task forward untouched ("Activity not started, its current task
      // has been brought to the front"). The component alone would start
      // the app's first screen again on top of it.
      final started = await adb.shell(target.id, [
        'am',
        'start',
        '-a',
        'android.intent.action.MAIN',
        '-c',
        'android.intent.category.LAUNCHER',
        '-n',
        // `adb shell` joins its words unquoted: a nested activity's `$`
        // would be the phone shell's.
        ShellQuote.quote(component),
        '--display',
        '0',
        '-f',
        '0x${_launcherFlags.toRadixString(16)}',
      ]);
      return !started.contains('Error');
    } on AdbException catch (error) {
      printWarning('Bringing an app to the phone\'s front failed', error);
      return false;
    }
  }

  /// Looks at the phone afresh, then removes the root task of each of
  /// [packageName]'s tasks with `am stack remove`.
  @override
  Future<bool> closeApp(MirrorTarget target, String packageName) async {
    if (target.routeId != routeId || !PhoneApp.isPackageName(packageName)) {
      return false;
    }

    final TaskLook look;
    try {
      look = await taskLook(target, fresh: true);
    } on AdbException catch (error) {
      printWarning('Looking for an app to close failed', error);
      return false;
    }

    final roots = {
      for (final task in look.tasks)
        if (task.packageName == packageName && task.movesAlone) task.rootTaskId,
    };
    var closed = false;
    for (final root in roots) {
      closed = await _removeRootTask(target, root) || closed;
    }

    return closed;
  }

  @override
  Future<bool> closeTask(MirrorTarget target, PhoneTask task) async {
    if (target.routeId != routeId || !task.movesAlone) {
      return false;
    }

    return _removeRootTask(target, task.rootTaskId);
  }

  @override
  Future<bool> forceStop(MirrorTarget target, String packageName) async {
    if (target.routeId != routeId || !PhoneApp.isPackageName(packageName)) {
      return false;
    }

    return _phoneSays(target, ['am', 'force-stop', packageName]);
  }

  /// What the phone remembers of its root task [rootTaskId] goes with it,
  /// as from Recents.
  Future<bool> _removeRootTask(MirrorTarget target, int rootTaskId) =>
      _phoneSays(target, ['am', 'stack', 'remove', '$rootTaskId']);

  /// Runs [command] on [target], which changes what is open there: the
  /// next look asks the phone again. False when adb or the phone failed.
  Future<bool> _phoneSays(MirrorTarget target, List<String> command) async {
    final adb = await _locateAdb();
    if (adb == null) {
      return false;
    }

    try {
      final answer = await adb.shell(target.id, command);
      return !answer.contains('Error') && !answer.contains('Exception');
    } on AdbException catch (error) {
      printWarning('Closing an app on the phone failed', error);
      return false;
    } finally {
      _looks.remove(target.id);
    }
  }

  /// FLAG_ACTIVITY_NEW_TASK | FLAG_ACTIVITY_RESET_TASK_IF_NEEDED: what a
  /// launcher starts an app with.
  static const int _launcherFlags = 0x10200000;

  /// The `package/activity` `resolve-activity --brief` ends with, when it
  /// is [packageName]'s and nothing else.
  static String? _componentOf(String resolved, String packageName) {
    final lines = resolved.trim().split('\n');
    final last = lines.last.trim();
    final activity = RegExp(r'^[A-Za-z0-9_.$]+$');
    final parts = last.split('/');
    if (parts.length != 2 ||
        parts.first != packageName ||
        !activity.hasMatch(parts.last)) {
      return null;
    }

    return last;
  }

  Future<TaskLook> _askTasks(String serial, DateTime at) async {
    final adb = await _locateAdb();
    if (adb == null) {
      throw const AdbException('adb is not installed');
    }

    final output = await adb.shell(serial, ['am', 'stack', 'list']);
    // Every phone has a home screen to list: nothing at all is a query
    // cut short, not a phone with nothing open.
    if (output.trim().isEmpty) {
      throw const AdbException('am stack list answered nothing');
    }

    return TaskLook(at: at, tasks: StackList.parse(output));
  }

  static Future<void> _quietly(Future<Object?> Function() command) async {
    try {
      await command();
    } on AdbException catch (error) {
      printDebug('adb clean-up skipped: ${error.message}');
    }
  }

  /// Files go to the device's Downloads and apps install, over the same
  /// adb that shows it.
  @override
  DeviceFiles? filesFor(MirrorTarget target) {
    if (target.routeId != routeId) {
      return null;
    }

    return AdbDeviceFiles(adb: _locateAdb, serial: target.id);
  }

  /// How many feeds are open: one that ended is let go.
  @visibleForTesting
  int get openFeeds => _feeds.length;

  @override
  Future<void> dispose() async {
    _stopPolling();
    await Future.wait([for (final feed in _feeds) feed.stop()]);
    _feeds.clear();
    await _changes.close();
  }

  /// Downloads Android's platform-tools (adb) from Google into Ferret's
  /// own folder, checked against a pinned SHA-256.
  ///
  /// This is the only thing in this package that reaches the internet.
  /// Call it from a button the user pressed, whose text says it downloads
  /// Android's platform tools from Google. Never call it on your own.
  /// Throws a `DownloadException` when it fails.
  ///
  /// Throws a [StateError] where [canInstallAdb] is false.
  Future<void> installAdb() async {
    if (!canInstallAdb) {
      throw StateError('A downloaded adb cannot be run from here');
    }

    _program = AdbClient(await _installer.install());
  }

  /// Every device adb sees, including the ones still to authorize, so the
  /// UI can say "Tap Allow on Pixel".
  Future<List<AdbDevice>> devices() async {
    if (!isSupported) {
      return const [];
    }

    final adb = await _locateAdb();
    if (adb == null) {
      return const [];
    }

    return _devicesOf(adb);
  }

  /// Pairs with a device over Wi-Fi (Android 11 and later): [address] and
  /// [code] are the ones under Wireless debugging → Pair device with
  /// pairing code. Follow with [connect].
  Future<AdbResult> pair(String address, String code) =>
      _withAdb((adb) => adb.pair(address, code));

  /// Connects to a paired device at the address on its Wireless debugging
  /// screen. It then shows up in [targets].
  Future<AdbResult> connect(String address) =>
      _withAdb((adb) => adb.connect(address));

  Future<void> disconnect(String address) async {
    await _withAdb((adb) async {
      await adb.disconnect(address);
      return const AdbResult(succeeded: true, message: '');
    });
  }

  Future<AdbResult> _withAdb(
    Future<AdbResult> Function(AdbBridge adb) command,
  ) async {
    final adb = await _locateAdb();
    if (adb == null) {
      return const AdbResult(succeeded: false, message: 'adb is not installed');
    }

    try {
      return await command(adb);
    } on AdbException catch (error) {
      return AdbResult(succeeded: false, message: error.message);
    }
  }

  /// adb's server when one is running, which needs no program and works
  /// inside a sandbox. The `adb` program otherwise: its first command
  /// starts the server, so the next call finds it.
  Future<AdbBridge?> _locateAdb() async {
    if (_findAdbOverride case final findAdb?) {
      return findAdb();
    }

    if (await _hostAdb.isRunning()) {
      return _hostAdb;
    }

    if (_program case final known?) {
      return known;
    }

    final locator =
        _locatorOverride ??
        AdbLocator(
          operatingSystem: _operatingSystem,
          environment: _environment,
          extraDirectories: [await _installer.installDirectory()],
        );
    for (final executable in locator.findAll()) {
      if (_blockedPrograms.contains(executable)) {
        continue;
      }

      final program = AdbClient(executable);
      if (await program.canRun()) {
        return _program = program;
      }

      _blockedPrograms.add(executable);
    }

    return null;
  }

  String get _missingAdbDetail {
    if (isSandboxed || _blockedPrograms.isNotEmpty) {
      return needsAdbStarted;
    }

    return needsAdb;
  }

  Future<List<AdbDevice>> _devicesOf(AdbBridge adb) async {
    try {
      return await adb.devices();
    } on AdbException catch (error) {
      printWarning('adb devices failed: ${error.message}');
      return const [];
    }
  }

  void _startPolling() {
    // A serial adb hands out again, such as a Wi-Fi debugging address,
    // may be another phone by now.
    _ferretIds.clear();
    unawaited(_pollOnce());
    _poll = Timer.periodic(pollInterval, (_) => unawaited(_pollOnce()));
  }

  void _stopPolling() {
    _poll?.cancel();
    _poll = null;
  }

  Future<void> _pollOnce() async {
    if (_isPolling) {
      return;
    }

    _isPolling = true;
    final found = await _readyTargets();
    _isPolling = false;

    if (_changes.isClosed || _sameTargets(found, _lastTargets)) {
      return;
    }

    _lastTargets = found;
    _changes.add(found);
  }

  Future<List<MirrorTarget>> _readyTargets() async {
    if (!isSupported) {
      return const [];
    }

    final adb = await _locateAdb();
    if (adb == null) {
      return const [];
    }

    final ready = [
      for (final device in await _devicesOf(adb))
        if (device.state == AdbDeviceState.ready) device,
    ];
    _polls++;
    _ferretIds.removeWhere(
      (serial, _) => !ready.any((device) => device.serial == serial),
    );
    return [
      for (final device in ready)
        MirrorTarget(
          routeId: routeId,
          id: device.serial,
          name: device.name,
          ferretDeviceId: await _ferretIdOf(adb, device.serial),
          wireless: device.isWireless,
        ),
    ];
  }

  /// Which Ferret device the phone [serial] is, as Ferret on it says over
  /// adb, or null for a phone without a recent Ferret.
  /// Of several, the one paired here, so pairing later counts at once.
  /// Until one of them is paired here, the phone is asked again now and
  /// then: a Ferret set up on it later, then paired, is found too.
  Future<String?> _ferretIdOf(AdbBridge adb, String serial) async {
    final known = _ferretIds[serial];
    final isFresh =
        known != null &&
        (known.deviceIds.any(_isPairedHere) ||
            _polls - known.poll < askIdAgainAfter);
    final deviceIds = switch (known) {
      final known? when isFresh => known.deviceIds,
      _ => await _askFerretIds(adb, serial),
    };
    if (!isFresh) {
      _ferretIds[serial] = (deviceIds: deviceIds, poll: _polls);
    }

    return deviceIds.where(_isPairedHere).firstOrNull ?? deviceIds.firstOrNull;
  }

  Future<List<String>> _askFerretIds(AdbBridge adb, String serial) async {
    final deviceIds = <String>[];
    for (final package in ferretPackages) {
      try {
        final answer = await adb.shell(serial, [
          'content',
          'query',
          '--uri',
          'content://$package.identity',
        ]);
        if (_deviceIdPattern.firstMatch(answer)?.group(1) case final id?) {
          deviceIds.add(id);
        }
      } on AdbException catch (error) {
        printWarning(
          'Asking $serial which Ferret it is failed: ${error.message}',
        );
      }
    }

    return deviceIds;
  }

  static bool _nonePaired(String deviceId) => false;

  static bool _sameTargets(
    List<MirrorTarget> found,
    List<MirrorTarget>? known,
  ) {
    if (known == null || known.length != found.length) {
      return false;
    }

    for (var index = 0; index < found.length; index++) {
      final isSame =
          found[index] == known[index] &&
          found[index].name == known[index].name &&
          found[index].ferretDeviceId == known[index].ferretDeviceId;
      if (!isSame) {
        return false;
      }
    }

    return true;
  }

  static Future<Directory> _defaultToolsDirectory() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'mirror_scrcpy'));
  }
}
