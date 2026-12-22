import 'dart:async';
import 'dart:ui';

import 'package:ferret_system/src/desktop/tray_menu_item.dart';
import 'package:flutter/services.dart';

/// The Windows and Linux window, which the app's own runner draws: whether
/// closing it hides Ferret to the tray or quits, showing and hiding it, and
/// the runner's tray icon on Windows. The runner keeps the window's size
/// and place between runs by itself.
///
/// Runner methods: `window.setHideOnClose {value}`, `window.show`,
/// `window.hide`, `window.toggle`, `window.quit`, `window.startedHidden`,
/// `window.isVisible` (Windows),
/// `tray.set {tooltip, items}` (Windows), `tray.remove` (Windows),
/// `popover.setEnabled {value}`, `popover.adopt {handle, width, height}`,
/// `popover.hide`, `popover.setHeldOpen {value}` and `tray.click {x, y}`
/// (Linux).
/// Runner calls: `window.closedToTray`, `window.visible {value}`
/// (Windows), `view.focus {view, value}` (Linux), `tray.select {id}`,
/// `popover.wanted`, `popover.visible {value}`. Clicking the tray icon
/// opens or closes the popover, or without one the window, in the runner
/// itself (on Linux once [trayClicked] tells it); only the first click asks for the popover's window.
class DesktopWindow {
  factory DesktopWindow() =>
      _instance ??= DesktopWindow.withChannel(const MethodChannel(channelName));

  DesktopWindow.withChannel(this._channel) {
    _channel.setMethodCallHandler(_onCall);
  }

  static const channelName = 'io.sofluffy.ferret/desktop';

  static DesktopWindow? _instance;

  final MethodChannel _channel;
  final StreamController<void> _closedToTray = .broadcast();
  final StreamController<bool> _visibility = .broadcast();
  final StreamController<ViewFocusEvent> _viewFocus = .broadcast();
  final StreamController<String> _traySelections = .broadcast();
  final StreamController<void> _popoverWanted = .broadcast();
  final StreamController<bool> _popoverVisibility = .broadcast();

  /// The window was closed and Ferret stayed in the tray.
  Stream<void> get closedToTray => _closedToTray.stream;

  /// Whether the window shows, neither hidden nor minimized, each time it
  /// changes (Windows).
  Stream<bool> get visibility => _visibility.stream;

  /// One of Ferret's windows got the keyboard or lost it (Linux).
  Stream<ViewFocusEvent> get viewFocus => _viewFocus.stream;

  /// A line of the runner's tray menu was picked, by its id (Windows).
  Stream<String> get traySelections => _traySelections.stream;

  /// The tray icon was clicked and the popover has no window yet.
  Stream<void> get popoverWanted => _popoverWanted.stream;

  /// Whether the tray popover shows, each time it changes.
  Stream<bool> get popoverVisibility => _popoverVisibility.stream;

  /// Closing the window hides it when [hide] is true, and quits otherwise.
  Future<void> setHideOnClose(bool hide) =>
      _call('window.setHideOnClose', {'value': hide});

  Future<void> show() => _call('window.show');

  Future<void> hide() => _call('window.hide');

  /// Hides the window when it is in front, shows it otherwise.
  Future<void> toggle() => _call('window.toggle');

  /// Remembers the window's place and ends Ferret.
  Future<void> quit() => _call('window.quit');

  /// Whether Ferret was started with `--hidden`, as autostart does, so the
  /// window stayed hidden.
  Future<bool> startedHidden() async =>
      await _value<bool>('window.startedHidden') ?? false;

  /// Whether the window shows now, neither hidden nor minimized. True where
  /// the runner can't say.
  Future<bool> isVisible() async =>
      await _value<bool>('window.isVisible') ?? true;

  /// Shows or updates the runner's tray icon. False where there is none.
  Future<bool> setTray(String tooltip, List<TrayMenuItem> items) async =>
      await _value<bool>('tray.set', {
        'tooltip': tooltip,
        'items': [for (final item in items) item.toMap()],
      }) ??
      false;

  /// The tray icon Dart draws on Linux was clicked, [at] where its panel
  /// says, or zero.
  Future<void> trayClicked(Offset at) =>
      _call('tray.click', {'x': at.dx.round(), 'y': at.dy.round()});

  Future<void> removeTray() => _call('tray.remove');

  /// Clicking the tray icon opens a popover when [enabled], and shows or
  /// hides the window otherwise. Either way the runner lets go of a
  /// popover it had.
  Future<void> setPopoverEnabled(bool enabled) =>
      _call('popover.setEnabled', {'value': enabled});

  /// Makes the window [handle], not shown yet, the tray popover, of [size]
  /// in points. False when the runner couldn't.
  Future<bool> adoptPopover(int handle, Size size) async =>
      await _value<bool>('popover.adopt', {
        'handle': handle,
        'width': size.width.round(),
        'height': size.height.round(),
      }) ??
      false;

  Future<void> hidePopover() => _call('popover.hide');

  /// Keeps the popover open while something else has the focus.
  Future<void> setPopoverHeldOpen(bool heldOpen) =>
      _call('popover.setHeldOpen', {'value': heldOpen});

  Future<void> _call(String method, [Object? arguments]) async {
    await _value<Object>(method, arguments);
  }

  /// A runner from before these methods simply doesn't answer, so
  /// everything here does nothing there.
  Future<T?> _value<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<Object?> _onCall(MethodCall call) async {
    switch (call.method) {
      case 'window.closedToTray':
        _closedToTray.add(null);
      case 'window.visible':
        if (call.arguments case {'value': final bool isVisible}) {
          _visibility.add(isVisible);
        }
      case 'view.focus':
        if (call.arguments case {
          'view': final int viewId,
          'value': final bool isFocused,
        }) {
          _viewFocus.add(
            ViewFocusEvent(
              viewId: viewId,
              state: switch (isFocused) {
                true => .focused,
                false => .unfocused,
              },
              direction: .undefined,
            ),
          );
        }
      case 'popover.wanted':
        _popoverWanted.add(null);
      case 'popover.visible':
        if (call.arguments case {'value': final bool isVisible}) {
          _popoverVisibility.add(isVisible);
        }
      case 'tray.select':
        if (call.arguments case {'id': final String id}) {
          _traySelections.add(id);
        }
    }

    return null;
  }
}
