import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/ui/widgets/phone_tasks_popup.dart';

/// Ferret Desktop's own buttons in the dock: the apps open on the phone's
/// own screen, to bring into a window or close, Settings, and in full
/// screen the way out of it. Down a side of the screen, they stack.
class PhoneDesktopTray extends StatelessWidget {
  const PhoneDesktopTray({
    super.key,
    required this.keymap,
    required this.onSettings,
    this.settingsOpen = false,
    this.deviceName = '',
    this.onPhone = const [],
    this.onMoveFromPhone,
    this.onCloseOnPhone,
    this.onForceStop,
    this.onExitFullScreen,
    this.fullScreenKey = '',
  });

  /// Says which keys open Settings.
  final DesktopKeymap keymap;
  final VoidCallback onSettings;

  /// Whether Settings has a window open: the button has a dot, as the
  /// dock's open apps do.
  final bool settingsOpen;

  /// The phone's name, such as Pixel 9.
  final String deviceName;

  /// What is open on the phone's own screen and can move to a window.
  /// The button for them shows while there are some.
  final List<({PhoneApp app, PhoneTask task})> onPhone;
  final void Function(PhoneApp app, PhoneTask task)? onMoveFromPhone;

  /// Closes an app open on the phone; null where the phone can't be
  /// asked to.
  final void Function(PhoneApp app, PhoneTask task)? onCloseOnPhone;
  final void Function(PhoneApp app)? onForceStop;

  /// Leaves full screen; null when the desktop isn't in it.
  final VoidCallback? onExitFullScreen;

  /// The key that also leaves full screen, such as F11.
  final String fullScreenKey;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final settingsKeys = keymap.label(DesktopCommand.settings);

    return Flex(
      direction: DockTray.of(context)?.axis ?? .horizontal,
      mainAxisSize: .min,
      spacing: 4,
      children: [
        if ((onPhone, onMoveFromPhone) case (
          [_, ...],
          final move?,
        ))
          Builder(
            builder: (context) => DesktopIconButton(
              label: l10n.desktopOnPhone(deviceName),
              icon: LucideIcons.smartphone,
              size: _sizeOf(context).size,
              iconSize: _sizeOf(context).iconSize,
              radius: _sizeOf(context).radius,
              onPressed: () => unawaited(
                showPhoneTasks(
                  context,
                  edge: DockTray.of(context)?.edge ?? .bottom,
                  deviceName: deviceName,
                  onPhone: onPhone,
                  onMove: move,
                  onClose: onCloseOnPhone,
                  onForceStop: onForceStop,
                ),
              ),
            ),
          ),
        if (onExitFullScreen case final exit?)
          _TrayButton(
            icon: LucideIcons.minimize2,
            tooltip: l10n.tooltipWithKey(l10n.exitFullScreen, fullScreenKey),
            label: l10n.exitFullScreen,
            onPressed: exit,
          ),
        _TrayButton(
          icon: LucideIcons.settings,
          tooltip: switch (settingsKeys) {
            final keys? => l10n.tooltipWithKey(l10n.desktopSettings, keys),
            null => l10n.desktopSettings,
          },
          label: l10n.desktopSettings,
          onPressed: onSettings,
          open: settingsOpen,
        ),
      ],
    );
  }
}

/// The dock's own buttons' size, as its bell has, so a tray button's
/// hover nests in the dock's corners; a bell's size outside a dock.
DockButtonSize _sizeOf(BuildContext context) =>
    DockTray.of(context)?.button ?? (size: 36, iconSize: 20, radius: 10);

class _TrayButton extends StatelessWidget {
  const _TrayButton({
    required this.icon,
    required this.tooltip,
    required this.label,
    required this.onPressed,
    this.open = false,
  });

  final IconData icon;
  final String tooltip;
  final String label;
  final VoidCallback onPressed;

  /// Whether what it opens is open: a dot on the dock's edge says so.
  final bool open;

  @override
  Widget build(BuildContext context) {
    final size = _sizeOf(context);
    final button = DesktopIconButton(
      label: label,
      tooltip: tooltip,
      icon: icon,
      size: size.size,
      iconSize: size.iconSize,
      radius: size.radius,
      onPressed: onPressed,
    );
    if (!open) {
      return button;
    }

    final edge = DockTray.of(context)?.edge ?? .bottom;
    return Semantics(
      selected: true,
      child: Stack(
        clipBehavior: .none,
        alignment: .center,
        children: [
          button,
          Positioned(
            bottom: switch (edge) {
              .bottom => -2,
              _ => null,
            },
            left: switch (edge) {
              .left => -2,
              _ => null,
            },
            right: switch (edge) {
              .right => -2,
              _ => null,
            },
            child: IgnorePointer(
              child: Container(
                key: const ValueKey('tray-open'),
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: context.palette.onSurface,
                  shape: .circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
