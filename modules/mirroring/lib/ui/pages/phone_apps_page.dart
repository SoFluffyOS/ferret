import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/frames/frames.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';

/// A phone's apps, from its row on Home: type a few letters and Enter
/// opens the first one found in a window of its own, without Ferret
/// Desktop's own window. The header's button opens that desktop instead.
class PhoneAppsPage extends StatefulWidget {
  const PhoneAppsPage({
    super.key,
    required this.deviceId,
    required this.deviceName,
    required this.onHowCable,
    required this.onDesktop,
  });

  final String deviceId;
  final String deviceName;

  /// Opens the cable steps, for a phone no cable reaches yet.
  final VoidCallback onHowCable;

  /// Opens the phone's whole Ferret Desktop.
  final VoidCallback onDesktop;

  @override
  State<PhoneAppsPage> createState() => _PhoneAppsPageState();
}

class _PhoneAppsPageState extends State<PhoneAppsPage> {
  late final DesktopLauncher _launcher = context
      .read<DesktopViewModel>()
      .launcherFor(widget.deviceId, widget.deviceName);
  final FocusNode _search = FocusNode();

  /// Whether the search field took the keyboard: once, the first time
  /// the apps came, so typing searches at once.
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _launcher.addListener(_focusWhenReady);
    // Not while the page is being built: starting it notifies.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      unawaited(_launcher.start());
    });
  }

  /// The field shows with the apps: it is focused in the frame after.
  void _focusWhenReady() {
    if (_focused || _launcher.state is! DesktopReady) {
      return;
    }

    _focused = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _search.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _launcher
      ..removeListener(_focusWhenReady)
      ..dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;

    return FerretPage(
      title: l10n.openAppShort,
      backLabel: l10n.back,
      actions: [
        HeaderIconButton(
          icon: LucideIcons.appWindow,
          tooltip: BetaFeature.desktop.label(l10n.desktop, l10n.inBeta),
          nudge: HeaderIconButton.endNudge,
          onTap: widget.onDesktop,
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
    );
  }
}
