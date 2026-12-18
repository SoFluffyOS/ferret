import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart' hide DesktopPaletteContext;
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/frames/frames.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Ferret Desktop for one phone: a desktop of its own, with the phone's
/// apps in the dock and the launcher, each open app in a window. Until the
/// phone's apps arrive, it says where it stands, as the launcher does.
class PhoneDesktopPage extends StatefulWidget {
  const PhoneDesktopPage({
    super.key,
    required this.deviceId,
    required this.deviceName,
    required this.onHowCable,
    this.onLeave,
    this.onDragWindow,
  });

  final String deviceId;
  final String deviceName;

  /// Opens the cable steps, for a phone no cable reaches yet.
  final VoidCallback onHowCable;

  /// Leaves the desktop, where it fills Ferret's own window: the bar
  /// shows Back for it.
  final VoidCallback? onLeave;

  /// Moves the window with the pointer, from a press on the bar, where the
  /// desktop has a window of its own.
  final VoidCallback? onDragWindow;

  @override
  State<PhoneDesktopPage> createState() => _PhoneDesktopPageState();
}

class _PhoneDesktopPageState extends State<PhoneDesktopPage> {
  final FocusNode _search = FocusNode(debugLabel: 'desktop search');
  late final DesktopViewModel _viewModel;
  late final PhoneDesktop _desktop;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<DesktopViewModel>();
    _desktop = PhoneDesktop(
      _viewModel,
      deviceId: widget.deviceId,
      deviceName: widget.deviceName,
      buildWindow: (id, session, close) => PhoneWindowFrame(
        desktop: _viewModel,
        windowId: id,
        session: session,
        onClose: close,
      ),
    );
    // Not while the page is being built: starting it notifies.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      unawaited(_desktop.start());
    });
  }

  @override
  void dispose() {
    _desktop.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final palette = context.palette;
    final leave = widget.onLeave;

    return ChangeNotifierProvider.value(
      value: _desktop,
      child: ColoredBox(
        color: palette.background,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            MirrorWindowBar(
              title: l10n.desktopWindowTitle(widget.deviceName),
              onDragStart: widget.onDragWindow,
              leading: switch (leave) {
                final leave? => HeaderIconButton(
                  icon: LucideIcons.arrowLeft,
                  tooltip: l10n.back,
                  mirrors: true,
                  onTap: leave,
                ),
                null => null,
              },
              trailing: const _ScaleMenu(),
            ),
            Expanded(
              child: _Content(search: _search, onHowCable: widget.onHowCable),
            ),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.search, required this.onHowCable});

  final FocusNode search;
  final VoidCallback onHowCable;

  @override
  Widget build(BuildContext context) {
    final desktop = context.read<PhoneDesktop>();
    final ready = context.select<PhoneDesktop, bool>(
      (desktop) => desktop.launcher.state is DesktopReady,
    );
    // The dock and the launcher read the apps as they build.
    context.select<PhoneDesktop, int>(
      (desktop) => desktop.applications.length,
    );

    if (!ready) {
      return ChangeNotifierProvider.value(
        value: desktop.launcher,
        child: DesktopLauncherFrame(
          searchFocus: search,
          onHowCable: onHowCable,
        ),
      );
    }

    return FluffyDesktop(
      controller: desktop.controller,
      preferences: desktop.preferences,
      // The computer shows the time already.
      showClock: false,
      iconBuilder: (id, size) => switch (desktop.appOf(id)) {
        final app? => AppIcon(app: app, size: size),
        null => SizedBox.square(dimension: size),
      },
    );
  }
}

/// How big the apps are: set once and left, so the menu ticks the size in
/// use. It applies to the next window that opens.
class _ScaleMenu extends StatelessWidget {
  const _ScaleMenu();

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final viewModel = context.read<DesktopViewModel>();
    final scale = context.select<DesktopViewModel, DesktopScale>(
      (viewModel) => viewModel.scale,
    );

    return MenuButton(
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
            onSelected: () => unawaited(viewModel.setScale(option)),
          ),
      ],
    );
  }
}
