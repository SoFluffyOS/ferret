import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/view_models/view_models.dart';

/// Ferret's own page in Ferret Desktop's Settings, after the desktop's:
/// how big the phone's apps draw themselves, and whether closing one's
/// window asks first. Its words follow the language on screen.
SettingsSection phoneAppsSettings(DesktopViewModel viewModel) =>
    _PhoneAppsSection(
      icon: LucideIcons.smartphone,
      listenable: viewModel,
      items: () {
        final l10n = platformMirroringL10n();
        final scale = viewModel.scale;
        final sizes = [
          for (final option in DesktopScale.values)
            l10n.desktopScalePercent('${option.percent}'),
        ];

        return [
          SettingsItem(
            title: l10n.desktopAppSize,
            keywords: '${l10n.desktopAppSizeKeywords} ${sizes.join(' ')}',
            modified: scale != .normal,
            reset: () => unawaited(viewModel.setScale(.normal)),
            builder: (context) => _AppSize(viewModel: viewModel),
          ),
          SettingsItem(
            title: l10n.desktopAskBeforeClosing,
            keywords: l10n.desktopAskBeforeClosingKeywords,
            modified: !viewModel.askBeforeClosing,
            reset: () => unawaited(viewModel.setAskBeforeClosing(true)),
            builder: (context) => SettingsToggle(
              label: context.mirroringL10n.desktopAskBeforeClosing,
              icon: LucideIcons.circleX,
              value: viewModel.askBeforeClosing,
              onChange: (ask) => unawaited(viewModel.setAskBeforeClosing(ask)),
            ),
          ),
        ];
      },
    );

class _PhoneAppsSection extends SettingsSection {
  const _PhoneAppsSection({
    required super.icon,
    required super.items,
    super.listenable,
  }) : super(label: '', id: 'ferret.phone_apps');

  @override
  String get label => platformMirroringL10n().desktopPhoneApps;
}

/// The sizes to choose from, and when a new one applies.
class _AppSize extends StatelessWidget {
  const _AppSize({required this.viewModel});

  final DesktopViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;

    return Column(
      crossAxisAlignment: .start,
      children: [
        SettingsChoice<DesktopScale>(
          title: l10n.desktopAppSize,
          values: DesktopScale.values,
          label: (option) => l10n.desktopScalePercent('${option.percent}'),
          selected: viewModel.scale,
          onSelect: (option) => unawaited(viewModel.setScale(option)),
        ),
        Padding(
          // Under the choices, in line with them.
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          child: Text(
            l10n.desktopAppSizeNote,
            style: TextStyle(
              fontSize: 12,
              color: context.palette.secondaryText,
            ),
          ),
        ),
      ],
    );
  }
}
