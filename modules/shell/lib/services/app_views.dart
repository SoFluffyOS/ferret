import 'dart:async';
import 'dart:ui';

import 'package:core/core.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/active_navigator_key.dart';
import 'package:shell/services/tray_popover.dart';
import 'package:shell/services/window_menu_registry.dart';

/// The Flutter views Ferret draws on this device. Everywhere there is the
/// main one; on a Mac that is the menubar popover, and the desktop window
/// adds a second while it is open. On Windows and Linux it is the window, and the
/// tray popover is the second. Both show the same running app, each
/// with its own navigator, and this says which one the person is looking
/// at, so a prompt or a pushed page lands there.
class AppViews extends ChangeNotifier with WidgetsBindingObserver {
  AppViews({
    required FerretMenubar menubar,
    required SettingsStore settings,
    PlatformDispatcher? dispatcher,
    this.desktopWindow,
    this.trayPopover,
    void Function(ViewFocusEvent event)? focusView,
  }) : _menubar = menubar,
       _settings = settings,
       _dispatcher = dispatcher ?? PlatformDispatcher.instance,
       _focusView = focusView ?? WidgetsBinding.instance.handleViewFocusChanged;

  /// Settings key for when Ferret shows in the Dock: a [MenubarDockMode]
  /// by name.
  static const dockModeKey = 'shell.dock_icon';

  final FerretMenubar _menubar;
  final SettingsStore _settings;

  /// The Windows and Linux window, which may sit hidden in the tray.
  final DesktopWindow? desktopWindow;

  /// The popover under the tray icon, next to [desktopWindow].
  final TrayPopover? trayPopover;
  final PlatformDispatcher _dispatcher;

  /// Moves Flutter's keyboard focus into a view, back to what had it there.
  final void Function(ViewFocusEvent event) _focusView;
  final List<StreamSubscription<Object?>> _subscriptions = [];

  /// The navigator of the main view.
  final GlobalKey<NavigatorState> mainNavigatorKey = GlobalKey(
    debugLabel: 'main view',
  );

  /// The navigator of the view the person is looking at. Not for a widget:
  /// see [ActiveNavigatorKey].
  late final GlobalKey<NavigatorState> navigatorKey = ActiveNavigatorKey(
    () => activeNavigatorKey,
  );

  GlobalKey<NavigatorState> _windowNavigatorKey = GlobalKey();
  bool _canOpenWindow = false;
  int? _windowViewId;
  FlutterView? _window;
  bool _isWindowFocused = false;
  bool _isPopoverShown = false;
  bool _started = false;

  /// The view Ferret always has: the popover on a Mac, the app's window or
  /// screen elsewhere.
  FlutterView get main => _dispatcher.implicitView ?? _dispatcher.views.first;

  /// The desktop window's view while it is open. Next to a tray popover the
  /// window is the main view, which is always there.
  FlutterView? get window => switch (trayPopover) {
    null => _window,
    _ => main,
  };

  /// The navigator of the desktop window. On a Mac, each time the window
  /// opens it is a new one, starting at home.
  GlobalKey<NavigatorState> get windowNavigatorKey => switch (trayPopover) {
    null => _windowNavigatorKey,
    _ => mainNavigatorKey,
  };

  /// Whether Ferret has a desktop window to open next to a popover.
  bool get canOpenWindow => _canOpenWindow || trayPopover != null;

  bool get isWindowOpen => _window != null;

  /// Whether the Dock shows Ferret all the time, and not only while the
  /// window is open.
  bool get alwaysInDock => _dockMode == .always;

  /// The window when it is open, unless the popover is the one in front.
  GlobalKey<NavigatorState> get activeNavigatorKey {
    if (trayPopover case final popover? when popover.isShown) {
      return popover.navigatorKey;
    }

    if (_window == null) {
      return mainNavigatorKey;
    }

    if (_isPopoverShown && !_isWindowFocused) {
      return mainNavigatorKey;
    }

    return _windowNavigatorKey;
  }

  Future<void> start() async {
    if (_started || !_menubar.isSupported) {
      return;
    }

    _started = true;
    WidgetsBinding.instance.addObserver(this);
    _subscriptions
      ..add(_menubar.visibility.listen(_onPopoverVisibility))
      ..add(_menubar.windowEvents.listen(_onWindowEvent))
      ..add(_menubar.viewFocused.listen(_onViewFocused));
    _canOpenWindow = await _menubar.isWindowSupported();
    await _menubar.setDockMode(_dockMode);
    // After a hot restart the window is still there, with nobody drawing it.
    if (await _menubar.isWindowOpen()) {
      await openWindow();
    }

    notifyListeners();
  }

  /// Flutter has one keyboard focus for every view, and the Mac doesn't
  /// tell it which window has the keyboard: typing in a phone app's window
  /// would reach the field focused in another window.
  ///
  /// A new window can have the keyboard before its view is built, when the
  /// event would reach nobody: it is told again after the next frame,
  /// unless another window has the keyboard by then.
  void _onViewFocused(int viewId) {
    final event = ViewFocusEvent(
      viewId: viewId,
      state: ViewFocusState.focused,
      direction: ViewFocusDirection.undefined,
    );
    _lastFocusedView = viewId;
    windowMenus.focus(viewId);
    _focusView(event);
    SchedulerBinding.instance
      ..addPostFrameCallback((_) {
        if (_lastFocusedView == viewId) {
          _focusView(event);
        }
      })
      // A frame of its own: nothing else may draw one soon.
      ..scheduleFrame();
  }

  int? _lastFocusedView;

  /// The menus each window adds to the Mac's menu bar.
  final windowMenus = WindowMenuRegistry();

  @override
  void dispose() {
    if (_started) {
      WidgetsBinding.instance.removeObserver(this);
    }

    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    windowMenus.dispose();
    super.dispose();
  }

  /// Opens the desktop window, or brings it to the front.
  Future<void> openWindow() async {
    if (trayPopover != null) {
      await desktopWindow?.show();
      return;
    }

    final viewId = await _menubar.openWindow();
    if (viewId == null) {
      return;
    }

    _follow(viewId);
  }

  /// Opens the window for something that needs its room, and puts the
  /// popover away: the person asked for one place, not two.
  Future<void> moveToWindow() async {
    await openWindow();
    if (trayPopover case final popover? when popover.isShown) {
      await popover.hide();
    }

    if (_isPopoverShown) {
      await _menubar.hide();
    }
  }

  Future<void> closeWindow() => _menubar.closeWindow();

  /// Brings Ferret in front of the person: the window when it is open,
  /// otherwise the popover. An open tray popover is in front already.
  Future<void> reveal() async {
    if (trayPopover?.isShown ?? false) {
      return;
    }

    if (_window == null) {
      await desktopWindow?.show();
      await _menubar.show();
      return;
    }

    if (_isPopoverShown) {
      return;
    }

    await openWindow();
  }

  Future<void> setAlwaysInDock(bool always) async {
    final mode = switch (always) {
      true => MenubarDockMode.always,
      false => MenubarDockMode.whenWindowOpen,
    };
    await _settings.set(dockModeKey, mode.name);
    await _menubar.setDockMode(mode);
    notifyListeners();
  }

  /// Views come and go through the engine, a moment apart from the
  /// plugin's own events, so this is where the window's view really
  /// appears and disappears.
  @override
  void didChangeMetrics() => _syncWindow();

  MenubarDockMode get _dockMode =>
      MenubarDockMode.values.asNameMap()[_settings.get<String>(dockModeKey)] ??
      .whenWindowOpen;

  void _onPopoverVisibility(bool shown) => _isPopoverShown = shown;

  void _onWindowEvent(MenubarWindowEvent event) {
    switch (event) {
      case MenubarWindowOpened(:final viewId):
        _follow(viewId);
      case MenubarWindowFocusChanged(:final focused):
        _isWindowFocused = focused;
      case MenubarWindowClosed(:final viewId):
        _forget(viewId);
    }
  }

  void _follow(int viewId) {
    if (_windowViewId != viewId) {
      _windowViewId = viewId;
      _windowNavigatorKey = GlobalKey();
      _window = null;
    }

    _syncWindow();
  }

  void _forget(int viewId) {
    if (_windowViewId != viewId) {
      return;
    }

    _windowViewId = null;
    _isWindowFocused = false;
    if (_window == null) {
      return;
    }

    _window = null;
    notifyListeners();
  }

  void _syncWindow() {
    final viewId = _windowViewId;
    if (viewId == null) {
      return;
    }

    final view = _dispatcher.view(id: viewId);
    if (view == _window) {
      return;
    }

    if (view == null) {
      _forget(viewId);
      return;
    }

    _window = view;
    notifyListeners();
  }
}
