import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/frames/frames.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Ferret Desktop for one phone: its apps, each opened in a window of its
/// own. ⌘K or Ctrl+K goes back to the search field.
class DesktopLauncherPage extends StatefulWidget {
  const DesktopLauncherPage({
    super.key,
    required this.deviceId,
    required this.deviceName,
    required this.onHowCable,
  });

  final String deviceId;
  final String deviceName;
  final VoidCallback onHowCable;

  @override
  State<DesktopLauncherPage> createState() => _DesktopLauncherPageState();
}

class _DesktopLauncherPageState extends State<DesktopLauncherPage> {
  final FocusNode _search = FocusNode(debugLabel: 'desktop search');
  late final DesktopViewModel _viewModel;

  /// This page's own launcher, for its phone only.
  late final DesktopLauncher _launcher;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<DesktopViewModel>();
    _launcher = _viewModel.launcherFor(widget.deviceId, widget.deviceName);
    // Not while the page is being built: starting it notifies.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      unawaited(_launcher.start());
      _search.requestFocus();
    });
  }

  @override
  void dispose() {
    _launcher.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final scale = context.select<DesktopViewModel, DesktopScale>(
      (viewModel) => viewModel.scale,
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(.keyK, meta: true): _search.requestFocus,
        const SingleActivator(.keyK, control: true): _search.requestFocus,
      },
      child: FerretPage(
        // The section above already names the phone.
        title: l10n.desktop,
        backLabel: l10n.back,
        status: switch (BetaFeature.desktop.isBeta) {
          true => l10n.beta,
          false => null,
        },
        actions: [
          // Set once and left: the menu ticks the size in use.
          MenuButton(
            icon: LucideIcons.scaling,
            tooltip: l10n.desktopScale,
            entries: [
              for (final option in DesktopScale.values)
                MenuEntry(
                  label: l10n.desktopScalePercent('${option.percent}'),
                  icon: switch (option == scale) {
                    true => LucideIcons.check,
                    false => null,
                  },
                  onSelected: () => unawaited(_viewModel.setScale(option)),
                ),
            ],
          ),
        ],
        children: [
          ChangeNotifierProvider.value(
            value: _launcher,
            child: DesktopLauncherFrame(
              searchFocus: _search,
              onHowCable: widget.onHowCable,
            ),
          ),
        ],
      ),
    );
  }
}
