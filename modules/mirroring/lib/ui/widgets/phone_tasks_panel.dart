import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/ui/widgets/app_icon.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// The apps open on the phone's own screen, from the dock: each one moves
/// into a window, and with [onClose] closes there, as swiping it away from
/// Recents does. Its menu also has Force stop, with [onForceStop].
class PhoneTasksPanel extends StatelessWidget {
  const PhoneTasksPanel({
    super.key,
    required this.deviceName,
    required this.onPhone,
    required this.onMove,
    this.onClose,
    this.onForceStop,
  });

  final String deviceName;
  final List<({PhoneApp app, PhoneTask task})> onPhone;
  final void Function(PhoneApp app, PhoneTask task) onMove;
  final void Function(PhoneApp app, PhoneTask task)? onClose;
  final void Function(PhoneApp app)? onForceStop;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final palette = context.palette;

    return GlassPanel(
      child: SizedBox(
        width: Spacing.d280,
        child: Padding(
          padding: EdgeInsets.all(Spacing.d8),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: EdgeInsets.all(Spacing.d8),
                child: Text(
                  l10n.desktopOnPhone(deviceName),
                  style: context.fluffyTheme.typography.caption1.copyWith(
                    color: palette.secondaryText,
                  ),
                ),
              ),
              for (final open in onPhone)
                _TaskRow(
                  app: open.app,
                  onMove: () => onMove(open.app, open.task),
                  onClose: switch (onClose) {
                    final close? => () => close(open.app, open.task),
                    null => null,
                  },
                  onForceStop: switch (onForceStop) {
                    final stop? => () => stop(open.app),
                    null => null,
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One app: its name moves it into a window; Close and More sit at the
/// row's end.
class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.app,
    required this.onMove,
    this.onClose,
    this.onForceStop,
  });

  final PhoneApp app;
  final VoidCallback onMove;
  final VoidCallback? onClose;
  final VoidCallback? onForceStop;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final close = onClose;
    final forceStop = onForceStop;

    return Row(
      children: [
        Expanded(
          child: DesktopButton(
            onPressed: onMove,
            tooltip: l10n.desktopOpenInWindow,
            padding: EdgeInsets.all(Spacing.d8),
            child: Row(
              spacing: Spacing.d8,
              children: [
                AppIcon(app: app, size: Spacing.d24),
                Expanded(
                  child: Text(
                    app.label,
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (close != null)
          DesktopIconButton(
            label: l10n.closeAppNamed(app.label),
            tooltip: l10n.close,
            icon: LucideIcons.x,
            size: Spacing.d32,
            iconSize: Spacing.d16,
            onPressed: close,
          ),
        if (close != null || forceStop != null)
          DesktopMenuButton(
            label: l10n.more,
            icon: LucideIcons.ellipsis,
            size: Spacing.d32,
            iconSize: Spacing.d16,
            entries: () => [
              MenuEntry(
                label: l10n.desktopOpenInWindow,
                icon: LucideIcons.appWindow,
                onSelected: onMove,
              ),
              if (close != null)
                MenuEntry(
                  label: l10n.close,
                  icon: LucideIcons.x,
                  onSelected: close,
                ),
              if (forceStop != null)
                MenuEntry(
                  label: l10n.forceStop,
                  icon: LucideIcons.octagonX,
                  startsGroup: true,
                  onSelected: forceStop,
                ),
            ],
          ),
      ],
    );
  }
}
