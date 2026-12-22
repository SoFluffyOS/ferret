import 'dart:io';
import 'dart:ui';

import 'package:ferret_system/src/desktop/desktop_window.dart';
import 'package:ferret_system/src/desktop/linux/linux.dart';
import 'package:ferret_system/src/desktop/tray_menu_item.dart';

/// The icon next to the clock on Windows and Linux, with its menu.
abstract interface class DesktopTray {
  /// Windows: the runner's notification-area icon. Linux: a
  /// StatusNotifierItem, which KDE Plasma, Xfce, Cinnamon and most panels
  /// show, and GNOME only with the AppIndicator extension. Elsewhere none.
  factory DesktopTray.current() {
    if (Platform.isWindows) {
      return ChannelTray(DesktopWindow());
    }

    if (Platform.isLinux) {
      return LinuxTray();
    }

    return const NoTray();
  }

  /// Shows the icon, or updates it. False when this desktop has nowhere to
  /// show one, so closing the window should not hide Ferret.
  Future<bool> show({
    required String tooltip,
    required List<TrayMenuItem> items,
  });

  /// The icon itself was clicked, and where on the screen its panel says,
  /// or zero.
  Stream<Offset> get activations;

  /// A menu line was picked, by its id.
  Stream<String> get selections;

  /// Whether the icon shows, each time that changes after [show]: a panel
  /// or tray extension that starts later than Ferret, or goes away.
  Stream<bool> get presence;

  Future<void> dispose();
}

/// The Windows runner's icon, through [DesktopWindow]'s channel.
class ChannelTray implements DesktopTray {
  const ChannelTray(this._window);

  final DesktopWindow _window;

  @override
  Future<bool> show({
    required String tooltip,
    required List<TrayMenuItem> items,
  }) => _window.setTray(tooltip, items);

  /// None: the runner shows or hides the window itself on a click.
  @override
  Stream<Offset> get activations => const Stream.empty();

  @override
  Stream<String> get selections => _window.traySelections;

  @override
  Stream<bool> get presence => const Stream.empty();

  @override
  Future<void> dispose() => _window.removeTray();
}

/// No tray here.
class NoTray implements DesktopTray {
  const NoTray();

  @override
  Future<bool> show({
    required String tooltip,
    required List<TrayMenuItem> items,
  }) async => false;

  @override
  Stream<Offset> get activations => const Stream.empty();

  @override
  Stream<String> get selections => const Stream.empty();

  @override
  Stream<bool> get presence => const Stream.empty();

  @override
  Future<void> dispose() async {}
}
