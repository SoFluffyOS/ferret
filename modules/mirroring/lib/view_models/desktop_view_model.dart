import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:mirroring/feature/mirroring_feature.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';

/// Opens [session] in a window of its own, with [id], titled with its
/// app's name. False when no window could open.
typedef AppWindowOpener = Future<bool> Function(
  String id,
  AppWindowSession session,
);

/// Ferret Desktop: a phone's apps in a launcher, and each one opened in a
/// window of its own on this computer, the phone's screen left free.
class DesktopViewModel extends ChangeNotifier {
  DesktopViewModel(this._feature, {Duration taskPoll = defaultTaskPoll})
    : _taskPoll = taskPoll;

  static const defaultTaskPoll = Duration(seconds: 3);

  final MirroringFeature _feature;
  final Duration _taskPoll;

  /// Set by the UI: opens one app's window.
  AppWindowOpener? openWindow;

  /// Set by the UI: shows the launcher for a phone, from wherever Desktop
  /// was asked for, such as the stage's More.
  void Function(String deviceId, String deviceName)? showLauncher;

  /// Set by the UI: brings the window [id] forward, or closes it.
  Future<void> Function(String id)? bringWindowToFront;
  Future<void> Function(String id)? closeWindow;

  String? _deviceId;
  String _deviceName = '';
  DesktopLauncherState _state = const DesktopLoading();
  String _query = '';
  Timer? _poll;
  bool _disposed = false;
  int _loads = 0;

  /// The apps whose windows are open, by window id.
  final Map<String, AppWindowSession> _sessions = {};

  /// The most apps each phone sent at once before its encoder said no.
  final Map<String, int> _limits = {};

  /// The app the phone had no room for, to say so.
  String? _limitReachedFor;

  String? get deviceId => _deviceId;
  String get deviceName => _deviceName;
  DesktopLauncherState get state => _state;
  String get query => _query;

  /// The app last turned away because the phone sends as many as it can.
  String? get limitReachedFor => _limitReachedFor;

  DesktopScale get scale => _feature.settings.desktopScale;

  Future<void> setScale(DesktopScale scale) async {
    await _feature.settings.setDesktopScale(scale);
    _notify();
  }

  /// How many app windows are open, of every phone.
  int get openWindows => _sessions.length;

  /// Opens what the search found first: Enter in the search field.
  Future<void> openFirstResult() async {
    final first = results.firstOrNull;
    if (first == null || _query.trim().isEmpty) {
      return;
    }

    await open(first);
  }

  void dismissLimit() {
    _limitReachedFor = null;
    _notify();
  }

  /// The window id of [packageName] on the phone [deviceId].
  static String windowId(String deviceId, String packageName) =>
      'desktop.$deviceId.$packageName';

  /// Whether [app] of the launcher's phone has its window open.
  bool isOpen(PhoneApp app) {
    final deviceId = _deviceId;
    if (deviceId == null) {
      return false;
    }

    return _sessions.containsKey(windowId(deviceId, app.packageName));
  }

  AppWindowSession? sessionFor(String windowId) => _sessions[windowId];

  List<PhoneApp> get favourites => _appsFor(
    _feature.settings.desktopFavourites(_deviceId ?? ''),
  );

  List<PhoneApp> get recent =>
      _appsFor(_feature.settings.desktopRecent(_deviceId ?? ''));

  bool isFavourite(PhoneApp app) => _feature.settings
      .desktopFavourites(_deviceId ?? '')
      .contains(app.packageName);

  /// What the search finds, best first: names that start with it, then
  /// names with a word that does, then the rest that contain it. A search
  /// with a dot looks at package names too, such as `com.android`.
  List<PhoneApp> get results {
    final query = _query.trim().toLowerCase();
    final apps = switch (_state) {
      DesktopReady(:final apps) => apps,
      _ => const <PhoneApp>[],
    };
    if (query.isEmpty) {
      return apps;
    }

    int rank(PhoneApp app) {
      final label = app.label.toLowerCase();
      if (label.startsWith(query)) {
        return 0;
      }

      if (label.split(' ').any((word) => word.startsWith(query))) {
        return 1;
      }

      return 2;
    }

    final found = [
      for (final app in apps)
        if (app.label.toLowerCase().contains(query) ||
            (query.contains('.') && app.packageName.contains(query)))
          app,
    ];
    found.sort((a, b) => rank(a).compareTo(rank(b)));
    return found;
  }

  /// Opens the launcher for the phone [deviceId], and keeps looking at
  /// what is open on it while it stays open.
  Future<void> openLauncher(String deviceId, String deviceName) async {
    _deviceId = deviceId;
    _deviceName = deviceName;
    _query = '';
    _limitReachedFor = null;
    _state = const DesktopLoading();
    _notify();
    await refresh();
    _poll?.cancel();
    _poll = Timer.periodic(_taskPoll, (_) => unawaited(_refreshOnPhone()));
  }

  /// The launcher went away: no more looking at the phone.
  void closeLauncher() {
    _poll?.cancel();
    _poll = null;
  }

  void search(String query) {
    _query = query;
    _notify();
  }

  Future<void> refresh() async {
    final deviceId = _deviceId;
    if (deviceId == null) {
      return;
    }

    final load = ++_loads;
    final reach = _reach(deviceId);
    if (reach == null) {
      _set(load, const DesktopNeedsCable());
      return;
    }

    final support = await reach.route.appDisplaySupport(reach.target);
    if (support case AppDisplayNeedsAndroid10(:final sdk)) {
      _set(load, DesktopNeedsAndroid10(sdk));
      return;
    }

    if (support is AppDisplayUnreachable) {
      _set(load, const DesktopNeedsCable());
      return;
    }

    final withIcons = await _feature.launcherAppsOf(deviceId);
    final apps = switch (withIcons) {
      final known? when known.isNotEmpty => known,
      _ => await reach.route.apps(reach.target),
    };
    if (apps.isEmpty) {
      _set(load, const DesktopNoApps());
      return;
    }

    final sorted = [...apps]
      ..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
    _set(
      load,
      DesktopReady(apps: sorted, onPhone: await _onPhone(reach, sorted)),
    );
  }

  Future<void> setFavourite(PhoneApp app, {required bool favourite}) async {
    final deviceId = _deviceId;
    if (deviceId == null) {
      return;
    }

    await _feature.settings.setDesktopFavourite(
      deviceId,
      app.packageName,
      favourite: favourite,
    );
    _notify();
  }

  /// Opens [app] in a window of its own. An app already open on the phone
  /// moves over with what it was doing; one whose window is open comes to
  /// the front.
  Future<void> open(PhoneApp app) => _open(app, OpenApp(app.packageName));

  /// Moves [task], open on the phone's screen, into a window.
  Future<void> moveFromPhone(PhoneApp app, PhoneTask task) =>
      _open(app, MoveTask(task.rootTaskId, app.packageName));

  /// The window [windowId] closed: its app goes back to the phone.
  Future<void> windowClosed(String windowId) async {
    final session = _sessions.remove(windowId);
    if (session == null) {
      return;
    }

    _notify();
    await session.stop();
    session.dispose();
  }

  @override
  void dispose() {
    _disposed = true;
    _poll?.cancel();
    for (final session in _sessions.values) {
      session.dispose();
    }

    _sessions.clear();
    super.dispose();
  }

  Future<void> _open(PhoneApp app, AppToShow show) async {
    final deviceId = _deviceId;
    final opener = openWindow;
    if (deviceId == null || opener == null) {
      return;
    }

    final id = windowId(deviceId, app.packageName);
    if (_sessions.containsKey(id)) {
      await bringWindowToFront?.call(id);
      return;
    }

    final limit = _limits[deviceId];
    if (limit != null && _openFor(deviceId) >= limit) {
      _limitReachedFor = app.label;
      _notify();
      return;
    }

    final reach = _reach(deviceId);
    if (reach == null) {
      _set(_loads, const DesktopNeedsCable());
      return;
    }

    _limitReachedFor = null;
    final session = AppWindowSession(
      app: app,
      show: show,
      target: reach.target,
      route: reach.route,
      createDecoder: _feature.createDecoder,
      codecs: _feature.codecs,
      writeClipboard: _feature.putCopied,
    );
    _sessions[id] = session;
    session.addListener(() => _onSession(deviceId, id, session));
    unawaited(_feature.settings.addDesktopRecent(deviceId, app.packageName));
    _notify();

    final opened = await opener(id, session);
    if (!opened) {
      await windowClosed(id);
    }
  }

  /// A phone whose encoder said no to one more app can send as many as
  /// were open: the next one past that is turned away before it starts.
  void _onSession(String deviceId, String id, AppWindowSession session) {
    if (!identical(_sessions[id], session)) {
      return;
    }

    if (session.phase == .busy) {
      final others = _openFor(deviceId) - 1;
      if (others > 0) {
        _limits[deviceId] = others;
        _limitReachedFor = session.app.label;
        unawaited(closeWindow?.call(id));
      }
    }

    if (session.phase == .closedOnPhone) {
      unawaited(closeWindow?.call(id));
    }

    _notify();
  }

  int _openFor(String deviceId) =>
      _sessions.keys.where((id) => id.startsWith('desktop.$deviceId.')).length;

  Future<void> _refreshOnPhone() async {
    final deviceId = _deviceId;
    final state = _state;
    if (deviceId == null || state is! DesktopReady) {
      return;
    }

    final reach = _reach(deviceId);
    if (reach == null) {
      return;
    }

    final onPhone = await _onPhone(reach, state.apps);
    if (_deviceId != deviceId || _disposed) {
      return;
    }

    _state = DesktopReady(apps: state.apps, onPhone: onPhone);
    _notify();
  }

  Future<List<({PhoneApp app, PhoneTask task})>> _onPhone(
    ({AppDisplayRoute route, MirrorTarget target}) reach,
    List<PhoneApp> apps,
  ) async {
    final List<PhoneTask> tasks;
    try {
      tasks = await reach.route.tasks(reach.target);
    } on Object {
      return const [];
    }

    final byPackage = {for (final app in apps) app.packageName: app};
    return [
      // A task that shares its root, such as half of a split screen, would
      // take the rest along: it isn't offered.
      for (final task in tasks)
        if (task.onPhone && task.movesAlone)
          if (byPackage[task.packageName] case final app?)
            (app: app, task: task),
    ];
  }

  /// The cable's way to the phone [deviceId], paired or not, when its
  /// route can make displays of an app's own.
  ({AppDisplayRoute route, MirrorTarget target})? _reach(String deviceId) {
    final routes = _feature.routes;
    if (routes == null) {
      return null;
    }

    final target =
        routes.cableTargetFor(deviceId) ??
        routes.targets.where((target) => target.id == deviceId).firstOrNull;
    if (target == null) {
      return null;
    }

    if (routes.routeFor(target) case final AppDisplayRoute route) {
      return (route: route, target: target);
    }

    return null;
  }

  List<PhoneApp> _appsFor(List<String> packages) {
    final apps = switch (_state) {
      DesktopReady(:final apps) => apps,
      _ => const <PhoneApp>[],
    };
    final byPackage = {for (final app in apps) app.packageName: app};
    return [
      for (final packageName in packages) ?byPackage[packageName],
    ];
  }

  void _set(int load, DesktopLauncherState state) {
    if (load != _loads || _disposed) {
      return;
    }

    _state = state;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }
}
