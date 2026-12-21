import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';

/// Ferret Desktop's own button in the dock: in full screen, the way out
/// of it. The status button holds the rest, Settings is in its panel, and
/// the apps open on the phone are at the top of the launcher.
class PhoneDesktopTray extends StatelessWidget {
  const PhoneDesktopTray({
    super.key,
    this.onExitFullScreen,
    this.fullScreenKey = '',
  });

  /// Leaves full screen; null when the desktop isn't in it.
  final VoidCallback? onExitFullScreen;

  /// The key that also leaves full screen, such as F11.
  final String fullScreenKey;

  @override
  Widget build(BuildContext context) {
    final exit = onExitFullScreen;
    if (exit == null) {
      return const SizedBox.shrink();
    }

    final l10n = context.mirroringL10n;
    // The dock's own buttons' size, so its hover nests in the dock's
    // corners as the status button's does.
    final size =
        DockTray.of(context)?.button ?? (size: 36, iconSize: 20, radius: 10);
    return DesktopIconButton(
      label: l10n.exitFullScreen,
      tooltip: l10n.tooltipWithKey(l10n.exitFullScreen, fullScreenKey),
      icon: LucideIcons.minimize2,
      size: size.size,
      iconSize: size.iconSize,
      radius: size.radius,
      onPressed: exit,
    );
  }
}
