import 'dart:async';

import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:shell/services/app_views.dart';

/// Whether any of Ferret's views is in front of the person on a Mac: the
/// menubar popover or the desktop window.
class ViewsShown {
  ViewsShown({required FerretMenubar menubar, required AppViews views})
    : _menubar = menubar,
      _views = views;

  final FerretMenubar _menubar;
  final AppViews _views;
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
    _views.addListener(_send);
  }

  void dispose() {
    unawaited(_popover?.cancel());
    _views.removeListener(_send);
    unawaited(_changes.close());
  }

  void _send() {
    final shown = _isPopoverShown || _views.isWindowOpen;
    if (shown == _sent) {
      return;
    }

    _sent = shown;
    _changes.add(shown);
  }
}
