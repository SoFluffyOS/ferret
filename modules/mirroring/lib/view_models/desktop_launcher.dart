import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/view_models/desktop_view_model.dart';

/// Ferret Desktop's launcher for one phone, on one page: its apps, what is
/// open on it, the search. Two launchers for two phones never mix. What
/// is open in windows is the [DesktopViewModel]'s, shared by all.
class DesktopLauncher extends ChangeNotifier {
  DesktopLauncher(
    this._desktop, {
    required this.deviceId,
    required this.deviceName,
  }) {
    _desktop.addListener(_notify);
  }

  final DesktopViewModel _desktop;
  final String deviceId;
  final String deviceName;

  DesktopLauncherState _state = const DesktopLoading();
  String _query = '';
  Timer? _poll;
  int _loads = 0;
  bool _lookingOnPhone = false;
  bool _disposed = false;

  DesktopLauncherState get state => _state;
  String get query => _query;

  /// The app this phone last had no room for.
  String? get limitReachedFor => _desktop.turnedAwayOn(deviceId);

  void dismissLimit() => _desktop.dismissTurnedAway(deviceId);

  /// The app moved back to this phone that didn't come to its front.
  String? get leftBehind => _desktop.leftBehindOn(deviceId);

  void dismissLeftBehind() => _desktop.dismissLeftBehind(deviceId);

  bool isOpen(PhoneApp app) => _desktop.isOpen(deviceId, app);

  /// How many app windows are open, of every phone.
  int get openWindows => _desktop.openWindows;

  List<PhoneApp> get favourites =>
      _appsFor(_settings.desktopFavourites(deviceId));

  List<PhoneApp> get recent => _appsFor(_settings.desktopRecent(deviceId));

  bool isFavourite(PhoneApp app) =>
      _settings.desktopFavourites(deviceId).contains(app.packageName);

  /// What the search finds, best first: names that start with it, then
  /// names with a word that does, then the rest that contain it. A search
  /// with a dot looks at package names too, such as `com.android`.
  List<PhoneApp> get results {
    final query = _query.trim().toLowerCase();
    final apps = _apps;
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
            (query.contains('.') &&
                app.packageName.toLowerCase().contains(query)))
          app,
    ];
    found.sort((a, b) => rank(a).compareTo(rank(b)));
    return found;
  }

  /// Looks at the phone, and keeps looking at what is open on it until
  /// the launcher goes.
  Future<void> start() async {
    await refresh();
    if (_disposed) {
      return;
    }

    _poll?.cancel();
    _poll = Timer.periodic(
      _desktop.taskPoll,
      (_) => unawaited(_refreshOnPhone()),
    );
  }

  void search(String query) {
    _query = query;
    _notify();
  }

  /// Asks the phone again. A newer ask, or the launcher going, makes an
  /// older one's answer count for nothing.
  Future<void> refresh() async {
    final load = ++_loads;
    try {
      await _look(load);
    } on Object catch (error) {
      printWarning('Looking at a phone for Desktop failed', error);
      _set(load, const DesktopUnreachable());
    }
  }

  Future<void> _look(int load) async {
    final decodes = await _desktop.feature.decodesH264();
    if (!_isCurrent(load)) {
      return;
    }

    if (!decodes) {
      _set(load, DesktopNeedsDecoder(package: DecoderMissing.here().package));
      return;
    }

    final reach = _reach();
    if (reach == null) {
      _set(load, const DesktopNeedsCable());
      return;
    }

    final support = await reach.route.appDisplaySupport(reach.target);
    if (!_isCurrent(load)) {
      return;
    }

    if (support case AppDisplayNeedsAndroid10(:final sdk)) {
      _set(load, DesktopNeedsAndroid10(sdk));
      return;
    }

    if (support is AppDisplayUnreachable) {
      _set(load, const DesktopNeedsCable());
      return;
    }

    final withIcons = await _desktop.feature.launcherAppsOf(deviceId);
    if (!_isCurrent(load)) {
      return;
    }

    final apps = switch (withIcons) {
      final known? when known.isNotEmpty => known,
      _ => await reach.route.apps(reach.target),
    };
    if (!_isCurrent(load)) {
      return;
    }

    if (apps.isEmpty) {
      _set(load, const DesktopNoApps());
      return;
    }

    final sorted = [...apps]
      ..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
    final onPhone = await _onPhone(reach, sorted);
    _set(load, DesktopReady(apps: sorted, onPhone: onPhone));
  }

  Future<void> setFavourite(PhoneApp app, {required bool favourite}) async {
    await _settings.setDesktopFavourite(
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

  /// The task in front of the phone's own screen, or null when there is
  /// none it could hand over, or it can't be known.
  Future<PhoneTask?> frontOnPhone() async {
    final reach = _reach();
    if (reach == null) {
      return null;
    }

    try {
      final tasks = await reach.route.tasks(reach.target);
      return tasks
          .where((task) => task.onPhone && task.visible && task.movesAlone)
          .firstOrNull;
    } on Object {
      return null;
    }
  }

  /// The phone's app [packageName], as the launcher knows it, or by the
  /// name [label] when it has no launcher icon.
  PhoneApp appFor(String packageName, {required String label}) {
    if (_state case DesktopReady(:final apps)) {
      for (final app in apps) {
        if (app.packageName == packageName) {
          return app;
        }
      }
    }

    return PhoneApp(packageName: packageName, label: label);
  }

  /// Whether apps open on the phone can be closed from here.
  bool get canCloseOnPhone => _closing() != null;

  /// Closes [task], open on the phone's screen, as swiping it away from
  /// Recents does. False when it stayed.
  Future<bool> closeOnPhone(PhoneTask task) => _closeWith(
    (route, target) => route.closeTask(target, task),
  );

  /// Stops all of [app] on the phone, services and all, as Force stop in
  /// its app info does. False when it couldn't.
  Future<bool> forceStop(PhoneApp app) => _closeWith(
    (route, target) => route.forceStop(target, app.packageName),
  );

  Future<bool> _closeWith(
    Future<bool> Function(AppClosingRoute route, MirrorTarget target) close,
  ) async {
    final closing = _closing();
    if (closing == null) {
      return false;
    }

    final bool closed;
    try {
      closed = await close(closing.route, closing.target);
    } on Object catch (error) {
      printWarning('Closing an app on the phone failed', error.runtimeType);
      return false;
    }

    // The list goes without it at once, not at the next look.
    await _refreshOnPhone();
    return closed;
  }

  ({AppClosingRoute route, MirrorTarget target})? _closing() {
    if (_reach() case (
      route: final AppClosingRoute route,
      target: final target,
    )) {
      return (route: route, target: target);
    }

    return null;
  }

  /// Opens what the search found first: Enter in the search field.
  Future<void> openFirstResult() async {
    final first = results.firstOrNull;
    if (first == null || _query.trim().isEmpty) {
      return;
    }

    await open(first);
  }

  @override
  void dispose() {
    _disposed = true;
    _loads++;
    _poll?.cancel();
    _desktop.removeListener(_notify);
    super.dispose();
  }

  MirroringSettings get _settings => _desktop.feature.settings;

  List<PhoneApp> get _apps => switch (_state) {
    DesktopReady(:final apps) => apps,
    _ => const <PhoneApp>[],
  };

  Future<void> _open(PhoneApp app, AppToShow show) async {
    final reach = _reach();
    if (reach == null) {
      // What a look still under way says comes too late.
      _set(++_loads, const DesktopNeedsCable());
      return;
    }

    await _desktop.open(
      deviceId: deviceId,
      app: app,
      show: show,
      route: reach.route,
      target: reach.target,
    );
  }

  /// One look at a time: a slow one that answered after a newer one would
  /// put back what was open before.
  Future<void> _refreshOnPhone() async {
    final load = _loads;
    final state = _state;
    final reach = _reach();
    if (state is! DesktopReady || reach == null || _lookingOnPhone) {
      return;
    }

    _lookingOnPhone = true;
    try {
      // An app installed or removed since: the launcher reads them again.
      if (await _appsChanged(reach)) {
        unawaited(refresh());
        return;
      }

      final onPhone = await _onPhone(reach, state.apps);
      // A refresh that came meanwhile brought newer apps: this look is
      // about the old ones.
      if (!identical(_state, state)) {
        return;
      }

      _set(load, DesktopReady(apps: state.apps, onPhone: onPhone));
    } finally {
      _lookingOnPhone = false;
    }
  }

  /// The packages with a launcher icon when last seen.
  Set<String>? _packages;

  Future<bool> _appsChanged(
    ({AppDisplayRoute route, MirrorTarget target}) reach,
  ) async {
    final Set<String> packages;
    try {
      packages = await reach.route.launcherPackages(reach.target);
    } on Object {
      return false;
    }

    final seen = _packages;
    _packages = packages;
    return seen != null && !setEquals(seen, packages);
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

  /// The cable's way to this phone, paired or not, when its route can make
  /// displays of an app's own.
  ({AppDisplayRoute route, MirrorTarget target})? _reach() {
    final routes = _desktop.feature.routes;
    if (routes == null) {
      return null;
    }

    // A paired phone only when Ferret on it said which it is: another phone
    // of the same name must never get its apps. A stranger by its serial.
    final target =
        routes.provenCableTargetFor(deviceId) ??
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
    final byPackage = {for (final app in _apps) app.packageName: app};
    return [for (final packageName in packages) ?byPackage[packageName]];
  }

  bool _isCurrent(int load) => load == _loads && !_disposed;

  void _set(int load, DesktopLauncherState state) {
    if (!_isCurrent(load)) {
      return;
    }

    // The search goes with the list: the field starts empty when it is
    // back.
    if (state is! DesktopReady) {
      _query = '';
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
