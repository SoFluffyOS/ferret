import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';

/// Ferret Desktop's own buttons in the dock: Settings, and in full screen
/// the way out of it. Down a side of the screen, they stack.
class PhoneDesktopTray extends StatelessWidget {
  const PhoneDesktopTray({
    super.key,
    required this.keymap,
    required this.onSettings,
    this.onExitFullScreen,
    this.fullScreenKey = '',
  });

  /// Says which keys open Settings.
  final DesktopKeymap keymap;
  final VoidCallback onSettings;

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
        ),
      ],
    );
  }
}

class _TrayButton extends StatelessWidget {
  const _TrayButton({
    required this.icon,
    required this.tooltip,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => DesktopButton(
    tooltip: tooltip,
    semanticLabel: label,
    onPressed: onPressed,
    padding: const EdgeInsets.all(8),
    child: Icon(icon, size: 20),
  );
}
