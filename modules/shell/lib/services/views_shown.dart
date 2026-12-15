import 'dart:async';

import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/services/app_views.dart';
import 'package:shell/services/feature_window_host.dart';
import 'package:shell/services/floating_panel_host.dart';

/// Whether any of Ferret's views is in front of the person on a Mac: the
/// menubar popover, the desktop window, a feature's own window (such as a
/// phone's mirrored screen) or the floating panel. Using any of them keeps
/// Ferret from locking as hidden.
class ViewsShown {
  ViewsShown({
    required FerretMenubar menubar,
    required AppViews views,
    FeatureWindowHost? featureWindows,
    FloatingPanelHost? floatingPanel,
  }) : _menubar = menubar,
       _views = views,
       _featureWindows = featureWindows,
       _floatingPanel = floatingPanel;

  final FerretMenubar _menubar;
  final AppViews _views;
  final FeatureWindowHost? _featureWindows;
  final FloatingPanelHost? _floatingPanel;

  List<Listenable> get _listened => [_views, ?_featureWindows, ?_floatingPanel];
  final StreamController<bool> _changes = .broadcast();
  StreamSubscription<bool>? _popover;
  bool _isPopoverShown = false;
  bool? _sent;

  Stream<bool> get changes => _changes.stream;

  void start() {
    _popover = _menubar.visibility.listen((shown) {
      _isPopoverShown = shown;
      _send();
    });
    for (final listenable in _listened) {
      listenable.addListener(_send);
    }
  }

  void dispose() {
    unawaited(_popover?.cancel());
    for (final listenable in _listened) {
      listenable.removeListener(_send);
    }
    unawaited(_changes.close());
  }

  void _send() {
    final shown =
        _isPopoverShown ||
        _views.isWindowOpen ||
        _featureWindows?.view != null ||
        (_featureWindows?.alongside.isNotEmpty ?? false) ||
        _floatingPanel?.view != null;
    if (shown == _sent) {
      return;
    }

    _sent = shown;
    _changes.add(shown);
  }
}
