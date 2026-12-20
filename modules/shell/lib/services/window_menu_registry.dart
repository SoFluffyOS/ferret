import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';

/// The menus each of Ferret's windows adds to the Mac's menu bar, and which
/// window has the keyboard: the menu bar shows that one's.
///
/// While Ferret's own window is open its menu bar puts them in. While it is
/// closed, the menus it leaves behind ([leave]) take them in its place.
class WindowMenuRegistry extends ChangeNotifier implements WindowMenuBar {
  final _menus = <int, List<PlatformMenu>>{};
  int? _focused;
  List<PlatformMenuItem> Function(List<PlatformMenu> windowMenus)? _left;

  /// What windows see of this, through a plain `Provider`: Provider refuses
  /// a [Listenable] there.
  late final WindowMenuBar bar = _Bar(this);

  /// The menus of the window that has the keyboard: none for Ferret's own.
  List<PlatformMenu> get focusedMenus => switch (_focused) {
    final view? => _menus[view] ?? const [],
    null => const [],
  };

  /// The window drawn in view [viewId] has the keyboard now.
  void focus(int viewId) {
    if (viewId == _focused) {
      return;
    }

    final before = focusedMenus;
    _focused = viewId;
    if (!identical(before, focusedMenus)) {
      _changed();
    }
  }

  @override
  void show(int viewId, List<PlatformMenu> menus) {
    _menus[viewId] = menus;
    if (viewId == _focused) {
      _changed();
    }
  }

  @override
  void remove(int viewId) {
    if (_menus.remove(viewId) != null && viewId == _focused) {
      _changed();
    }
  }

  /// Ferret's own window closed: [menus] build the menu bar from now on,
  /// around the focused window's menus.
  void leave(List<PlatformMenuItem> Function(List<PlatformMenu>) menus) {
    _left = menus;
    _apply();
  }

  /// Ferret's own window opened: its menu bar builds the menus again.
  void reclaim() => _left = null;

  void _changed() {
    _apply();
    notifyListeners();
  }

  void _apply() {
    if (_left case final menus?) {
      WidgetsBinding.instance.platformMenuDelegate.setMenus(
        menus(focusedMenus),
      );
    }
  }
}

class _Bar implements WindowMenuBar {
  const _Bar(this._registry);

  final WindowMenuRegistry _registry;

  @override
  void show(int viewId, List<PlatformMenu> menus) =>
      _registry.show(viewId, menus);

  @override
  void remove(int viewId) => _registry.remove(viewId);
}
