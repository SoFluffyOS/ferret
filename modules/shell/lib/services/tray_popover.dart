import 'dart:async';
import 'dart:ui';

import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/engine_window.dart';
import 'package:shell/services/engine_windows.dart';

/// The small window a click on the tray icon opens on Windows and Linux, as
/// the menubar popover on a Mac: one more view of the running app, next to its window,
/// with a navigator of its own.
///
/// Flutter makes the window at the first click, and the runner takes it
/// over: it puts it by the icon, and shows and hides it. It stays built
/// while hidden, so it opens at once and on the page it was left on.
class TrayPopover extends ChangeNotifier {
  TrayPopover({required EngineWindows windows, required DesktopWindow desktop})
    : _windows = windows,
      _desktop = desktop;

  /// The Mac popover's size, in points.
  static const size = Size(380, 560);

  final EngineWindows _windows;
  final DesktopWindow _desktop;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey(
    debugLabel: 'tray popover',
  );

  EngineWindow? _window;
  FlutterView? _view;
  bool _isShown = false;
  bool _isOpening = false;

  /// Where the popover is drawn, once it was opened.
  FlutterView? get view => _view;

  /// Whether the popover is open.
  bool get isShown => _isShown;

  Future<void> start() async {
    _subscriptions
      ..add(_desktop.popoverWanted.listen((_) => unawaited(_open())))
      ..add(_desktop.popoverVisibility.listen(_onVisibility));
    await _desktop.setPopoverEnabled(true);
  }

  Future<void> hide() => _desktop.hidePopover();

  /// Keeps the popover open while something else takes the focus for a
  /// moment, such as the Windows Hello prompt.
  Future<void> setHeldOpen(bool heldOpen) =>
      _desktop.setPopoverHeldOpen(heldOpen);

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    final window = _window;
    _window = null;
    _view = null;
    window?.close();
    super.dispose();
  }

  /// The view is drawn only once the runner has the window: Flutter shows a
  /// window at its first frame, which must be the popover already.
  Future<void> _open() async {
    if (_isOpening || _window != null) {
      return;
    }

    _isOpening = true;
    final isReady = await _create();
    _isOpening = false;

    if (!isReady) {
      await _giveUp();
      return;
    }

    _view = _window?.view;
    notifyListeners();
  }

  Future<bool> _create() async {
    late final EngineWindow? window;
    window = _windows.open(
      title: 'Ferret',
      size: size,
      minimumSize: Size.zero,
      onClosed: () => _forget(window),
    );
    final handle = window?.handle;
    if (window == null || handle == null) {
      window?.close();
      return false;
    }

    _window = window;
    final isAdopted = await _desktop.adoptPopover(handle, size);

    return isAdopted && _window == window;
  }

  /// The icon goes back to showing and hiding Ferret's window.
  Future<void> _giveUp() async {
    final window = _window;
    _window = null;
    window?.close();

    await _desktop.setPopoverEnabled(false);
    await _desktop.show();
  }

  void _onVisibility(bool isShown) {
    if (isShown == _isShown) {
      return;
    }

    _isShown = isShown;
    notifyListeners();
  }

  void _forget(EngineWindow? window) {
    if (_window == null || !identical(_window, window)) {
      return;
    }

    _window = null;
    _view = null;
    _isShown = false;
    notifyListeners();
  }
}
