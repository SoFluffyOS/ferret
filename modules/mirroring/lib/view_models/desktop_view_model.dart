import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart'
    show WallpaperStore, MemoryWallpaperStore;
import 'package:flutter/foundation.dart';
import 'package:mirroring/feature/mirroring_feature.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/view_models/desktop_host.dart';
import 'package:mirroring/view_models/desktop_launcher.dart';
import 'package:mirroring/view_models/phone_desktop_sound.dart';
import 'package:mirroring/view_models/stage_drops_view_model.dart';

/// Opens [session] in a window of its own, with [id], titled with its
/// app's name. False when no window could open.
typedef AppWindowOpener = Future<bool> Function(
  String id,
  AppWindowSession session,
);

/// Ferret Desktop across this computer: the app windows open for every
/// phone, and what each phone can send at once. Each launcher page has a
/// [DesktopLauncher] of its own, for one phone.
class DesktopViewModel extends ChangeNotifier {
  DesktopViewModel(
    this._feature, {
    this.taskPoll = defaultTaskPoll,
    this.limitLasts = defaultLimitLasts,
    DateTime Function()? clock,
    WallpaperStore? wallpaper,
  }) : _clock = clock ?? DateTime.now,
       wallpaper = wallpaper ?? MemoryWallpaperStore() {
    // Show screen, a cable, or the sound setting may have changed.
    _featureChanges = _feature.changes.listen((_) => _syncSounds());
  }

  static const defaultTaskPoll = Duration(seconds: 3);

  /// How long a phone's limit holds before it may try one more app again.
  static const defaultLimitLasts = Duration(minutes: 10);

  final MirroringFeature _feature;
  final DateTime Function() _clock;

  /// The picture every phone's desktop may take as its wallpaper.
  final WallpaperStore wallpaper;

  /// How often a launcher looks at what is open on its phone.
  final Duration taskPoll;
  final Duration limitLasts;

  /// Set by the UI: opens one app's window.
  AppWindowOpener? openWindow;

  /// Set by the UI: shows the launcher for a phone, from wherever Desktop
  /// was asked for, such as the stage's More.
  void Function(String deviceId, String deviceName)? showLauncher;

  /// Set by the UI: brings the window [id] forward, or closes it.
  Future<void> Function(String id)? bringWindowToFront;
  Future<void> Function(String id)? closeWindow;

  /// Set by the UI where app windows are windows of their own: keeps the
  /// window [id] above other apps' windows, or lets it go back among
  /// them.
  Future<void> Function(String id, bool onTop)? keepWindowOnTop;

  /// The phones whose apps open on a desktop of their own, while it shows,
  /// by device id: their windows open there instead of through
  /// [openWindow].
  final Map<String, DesktopHost> _hosts = {};

  /// The windows kept above other apps' windows.
  final Set<String> _onTop = {};

  /// The phones whose own screen is off while their apps show here, by
  /// device id.
  final Set<String> _screenOff = {};

  /// The apps whose windows are open, and their phones, by window id.
  final Map<String, AppWindowSession> _sessions = {};

  /// What is dropped on each app's window, by window id: apps install on
  /// its phone, other files go to its Downloads.
  final Map<String, StageDropsViewModel> _drops = {};
  final Map<String, String> _phoneOf = {};

  /// The windows shown by their phone's desktop; the others are windows of
  /// their own, even while that desktop shows.
  final Set<String> _inDesktop = {};

  /// Windows whose app moved to another window, by how many closes of the
  /// windows it left are still to come: those don't let the app go.
  final Map<String, int> _handedOver = {};

  /// Windows whose app is still going back to its phone, by window id: the
  /// same app waits for that before it opens again.
  final Map<String, Future<void>> _closing = {};

  /// Windows that close once something else is done, such as their page's
  /// last frame, by window id.
  final Map<String, Future<void>> _goingAway = {};

  /// How many apps each phone sent at once when its encoder had no room
  /// for one more, and since when.
  final Map<String, ({int count, DateTime since})> _limits = {};

  /// The app each phone had no room for, to say so.
  final Map<String, String> _turnedAway = {};

  /// The app each phone got back from a window but couldn't bring to the
  /// front, to say so. By device id.
  final Map<String, String> _leftBehind = {};

  /// Tells the launcher when a phone's limit runs out, so its notice
  /// goes without another try. By device id.
  final Map<String, Timer> _limitEnds = {};

  /// The windows whose app the phone has sent, by window id: their close
  /// frees an encoder, even after the app closed on the phone.
  final Set<String> _sent = {};

  /// The apps that close on their phone as their window closes, rather
  /// than going back to it.
  final Set<AppWindowSession> _closingApps = {};

  /// One for every window: two screenshots in the same second, of apps
  /// with the same name, never get the same file.
  final ScreenshotStore _screenshots = ScreenshotStore();

  /// Each phone's sound, by device id, while its desktop or one of its
  /// apps' windows shows here, unless Show screen brings it already.
  final Map<String, PhoneDesktopSound> _sounds = {};
  StreamSubscription<void>? _featureChanges;

  bool _locked = false;
  bool _disposed = false;

  MirroringFeature get feature => _feature;

  /// Whether this computer may show an app's own display: it comes as
  /// H.264, which a Mac decodes, and Windows and Linux with a decoder the
  /// system has. Desktop looks for one when it opens.
  bool get canOpenHere => _feature.mayDecodeH264;

  DesktopScale get scale => _feature.settings.desktopScale;

  Future<void> setScale(DesktopScale scale) async {
    await _feature.settings.setDesktopScale(scale);
    _notify();
  }

  /// Whether closing an app's window asks first: it closes the app on the
  /// phone too.
  bool get askBeforeClosing => _feature.settings.desktopAskBeforeClosing;

  Future<void> setAskBeforeClosing(bool ask) async {
    await _feature.settings.setDesktopAskBeforeClosing(ask);
    _notify();
  }

  /// The app of [windowId] closes on its phone once its window closes,
  /// rather than going back there.
  void closeAppWith(String windowId) {
    if (_sessions[windowId] case final session?) {
      _closingApps.add(session);
    }
  }

  /// Opens the windows of the phone [deviceId] on [host] until
  /// [detachHost].
  void attachHost(String deviceId, DesktopHost host) {
    _hosts[deviceId] = host;
    _syncSound(deviceId);
  }

  void detachHost(String deviceId, DesktopHost host) {
    if (_hosts[deviceId] != host) {
      return;
    }

    _hosts.remove(deviceId);
    _syncSound(deviceId);
  }

  /// The cable's way to [deviceId]'s sound, paired or not, when its route
  /// brings the sound on its own.
  SoundReach? soundReach(String deviceId) {
    final routes = _feature.routes;
    if (routes == null) {
      return null;
    }

    // A paired phone only when Ferret on it said which it is, as for its
    // apps; a stranger by its serial.
    final target =
        routes.provenCableTargetFor(deviceId) ??
        routes.targets.where((target) => target.id == deviceId).firstOrNull;
    if (target == null) {
      return null;
    }

    if (routes.routeFor(target) case final SoundRoute route) {
      return (route: route, target: target);
    }

    return null;
  }

  /// Whether [deviceId]'s sound comes here now.
  bool playsSoundOf(String deviceId) => _sounds[deviceId]?.isOn ?? false;

  void _syncSounds() {
    for (final deviceId in {
      ..._hosts.keys,
      ..._phoneOf.values,
      ..._sounds.keys,
    }) {
      _syncSound(deviceId);
    }
  }

  /// A phone's sound plays here while anything of it shows: its desktop,
  /// or an app's window. Show screen brings its own, so while it shows
  /// that phone with sound this one steps aside: the sound never plays
  /// twice.
  void _syncSound(String deviceId) {
    if (_disposed) {
      return;
    }

    final shows =
        _hosts.containsKey(deviceId) || _phoneOf.containsValue(deviceId);
    final wanted =
        shows && _feature.settings.sound && !_screenHasSoundOf(deviceId);
    if (!wanted) {
      if (_sounds.remove(deviceId) case final sound?) {
        unawaited(sound.dispose());
      }
      return;
    }

    final sound = _sounds[deviceId] ??= PhoneDesktopSound(
      reach: () => soundReach(deviceId),
      settings: _feature.settings,
      createSink: _feature.createAudioSink,
      codecs: _feature.audioCodecs,
    );
    sound.syncVolume();
    unawaited(sound.ensure());
  }

  /// Whether Show screen shows [deviceId] with its sound, by any route.
  bool _screenHasSoundOf(String deviceId) {
    final shown = _feature.viewer?.current;
    if (shown == null || !shown.isLive) {
      return false;
    }

    if (shown.sound != ViewSound.starting && shown.sound != ViewSound.playing) {
      return false;
    }

    return shown.target.ferretDeviceId == deviceId ||
        shown.target.id == deviceId;
  }

  /// A launcher for the phone [deviceId], for one page. Dispose it with
  /// the page.
  DesktopLauncher launcherFor(String deviceId, String deviceName) =>
      DesktopLauncher(this, deviceId: deviceId, deviceName: deviceName);

  /// The window id of [packageName] on the phone [deviceId].
  static String windowId(String deviceId, String packageName) =>
      'desktop.$deviceId.$packageName';

  /// How many app windows are open, of every phone.
  int get openWindows => _sessions.length;

  bool isOpen(String deviceId, PhoneApp app) =>
      _sessions.containsKey(windowId(deviceId, app.packageName));

  AppWindowSession? sessionFor(String windowId) => _sessions[windowId];

  /// What takes the files and apps dropped on the window [windowId].
  StageDropsViewModel? dropsFor(String windowId) => _drops[windowId];

  /// The app [deviceId] last had no room for, while that still holds:
  /// it goes with the limit, when the phone may be tried again.
  String? turnedAwayOn(String deviceId) {
    final limit = _limits[deviceId];
    if (limit == null || _clock().difference(limit.since) >= limitLasts) {
      return null;
    }

    return _turnedAway[deviceId];
  }

  void dismissTurnedAway(String deviceId) {
    if (_turnedAway.remove(deviceId) != null) {
      _notify();
    }
  }

  /// While Ferret is locked, nothing typed or pasted in an app's window
  /// reaches its phone.
  void setLocked(bool locked) {
    _locked = locked;
    for (final session in _sessions.values) {
      session.locked = locked;
    }
    for (final drops in _drops.values) {
      drops.setLocked(locked);
    }
  }

  /// Opens [show] of [app] on the phone [deviceId] in a window of its own,
  /// through [route] to [target]. One already open comes to the front; one
  /// still going back to its phone is waited for.
  Future<void> open({
    required String deviceId,
    required PhoneApp app,
    required AppToShow show,
    required AppDisplayRoute route,
    required MirrorTarget target,
  }) async {
    final host = _hosts[deviceId];
    final opener = switch (host) {
      final host? => host.openWindow,
      null => openWindow,
    };
    if (opener == null || _disposed) {
      return;
    }

    final id = windowId(deviceId, app.packageName);
    if (_goingAway[id] case final going?) {
      await going;
      if (_disposed) {
        return;
      }
    }

    if (_sessions.containsKey(id)) {
      await _bringToFront(id);
      return;
    }

    if (_closing[id] case final closing?) {
      await closing;
      // Desktop went with Ferret's window while it waited.
      if (_disposed) {
        return;
      }

      // Another open waited on the same close and won.
      if (_sessions.containsKey(id)) {
        await _bringToFront(id);
        return;
      }
    }

    if (_isFull(deviceId)) {
      _turnedAway[deviceId] = app.label;
      _notify();
      return;
    }

    _turnedAway.remove(deviceId);
    final session = AppWindowSession(
      app: app,
      show: show,
      target: target,
      route: route,
      createDecoder: _feature.createDecoder,
      codecs: _feature.codecs,
      writeClipboard: _feature.putCopied,
      screenshots: _screenshots,
    )..locked = _locked;
    _sessions[id] = session;
    final files = switch (route) {
      final DeviceFilesRoute route => route.filesFor(target),
      _ => null,
    };
    // A fresh one per window: what an earlier window of the same app
    // still had to say is gone with it.
    _drops.remove(id)?.dispose();
    _drops[id] = StageDropsViewModel(
      way: () => switch (files) {
        null => .none,
        _ => .adb,
      },
      files: () => files,
      deviceId: () => null,
      stageId: () => switch (_sessions.containsKey(id)) {
        true => id,
        false => null,
      },
    )..setLocked(_locked);
    _phoneOf[id] = deviceId;
    _syncSound(deviceId);
    _handedOver.remove(id);
    if (host != null) {
      _inDesktop.add(id);
    }
    if (_screenOff.contains(deviceId)) {
      session.setPhoneScreenOff(true);
    }
    session.addListener(() => _onSession(deviceId, id, session));
    _notify();

    final opened = await opener(id, session);
    if (!opened) {
      await windowClosed(id);
      return;
    }

    // Recent are apps that opened, not those that only were asked for.
    await _feature.settings.addDesktopRecent(deviceId, app.packageName);
    _notify();
  }

  /// Closes the window [windowId] and brings its app to the front of the
  /// phone's own screen, once the phone has it back. Closing alone leaves
  /// it behind what the phone shows.
  Future<void> moveToPhone(String windowId) async {
    final session = _sessions[windowId];
    if (session == null) {
      return;
    }

    final deviceId = _phoneOf[windowId];
    await _close(windowId);
    // Waits for the close under way, whoever started it.
    await windowClosed(windowId);
    final shown = await session.showOnPhone().catchError((Object _) => false);
    if (deviceId == null || _disposed) {
      return;
    }

    // The window is gone already: the launcher says where the app went.
    if (!shown) {
      _leftBehind[deviceId] = session.app.label;
    }
    if (shown) {
      _leftBehind.remove(deviceId);
    }
    _notify();
  }

  /// Whether the window [windowId] is one of its phone's desktop's.
  bool isInDesktop(String windowId) => _inDesktop.contains(windowId);

  /// Whether the app of [windowId] can move out of its phone's desktop into
  /// a window of its own.
  bool canOpenOwnWindow(String windowId) =>
      openWindow != null && _inDesktop.contains(windowId);

  /// Whether the app of [windowId], in a window of its own, can move into
  /// its phone's desktop, which shows.
  bool canMoveToDesktop(String windowId) =>
      _sessions.containsKey(windowId) &&
      !_inDesktop.contains(windowId) &&
      _hosts.containsKey(_phoneOf[windowId]);

  /// Moves the app of [windowId] from its phone's desktop into a window of
  /// its own, or the other way with [toDesktop]. The phone keeps sending
  /// it: nothing starts again. False when it stayed where it was.
  Future<bool> moveWindow(String windowId, {required bool toDesktop}) async {
    final session = _sessions[windowId];
    final opener = switch (toDesktop) {
      true => _hosts[_phoneOf[windowId]]?.openWindow,
      false => openWindow,
    };
    if (session == null ||
        opener == null ||
        _inDesktop.contains(windowId) == toDesktop) {
      return false;
    }

    _handedOver.update(windowId, (left) => left + 1, ifAbsent: () => 1);
    await _close(windowId);
    if (toDesktop) {
      _inDesktop.add(windowId);
    }
    if (!toDesktop) {
      _inDesktop.remove(windowId);
      _onTop.remove(windowId);
    }
    // The desktop hid it as its window went.
    session.hidden = false;
    _notify();

    if (await opener(windowId, session)) {
      return true;
    }

    // Nowhere to go: the app goes back to the phone, as when its window
    // closes.
    _handedOver.remove(windowId);
    await windowClosed(windowId);
    return false;
  }

  /// The host of [windowId]'s phone, while its desktop shows that window.
  DesktopHost? _hostOf(String windowId) =>
      switch ((_phoneOf[windowId], _inDesktop.contains(windowId))) {
        (final deviceId?, true) => _hosts[deviceId],
        _ => null,
      };

  Future<void> _bringToFront(String windowId) async {
    if (_hostOf(windowId) case final host?) {
      await host.bringToFront(windowId);
      return;
    }

    await bringWindowToFront?.call(windowId);
  }

  Future<void> _close(String windowId) async {
    if (_hostOf(windowId) case final host?) {
      await host.close(windowId);
      return;
    }

    await closeWindow?.call(windowId);
  }

  /// The app [deviceId] got back from a window and couldn't bring to the
  /// front of its own screen: it is there, behind what the phone shows.
  String? leftBehindOn(String deviceId) => _leftBehind[deviceId];

  void dismissLeftBehind(String deviceId) {
    if (_leftBehind.remove(deviceId) != null) {
      _notify();
    }
  }

  /// Whether the window [windowId] stays above other apps' windows.
  bool isOnTop(String windowId) => _onTop.contains(windowId);

  Future<void> setOnTop(String windowId, {required bool onTop}) async {
    final keep = keepWindowOnTop;
    if (keep == null || !_sessions.containsKey(windowId)) {
      return;
    }

    if (onTop) {
      _onTop.add(windowId);
    }
    if (!onTop) {
      _onTop.remove(windowId);
    }
    _notify();
    await keep(windowId, onTop);
  }

  /// Whether the phone of the window [windowId] has its own screen off.
  bool isPhoneScreenOff(String windowId) =>
      _screenOff.contains(_phoneOf[windowId]);

  /// Turns the own screen of the phone of [windowId] off, or back on, for
  /// every window of that phone: it is one screen.
  void setPhoneScreenOff(String windowId, {required bool off}) {
    final deviceId = _phoneOf[windowId];
    if (deviceId == null) {
      return;
    }

    if (off) {
      _screenOff.add(deviceId);
    }
    if (!off) {
      _screenOff.remove(deviceId);
    }
    for (final session in _sessionsOf(deviceId)) {
      session.setPhoneScreenOff(off);
    }
    _notify();
  }

  Iterable<AppWindowSession> _sessionsOf(String deviceId) => [
    for (final MapEntry(:key, :value) in _sessions.entries)
      if (_phoneOf[key] == deviceId) value,
  ];

  /// The window [windowId] is going, and closes once [after] is done: an
  /// open of the same app meanwhile waits for it, not for a window that
  /// only looks open.
  Future<void> windowClosingAfter(String windowId, Future<void> after) async {
    final going = after.then((_) => windowClosed(windowId));
    _goingAway[windowId] = going;
    try {
      await going;
    } finally {
      if (identical(_goingAway[windowId], going)) {
        unawaited(_goingAway.remove(windowId));
      }
    }
  }

  /// The window [windowId] closed: its app goes back to the phone, or
  /// closes there after [closeAppWith]. Done once the phone has let the
  /// display go.
  Future<void> windowClosed(String windowId) async {
    // The window its app left: the app goes on in another.
    if (_handedOver[windowId] case final left?) {
      if (left <= 1) {
        _handedOver.remove(windowId);
      }
      if (left > 1) {
        _handedOver[windowId] = left - 1;
      }
      return;
    }

    _inDesktop.remove(windowId);
    final session = _sessions.remove(windowId);
    final deviceId = _phoneOf.remove(windowId);
    _drops.remove(windowId)?.dispose();
    _onTop.remove(windowId);
    if (deviceId != null) {
      _syncSound(deviceId);
    }
    if (session == null) {
      return _closing[windowId];
    }

    // One sending window fewer: the phone may have room again, and the
    // app it had none for may open now.
    final wasSending = _sent.remove(windowId);
    if (wasSending) {
      _freeRoom(deviceId);
    }

    _notify();
    final closing = _letGo(
      session,
      closeApp: _closingApps.remove(session),
    );
    _closing[windowId] = closing;
    await closing;
    // Its encoder is free only now: a limit learned meanwhile counted it.
    if (wasSending) {
      _freeRoom(deviceId);
      _notify();
    }
    _keepScreenOff(deviceId);
    if (identical(_closing[windowId], closing)) {
      unawaited(_closing.remove(windowId));
    }
  }

  void _freeRoom(String? deviceId) {
    _limits.remove(deviceId);
    _turnedAway.remove(deviceId);
    _limitEnds.remove(deviceId)?.cancel();
  }

  /// A window's display turns the phone's screen back on as it goes: the
  /// others of that phone turn it off again, and with none left it stays
  /// on.
  void _keepScreenOff(String? deviceId) {
    if (deviceId == null || !_screenOff.contains(deviceId)) {
      return;
    }

    final others = _sessionsOf(deviceId);
    if (others.isEmpty) {
      _screenOff.remove(deviceId);
      _notify();
      return;
    }

    for (final session in others) {
      session.setPhoneScreenOff(true);
    }
  }

  static Future<void> _letGo(
    AppWindowSession session, {
    required bool closeApp,
  }) async {
    if (closeApp) {
      await session.closeOnPhone();
    }
    await session.stop();
    session.dispose();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_featureChanges?.cancel());
    for (final sound in _sounds.values) {
      unawaited(sound.dispose());
    }
    _sounds.clear();
    for (final end in _limitEnds.values) {
      end.cancel();
    }
    _limitEnds.clear();
    for (final session in _sessions.values) {
      session.dispose();
    }

    _sessions.clear();
    _closingApps.clear();
    for (final drops in _drops.values) {
      drops.dispose();
    }

    _drops.clear();
    super.dispose();
  }

  /// A phone whose encoder had no room for one more app can send as many
  /// as were sending then: the next one past that is turned away before it
  /// starts, for a while.
  void _onSession(String deviceId, String id, AppWindowSession session) {
    if (!identical(_sessions[id], session)) {
      return;
    }

    if (session.phase == .opening || session.phase == .shown) {
      _sent.add(id);
    }

    if (session.phase == .busy) {
      // Turned away: its close frees nothing. Its window stays to say
      // why, until it is closed.
      _sent.remove(id);
      final sending = _sendingOn(deviceId);
      if (sending > 0) {
        _limits[deviceId] = (count: sending, since: _clock());
        _turnedAway[deviceId] = session.app.label;
        _limitEnds.remove(deviceId)?.cancel();
        _limitEnds[deviceId] = Timer(limitLasts, () {
          _limitEnds.remove(deviceId);
          _notify();
        });
      }
    }

    if (session.phase == .closedOnPhone) {
      unawaited(_close(id));
    }

    // Failed while sending, its window stays to say so, but its encoder
    // is free once it stops: the app turned away may open now.
    if (session.phase.isOver && _sent.remove(id)) {
      unawaited(_freeRoomAfter(deviceId, session));
    }

    _notify();
  }

  Future<void> _freeRoomAfter(
    String deviceId,
    AppWindowSession session,
  ) async {
    await session.stop();
    _freeRoom(deviceId);
    _notify();
  }

  bool _isFull(String deviceId) {
    final limit = _limits[deviceId];
    if (limit == null) {
      return false;
    }

    if (_clock().difference(limit.since) >= limitLasts) {
      _limits.remove(deviceId);
      return false;
    }

    return _sendingOn(deviceId) >= limit.count;
  }

  /// The windows of [deviceId] whose app the phone is sending: not those
  /// still starting, nor those over.
  int _sendingOn(String deviceId) => _sessions.entries
      .where(
        (entry) =>
            _phoneOf[entry.key] == deviceId &&
            (entry.value.phase == .opening || entry.value.phase == .shown),
      )
      .length;

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }
}
