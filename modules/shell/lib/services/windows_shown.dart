import 'dart:async';

import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/services/feature_window_host.dart';
import 'package:shell/services/tray_popover.dart';

/// Whether any of Ferret's windows is in front of the person on Windows:
/// its own, the tray popover, or one a feature opened (such as a phone's
/// screen). Minimized counts as hidden.
///
/// Flutter's lifecycle can't tell: closed to the tray, it goes no further
/// than inactive, so **Lock when hidden** would never start counting.
class WindowsShown {
  WindowsShown({
    required DesktopWindow desktop,
    FeatureWindowHost? featureWindows,
    TrayPopover? popover,
  }) : _desktop = desktop,
       _featureWindows = featureWindows,
       _popover = popover;

  final DesktopWindow _desktop;
  final FeatureWindowHost? _featureWindows;
  final TrayPopover? _popover;
  final StreamController<bool> _changes = .broadcast();
  StreamSubscription<bool>? _window;

  /// Whether each feature's window shows, listened to while it is open.
  Set<ValueListenable<bool>> _opened = {};
  bool? _isWindowShown;
  bool? _sent;

  Stream<bool> get changes => _changes.stream;

  Future<void> start() async {
    _window = _desktop.visibility.listen(_onWindow);
    _popover?.addListener(_send);
    _featureWindows?.addListener(_onFeatureWindows);
    _onFeatureWindows();

    final isShown = await _desktop.isVisible();
    // What the window said meanwhile is newer.
    if (_isWindowShown == null) {
      _onWindow(isShown);
    }
  }

  void dispose() {
    unawaited(_window?.cancel());
    _popover?.removeListener(_send);
    _featureWindows?.removeListener(_onFeatureWindows);
    for (final shown in _opened) {
      shown.removeListener(_send);
    }
    _opened = {};
    unawaited(_changes.close());
  }

  void _onWindow(bool isShown) {
    _isWindowShown = isShown;
    _send();
  }

  void _onFeatureWindows() {
    final opened = {
      for (final open in _featureWindows?.alongside ?? const <AlongsideView>[])
        ?open.shown,
    };
    for (final gone in _opened.difference(opened)) {
      gone.removeListener(_send);
    }
    for (final added in opened.difference(_opened)) {
      added.addListener(_send);
    }

    _opened = opened;
    _send();
  }

  void _send() {
    final isWindowShown = _isWindowShown;
    if (isWindowShown == null) {
      return;
    }

    final isShown =
        isWindowShown ||
        (_popover?.isShown ?? false) ||
        _opened.any((shown) => shown.value);
    if (isShown == _sent) {
      return;
    }

    _sent = isShown;
    _changes.add(isShown);
  }
}
