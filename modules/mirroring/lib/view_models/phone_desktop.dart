import 'dart:async';
import 'dart:convert';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/desktop_host.dart';
import 'package:mirroring/view_models/desktop_launcher.dart';
import 'package:mirroring/view_models/desktop_layout_store.dart';
import 'package:mirroring/view_models/desktop_view_model.dart';
import 'package:mirroring/view_models/phone_battery.dart';
import 'package:mirroring/view_models/phone_desktop_sound.dart';
import 'package:mirroring/view_models/phone_dock_media.dart';
import 'package:mirroring/view_models/phone_dock_notifications.dart';
import 'package:mirroring/view_models/phone_full.dart';

/// What the desktop window for [session] shows, with Ferret's window id
/// [id]; [close] closes that window, and [openAgain] opens the app in it
/// again, after it ended.
typedef PhoneWindowBuilder = Widget Function(
  String id,
  AppWindowSession session,
  VoidCallback close,
  VoidCallback openAgain,
);

/// One phone's Ferret Desktop: its launcher apps fill the dock and the
/// launcher, and each app it sends is a window of the desktop, on a
/// display of its own.
///
/// Opening an app goes through [DesktopViewModel], as a window of its own
/// would: it keeps count of what the phone can send at once and of recent
/// apps, and hands the app's session back here. A window that can't be
/// seen, minimized or with the whole desktop hidden, decodes nothing.
class PhoneDesktop extends ChangeNotifier
    implements ApplicationProvider, DesktopHost {
  PhoneDesktop(
    this._desktop, {
    required this.deviceId,
    required this.deviceName,
    required this.buildWindow,
    required this.buildSettings,
    this.saveDelay = defaultSaveDelay,
    PhoneNotifications? notifications,
    PhoneMedia? media,
    this.battery,
  }) : media = switch (media) {
         final phone? => PhoneDockMedia(phone, deviceId: deviceId),
         null => null,
       },
       launcher = _desktop.launcherFor(deviceId, deviceName),
       preferences = DesktopPreferences(
         // Light or dark as Ferret is, until the person picks one.
         theme: .automatic,
         wallpapers: FerretWallpapers.all,
         wallpaper: FerretWallpapers.tracks,
         snapshot: _desktop.feature.settings.desktopLook,
       ) {
    this.notifications = switch (notifications) {
      final phone? => PhoneDockNotifications(
        phone,
        deviceId: deviceId,
        deviceName: deviceName,
        media: this.media,
      ),
      null => null,
    };
    this.notifications?.onOpen = _openNotice;
    controller = DesktopController(
      this,
      store: DesktopLayoutStore(_desktop.feature.settings, deviceId),
    );
    if (_desktop.feature.settings.desktopOwn(deviceId) case final own?) {
      preferences.apply(own);
    }
    launcher.addListener(_launcherChanged);
    preferences.addListener(_lookChanged);
    // Another phone's desktop, open beside this one, changed the look.
    _otherLook = _desktop.feature.settings.desktopLookChanges.listen(
      _lookSaved,
    );
    _desktop.attachHost(deviceId, this);
  }

  /// The desktop's own Settings, beside the phone's apps. Package names
  /// have no colon, so no app of the phone takes it.
  static const settingsId = AppId('ferret:settings');

  /// How long the look waits after a change before it is saved, so a
  /// slider dragged across saves once.
  static const defaultSaveDelay = Duration(milliseconds: 400);

  final DesktopViewModel _desktop;
  final String deviceId;
  final String deviceName;

  /// What each app's window shows.
  final PhoneWindowBuilder buildWindow;

  /// What the Settings window shows.
  final Widget Function() buildSettings;

  final Duration saveDelay;

  /// The phone's notifications, in the dock; null where they don't come
  /// to this computer.
  late final PhoneDockNotifications? notifications;

  /// The phone's sound here, with its volume, in the notification panel.
  late final PhoneDesktopSound sound = PhoneDesktopSound(_desktop.feature);

  /// The phone's battery, in the dock. The desktop lets go of it.
  final PhoneBattery? battery;

  /// What the phone plays, at the top of the notification panel; null
  /// where media doesn't come to this computer.
  final PhoneDockMedia? media;

  /// The phone's apps, and opening them.
  final DesktopLauncher launcher;

  /// The desktop's windows.
  late final DesktopController controller;

  /// The look, the dock and the shortcuts, as Settings left them last,
  /// on any phone's desktop. The dock's apps aren't kept: they are each
  /// phone's favourites.
  final DesktopPreferences preferences;
  Timer? _save;
  StreamSubscription<String?>? _otherLook;

  /// Taking the look another desktop saved, which is no change to save.
  bool _taking = false;

  /// Sessions [DesktopViewModel] handed over, until their window takes
  /// them, by Ferret's window id.
  final Map<String, AppWindowSession> _arrived = {};

  /// Apps this desktop asked for, while they open, by Ferret's window id.
  final Set<String> _launching = {};

  /// Each app's desktop window, by Ferret's window id.
  final Map<String, WindowId> _windows = {};

  /// The windows waiting for the person to say whether their app closes,
  /// by Ferret's window id.
  final Set<String> _asking = {};

  /// Set by the UI: asks whether to close [app] on the phone, over its
  /// window [windowId], or over the desktop without one.
  Future<CloseAppAnswer> Function(PhoneApp app, {String? windowId})? askToClose;

  /// Set by the UI: asks whether to force stop [app] on the phone.
  Future<bool> Function(PhoneApp app)? askToForceStop;

  /// Whether the last layout came back; until then none is saved.
  bool _restored = false;
  Map<AppId, PhoneApp> _apps = const {};

  /// What the dock holds besides the favourites: the apps opened here
  /// lately and those open on the phone, as they were when its apps came.
  /// Taken once, so the dock doesn't shift as the phone changes.
  Set<String>? _inDock;
  bool _disposed = false;

  /// The app with [id] on the phone, if it has one.
  PhoneApp? appOf(AppId id) => _apps[id];

  /// The desktop's app id for [app].
  static AppId appIdOf(PhoneApp app) => AppId(app.packageName);

  /// How long what a notification opened has to come to the front of the
  /// phone's screen, and how often it is looked for there.
  static const openedWait = Duration(seconds: 3);
  static const openedPoll = Duration(milliseconds: 300);

  /// A notification clicked here opens as tapping it on the phone does: an
  /// app whose window is open shows it there; otherwise what it opened on
  /// the phone's screen comes over into a window.
  bool _openNotice(PhoneNotice notice) {
    unawaited(_bringNotice(notice));
    return true;
  }

  Future<void> _bringNotice(PhoneNotice notice) async {
    final notifications = this.notifications;
    if (notifications == null) {
      return;
    }

    final window = controller.windows
        .where((window) => window.app.id.value == notice.appPackage)
        .lastOrNull;
    if (window != null) {
      controller.activate(window.id);
      await notifications.openOnPhone(notice);
      return;
    }

    final before = await launcher.frontOnPhone();
    if (_disposed || !await notifications.openOnPhone(notice)) {
      return;
    }

    for (
      var waited = Duration.zero;
      waited < openedWait;
      waited += openedPoll
    ) {
      await Future<void>.delayed(openedPoll);
      if (_disposed) {
        return;
      }

      final front = await launcher.frontOnPhone();
      if (front != null && front.taskId != before?.taskId) {
        final app = launcher.appFor(front.packageName, label: notice.appName);
        await launcher.moveFromPhone(app, front);
        return;
      }
    }
  }

  /// Asks the phone for its apps.
  Future<void> start() => launcher.start();

  /// Whether to say where the phone's apps are: until the person closes
  /// that, or opens one, on any phone's desktop.
  bool get welcome => !_desktop.feature.settings.desktopWelcomed;

  /// Says no more where the apps are, on any phone's desktop.
  Future<void> dismissWelcome() async {
    if (!welcome) {
      return;
    }

    await _desktop.feature.settings.setDesktopWelcomed();
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  Iterable<Application> get applications => [
    for (final app in _apps.values)
      Application(
        appIdOf(app),
        app.label,
        pinnedByDefault:
            launcher.isFavourite(app) ||
            (_inDock?.contains(app.packageName) ?? false),
      ),
    Application(
      settingsId,
      'Settings',
      // The dock's tray opens it, and marks it open: it has no icon of its
      // own there.
      pinnedByDefault: false,
      docked: false,
      restorable: false,
      titleOf: () => platformMirroringL10n().desktopSettingsApp,
    ),
  ];

  @override
  Future<WindowSurface> launch(AppId id, WindowId window) async {
    if (id == settingsId) {
      return WindowSurface(buildSettings(), islands: true);
    }

    final app = _apps[id];
    if (app == null) {
      throw StateError('The phone has no app ${id.value}');
    }

    // The person found the apps.
    unawaited(dismissWelcome());

    final windowId = DesktopViewModel.windowId(deviceId, app.packageName);
    if (_arrived.remove(windowId) case final session?) {
      return _surface(windowId, window, session);
    }

    _launching.add(windowId);
    try {
      await launcher.open(app);
    } finally {
      _launching.remove(windowId);
    }
    final session = _arrived.remove(windowId);
    if (session == null) {
      // The window says so, with Retry for once one of the others closed.
      if (_desktop.turnedAwayOn(deviceId) == app.label) {
        throw PhoneFull(deviceName: deviceName, appName: app.label);
      }

      throw StateError('The phone sent no display for ${app.packageName}');
    }

    return _surface(windowId, window, session);
  }

  @override
  Future<bool> openWindow(String id, AppWindowSession session) async {
    if (_disposed) {
      return false;
    }

    _arrived[id] = session;
    if (_launching.contains(id)) {
      return true;
    }

    // Opened from elsewhere, such as a notification: a window of the
    // desktop opens for it and takes the session.
    final opened = controller.open(appIdOf(session.app));
    if (opened == null) {
      _arrived.remove(id);
      return false;
    }

    return true;
  }

  @override
  Future<void> bringToFront(String id) async {
    if (_windows[id] case final window?) {
      controller.activate(window);
    }
  }

  @override
  Future<void> close(String id) async {
    if (_windows[id] case final window?) {
      controller.close(window);
    }
  }

  WindowSurface _surface(
    String id,
    WindowId window,
    AppWindowSession session,
  ) {
    _windows[id] = window;

    return WindowSurface(
      buildWindow(
        id,
        session,
        () => controller.close(window),
        () => controller.relaunch(window),
      ),
      onVisibility: (visible) => session.hidden = !visible,
      onCloseRequest: () => _closeRequested(id, window, session),
      onDispose: () {
        if (_windows[id] == window) {
          _windows.remove(id);
        }
        unawaited(_desktop.windowClosed(id));
      },
    );
  }

  /// Closing an app's window closes the app on the phone too, once the
  /// person said so. Its window waits for the answer. One whose app ended
  /// closes at once: there is nothing left to close.
  bool _closeRequested(
    String id,
    WindowId window,
    AppWindowSession session,
  ) {
    if (session.phase.isOver ||
        !session.canCloseOnPhone ||
        askToClose == null) {
      return true;
    }

    if (!_desktop.askBeforeClosing) {
      _desktop.closeAppWith(id);
      return true;
    }

    if (_asking.add(id)) {
      unawaited(_askThenClose(id, window, session));
    }

    return false;
  }

  Future<void> _askThenClose(
    String id,
    WindowId window,
    AppWindowSession session,
  ) async {
    try {
      final close = await _confirmClose(session.app, windowId: id);
      // It went meanwhile, such as to the phone: that one keeps the app.
      if (!close ||
          _windows[id] != window ||
          !identical(_desktop.sessionFor(id), session)) {
        return;
      }

      _desktop.closeAppWith(id);
      controller.close(window);
    } finally {
      _asking.remove(id);
    }
  }

  /// Whether to close [app] on the phone: yes without asking once the
  /// person turned asking off.
  Future<bool> _confirmClose(PhoneApp app, {String? windowId}) async {
    if (!_desktop.askBeforeClosing) {
      return true;
    }

    final ask = askToClose;
    if (ask == null) {
      return false;
    }

    final answer = await ask(app, windowId: windowId);
    if (_disposed) {
      return false;
    }

    if (answer == .closeAndStopAsking) {
      await _desktop.setAskBeforeClosing(false);
    }

    return answer != .keep;
  }

  /// Closes [task] of [app], open on the phone's screen, as swiping it
  /// away from Recents does, once the person said so.
  Future<void> closeOnPhone(PhoneApp app, PhoneTask task) async {
    if (!await _confirmClose(app)) {
      return;
    }

    await launcher.closeOnPhone(task);
  }

  /// Stops all of [app] on the phone, services and all. Always asks
  /// first: what it was doing in the background stops too.
  Future<void> forceStop(PhoneApp app) async {
    final ask = askToForceStop;
    if (ask == null || !await ask(app) || _disposed) {
      return;
    }

    await launcher.forceStop(app);
  }

  void _lookChanged() {
    if (_taking) {
      return;
    }

    _save?.cancel();
    _save = Timer(saveDelay, _saveLook);
  }

  /// The look kept for every phone changed. This desktop takes it, and
  /// keeps its own dock's apps, unless it has a change of its own still to
  /// save: the latest change wins, and the others take it once saved.
  void _lookSaved(String? look) {
    if (_disposed || _save != null || look == null) {
      return;
    }

    if (look == lookOf(preferences)) {
      return;
    }

    _taking = true;
    try {
      preferences.apply(look);
    } finally {
      _taking = false;
    }
  }

  void _saveLook() {
    _save = null;
    final settings = _desktop.feature.settings;
    final own = ownOf(preferences);
    if (own != settings.desktopOwn(deviceId)) {
      unawaited(settings.setDesktopOwn(deviceId, own));
    }

    final look = lookOf(preferences);
    if (look == settings.desktopLook) {
      return;
    }

    unawaited(settings.setDesktopLook(look));
  }

  /// What each phone's desktop keeps as its own: the dock's apps and the
  /// icons on its wallpaper.
  static const _own = {'pinned', 'unpinned', 'desktop_icons'};

  /// [preferences] as every phone's desktop shares them: without what
  /// [ownOf] keeps.
  @visibleForTesting
  static String lookOf(DesktopPreferences preferences) {
    final json = _encoded(preferences)
      ..removeWhere((key, _) => _own.contains(key));

    return jsonEncode(json);
  }

  /// What this phone's desktop keeps as its own, apart from [lookOf].
  @visibleForTesting
  static String ownOf(DesktopPreferences preferences) {
    final json = _encoded(preferences)
      ..removeWhere((key, _) => key != 'version' && !_own.contains(key));

    return jsonEncode(json);
  }

  static Map<String, Object?> _encoded(DesktopPreferences preferences) =>
      switch (jsonDecode(preferences.encode())) {
        final Map<String, Object?> json => json,
        _ => <String, Object?>{},
      };

  void _launcherChanged() {
    final state = launcher.state;
    _apps = switch (state) {
      DesktopReady(:final apps) => {for (final app in apps) appIdOf(app): app},
      _ => const <AppId, PhoneApp>{},
    };
    if (state case DesktopReady(:final onPhone) when _inDock == null) {
      _inDock = {
        for (final app in launcher.recent) app.packageName,
        for (final open in onPhone) open.app.packageName,
      };
    }

    notifyListeners();
    // Once the phone's apps are known, the windows open where they were
    // when the desktop last closed: minimized ones stay so, and decode
    // nothing until they are looked at.
    if (state is DesktopReady && !_restored) {
      _restored = true;
      controller.restoreLayout();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _desktop.detachHost(deviceId, this);
    unawaited(_otherLook?.cancel());
    launcher
      ..removeListener(_launcherChanged)
      ..dispose();
    // Kept for next time; a desktop that never got its apps keeps the
    // layout it had.
    if (_restored) {
      controller.saveLayout();
    }
    // Closing the windows gives every app back to the phone.
    controller.dispose();
    // A change still waiting is kept.
    if (_save case final save?) {
      save.cancel();
      _saveLook();
    }
    preferences
      ..removeListener(_lookChanged)
      ..dispose();
    for (final id in _arrived.keys) {
      unawaited(_desktop.windowClosed(id));
    }
    _arrived.clear();
    notifications?.dispose();
    media?.dispose();
    battery?.dispose();
    sound.dispose();
    super.dispose();
  }
}
