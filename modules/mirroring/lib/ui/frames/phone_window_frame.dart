import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/ui/pages/pages.dart';
import 'package:mirroring/view_models/view_models.dart';

/// One phone app in a window of Ferret Desktop: the app fills the window.
/// Back leads its title bar; Screenshot and Phone screen off sit before the
/// window's own buttons; Open in its own window and Move to the phone,
/// used less, are in the window's menu.
class PhoneWindowFrame extends StatefulWidget {
  const PhoneWindowFrame({
    super.key,
    required this.desktop,
    required this.windowId,
    required this.session,
    required this.onClose,
    this.onOpenAgain,
  });

  final DesktopViewModel desktop;

  /// Ferret's window id, which the desktop knows the app's window by.
  final String windowId;
  final AppWindowSession session;

  /// Closes the window: the app goes back to the phone.
  final VoidCallback onClose;

  /// Opens the app in this window again, once it ended.
  final VoidCallback? onOpenAgain;

  @override
  State<PhoneWindowFrame> createState() => _PhoneWindowFrameState();
}

class _PhoneWindowFrameState extends State<PhoneWindowFrame> {
  WindowSurface? _surface;
  List<CaptionButton> _published = const [];

  /// Whether the phone's screen can go off, and whether it is, change
  /// after the window opened.
  late final Listenable _changes = Listenable.merge([
    widget.session,
    widget.desktop,
  ]);

  @override
  void initState() {
    super.initState();
    _changes.addListener(_publish);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final surface = WindowSurface.maybeOf(context);
    if (surface != _surface) {
      _unpublish();
      _surface = surface;
    }
    // Not while the window is being built: its title bar listens.
    WidgetsBinding.instance.addPostFrameCallback((_) => _publish());
  }

  @override
  void dispose() {
    _changes.removeListener(_publish);
    _unpublish();
    super.dispose();
  }

  /// The buttons follow the language: they go up again whenever it
  /// changes.
  void _publish() {
    final surface = _surface;
    if (surface == null || !mounted) {
      return;
    }

    final l10n = context.mirroringL10n;
    final session = widget.session;
    final desktop = widget.desktop;
    final windowId = widget.windowId;
    // Esc is Back too, while the app has the keyboard.
    final back = l10n.tooltipWithKey(l10n.back, 'Esc');
    final screenOff = l10n.phoneScreenOff;
    final moveToPhone = l10n.appMoveToPhone(session.deviceName);
    final ownWindow = l10n.appOpenOwnWindow;
    final isScreenOff = desktop.isPhoneScreenOff(windowId);
    final screenshot = l10n.tooltipWithKey(
      l10n.buttonScreenshot,
      switch (defaultTargetPlatform) {
        .macOS => '⇧⌘S',
        _ => 'Ctrl+Shift+S',
      },
    );
    _published = [
      CaptionButton(
        icon: LucideIcons.arrowLeft,
        label: () => back,
        onPressed: () => session.perform(const PressButton(DeviceButton.back)),
        placement: CaptionPlacement.leading,
      ),
      CaptionButton(
        icon: LucideIcons.camera,
        label: () => screenshot,
        onPressed: () => unawaited(session.screenshot()),
      ),
      if (session.canTurnPhoneScreenOff)
        CaptionButton(
          icon: LucideIcons.moon,
          label: () => screenOff,
          selected: isScreenOff,
          onPressed: () =>
              desktop.setPhoneScreenOff(windowId, off: !isScreenOff),
        ),
      if (desktop.canOpenOwnWindow(windowId))
        CaptionButton(
          icon: LucideIcons.squareArrowOutUpRight,
          label: () => ownWindow,
          onPressed: () =>
              unawaited(desktop.moveWindow(windowId, toDesktop: false)),
          placement: CaptionPlacement.menu,
        ),
      CaptionButton(
        icon: LucideIcons.smartphone,
        label: () => moveToPhone,
        onPressed: () => unawaited(desktop.moveToPhone(windowId)),
        placement: CaptionPlacement.menu,
      ),
    ];
    surface.captionButtons.value = _published;
  }

  void _unpublish() {
    final surface = _surface;
    if (surface == null ||
        !identical(surface.captionButtons.value, _published)) {
      return;
    }

    surface.captionButtons.value = const [];
  }

  /// The desktop's own shortcuts, such as its launcher's, and its full
  /// screen key work over the app. Not Notifications': over an app its key
  /// is Send file's on Windows and Linux, and the dock's bell opens them.
  bool _isDesktops(KeyEvent event) {
    if (event.logicalKey == PhoneDesktopPage.fullScreenKey) {
      return true;
    }

    final command = KeymapScope.maybeOf(
      context,
    )?.lookup(DesktopKeymap.chord(event));

    return switch (command) {
      null || DesktopCommand.notifications => false,
      _ => true,
    };
  }

  @override
  Widget build(BuildContext context) {
    final desktop = widget.desktop;

    return AppWindowPage(
      session: widget.session,
      scale: desktop.scale,
      onClose: widget.onClose,
      onOpenAgain: widget.onOpenAgain,
      hasBar: false,
      drops: desktop.dropsFor(widget.windowId),
      windowId: widget.windowId,
      desktop: desktop,
      passesKey: _isDesktops,
    );
  }
}
