import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/ui/frames/frames.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// One phone app in a window of its own: a slim bar with Back, its icon
/// and name, then Screenshot and More, and the app filling the rest at
/// the window's size. The app lays itself out again whenever the window
/// is resized. Closing the window gives the app back to the phone.
class AppWindowPage extends StatefulWidget {
  const AppWindowPage({
    super.key,
    required this.session,
    required this.scale,
    required this.onClose,
    this.onOpenAgain,
    this.onGone,
    this.onDragWindow,
    this.hasBar = true,
    this.passesKey,
    this.drops,
    this.windowId = '',
    this.desktop,
  });

  /// Keeps this window on top and turns its phone's screen off, from
  /// More. Null where the app shows inside Ferret's own window.
  final DesktopViewModel? desktop;

  /// Opens the app again after it failed or its phone went away; null
  /// where the window can't.
  final VoidCallback? onOpenAgain;

  final AppWindowSession session;

  /// What takes files and apps dropped on the window, or picked with
  /// ⇧⌘O: apps install on the phone, other files go to its Downloads.
  /// Null where nothing can go.
  final StageDropsViewModel? drops;

  /// The window's id, which [drops] knows it by.
  final String windowId;
  final DesktopScale scale;

  /// Closes the window.
  final VoidCallback onClose;

  /// The window closed, however it was: the app goes back to the phone.
  final VoidCallback? onGone;

  /// Moves the window with the pointer, from a press on the bar.
  final VoidCallback? onDragWindow;

  /// False where the app shows inside Ferret's own window, which has its
  /// own title bar.
  final bool hasBar;

  /// Key presses the window around keeps, such as a desktop's shortcuts:
  /// they never reach the app.
  final bool Function(KeyEvent event)? passesKey;

  @override
  State<AppWindowPage> createState() => _AppWindowPageState();
}

class _AppWindowPageState extends State<AppWindowPage> {
  ({int width, int height})? _sent;
  int? _sentDpi;
  final _leaving = _Leaving();

  @override
  void dispose() {
    widget.onGone?.call();
    _leaving.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final palette = context.palette;
    final session = widget.session;

    return ChangeNotifierProvider.value(
      value: session,
      child: ColoredBox(
        color: palette.background,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (widget.hasBar)
              MirrorWindowBar(
                title: session.app.label,
                onDragStart: widget.onDragWindow,
                // Back where every window has it, first, away from what
                // is on the other end.
                leading: Row(
                  mainAxisSize: .min,
                  children: [
                    HeaderIconButton(
                      icon: LucideIcons.arrowLeft,
                      tooltip: l10n.tooltipWithKey(l10n.back, 'Esc'),
                      mirrors: true,
                      onTap: () {
                        _leaving.fire();
                        session.perform(const PressButton(DeviceButton.back));
                      },
                    ),
                    Spacing.h6,
                    AppIcon(app: session.app, size: Spacing.d16),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: .min,
                  children: [
                    HeaderIconButton(
                      icon: LucideIcons.camera,
                      tooltip: l10n.tooltipWithKey(
                        l10n.buttonScreenshot,
                        switch (defaultTargetPlatform) {
                          .macOS => '⇧⌘S',
                          _ => 'Ctrl+Shift+S',
                        },
                      ),
                      onTap: () => unawaited(session.screenshot()),
                    ),
                    Spacing.h4,
                    _MoreMenu(
                      session: session,
                      desktop: widget.desktop,
                      drops: widget.drops,
                      windowId: widget.windowId,
                      onClose: widget.onClose,
                    ),
                  ],
                ),
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _follow(context, constraints.biggest);
                  final picture = _AppPicture(
                    onClose: widget.onClose,
                    onOpenAgain: widget.onOpenAgain,
                    leaving: _leaving,
                    passesKey: widget.passesKey,
                  );
                  final drops = widget.drops;
                  if (drops == null) {
                    return picture;
                  }

                  return ChangeNotifierProvider.value(
                    value: drops,
                    child: StageDropFrame(
                      deviceName: session.deviceName,
                      way: drops.way,
                      child: Stack(
                        fit: .expand,
                        children: [
                          picture,
                          Align(
                            alignment: .bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.all(Spacing.d8),
                              child: FilesNoticeFrame(
                                deviceId: widget.windowId,
                                deviceName: session.deviceName,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The app's display is the window's size, in the window's own pixels:
  /// the first size starts it, the next ones resize it.
  void _follow(BuildContext context, Size size) {
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final width = (size.width * ratio).round();
    final height = (size.height * ratio).round();
    if (width <= 0 || height <= 0) {
      return;
    }

    final pixels = (width: width, height: height);
    final dpi = widget.scale.dpiFor(ratio);
    if (pixels == _sent && dpi == _sentDpi) {
      return;
    }

    final isFirst = _sent == null;
    _sent = pixels;
    if (isFirst) {
      _sentDpi = dpi;
      unawaited(
        widget.session.start(width: width, height: height, dpi: dpi),
      );
      return;
    }

    // On a screen with another pixel ratio, the same window is as many
    // points wide in more or fewer pixels: the density follows, so the
    // app stays as many dp wide as the window is points.
    if (dpi != _sentDpi) {
      _sentDpi = dpi;
      widget.session.setDensity(dpi);
    }
    widget.session.resize(width, height);
  }
}

class _AppPicture extends StatelessWidget {
  const _AppPicture({
    required this.onClose,
    required this.leaving,
    this.onOpenAgain,
    this.passesKey,
  });

  final VoidCallback onClose;
  final VoidCallback? onOpenAgain;
  final Listenable leaving;
  final bool Function(KeyEvent event)? passesKey;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final session = context.read<AppWindowSession>();
    final phase = context.select<AppWindowSession, AppWindowPhase>(
      (session) => session.phase,
    );
    final app = session.app.label;
    final device = session.deviceName;
    final isMoving = session.show is MoveTask;
    // An app that ended can open again in its window, where it can.
    final again = [
      if (onOpenAgain case final openAgain?)
        MessageAction(
          label: l10n.tryAgain,
          primary: true,
          onPressed: openAgain,
        ),
      MessageAction(
        label: l10n.close,
        primary: onOpenAgain == null,
        onPressed: onClose,
      ),
    ];

    final message = switch (phase) {
      .starting || .opening => MirrorMessage(
        icon: LucideIcons.appWindow,
        title: switch (isMoving) {
          true => l10n.appMoving(app, device),
          false => l10n.appOpening(app),
        },
      ),
      .stayedOnPhone => MirrorMessage(
        icon: LucideIcons.smartphone,
        title: l10n.appStayedTitle(app, device),
        body: l10n.appStayedBody,
        actions: [
          MessageAction(label: l10n.close, primary: true, onPressed: onClose),
        ],
      ),
      .locked => MirrorMessage(
        icon: LucideIcons.lockKeyhole,
        title: l10n.appLockedTitle(device),
        body: l10n.appLockedBody(app),
        actions: [
          MessageAction(label: l10n.close, primary: true, onPressed: onClose),
        ],
      ),
      .busy => MirrorMessage(
        icon: LucideIcons.layers,
        tone: .warning,
        title: l10n.desktopLimitTitle(device),
        body: l10n.desktopLimitBody(app),
        actions: again,
      ),
      .failed => MirrorMessage(
        icon: LucideIcons.triangleAlert,
        tone: .warning,
        title: l10n.appFailedTitle(device, app),
        body: l10n.appFailedBody,
        actions: again,
      ),
      .disconnected || .closedOnPhone => MirrorMessage(
        icon: LucideIcons.unplug,
        title: l10n.appDisconnectedTitle(device),
        body: l10n.appDisconnectedBody(app),
        actions: again,
      ),
      .shown => null,
    };

    return Stack(
      fit: .expand,
      children: [
        ValueListenableBuilder<MirrorPicture?>(
          valueListenable: session.picture,
          builder: (context, picture, _) {
            if (picture == null || phase.isOver) {
              return const SizedBox.shrink();
            }

            return NativeSizePicture(
              picture: picture,
              child: MirrorInput(
                abilities: const {
                  .pointer,
                  .keys,
                  .text,
                  .buttons,
                  .clipboard,
                  .rawKeys,
                },
                desktopMouse: true,
                composesText: true,
                passesKey: passesKey,
                leaving: leaving,
                locked: context.select<AppWindowSession, bool>(
                  (session) => session.locked,
                ),
                onAction: (action) => switch (action) {
                  PickFiles() => unawaited(
                    context.read<StageDropsViewModel?>()?.pickAndSend(),
                  ),
                  _ => session.perform(action),
                },
                child: MirrorSurface(picture: picture),
              ),
            );
          },
        ),
        ?message,
        if (message == null) const _Notice(),
      ],
    );
  }
}

/// Where a screenshot went, or that it couldn't be saved, for a moment
/// over the top of the app.
class _Notice extends StatelessWidget {
  const _Notice();

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final session = context.read<AppWindowSession>();
    final notice = context.select<AppWindowSession, StageNotice?>(
      (session) => session.notice,
    );
    final (text, actionLabel, onAction) = switch (notice) {
      .screenshotSaved => (
        l10n.screenshotSaved(session.screenshotFolder),
        switch (defaultTargetPlatform) {
          .macOS => l10n.showInFinder,
          _ => l10n.showInFolder,
        },
        () => unawaited(session.revealScreenshot()),
      ),
      .screenshotFailed => (l10n.screenshotFailed, null, null),
      _ => (null, null, null),
    };
    if (text == null) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: .topCenter,
      child: Padding(
        padding: EdgeInsets.all(Spacing.d8),
        child: StageNoticeBar(
          text: text,
          actionLabel: actionLabel,
          onAction: onAction,
          dismissLabel: l10n.dismiss,
          onDismiss: session.dismissNotice,
        ),
      ),
    );
  }
}

/// What else this window can do: keep it on top, turn the phone's own
/// screen off, send files, or give the app back to the phone.
class _MoreMenu extends StatelessWidget {
  const _MoreMenu({
    required this.session,
    required this.desktop,
    required this.drops,
    required this.windowId,
    required this.onClose,
  });

  final AppWindowSession session;
  final DesktopViewModel? desktop;
  final StageDropsViewModel? drops;
  final String windowId;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final desktop = this.desktop;
    if (desktop == null) {
      return _menu(context, null);
    }

    return ListenableBuilder(
      listenable: desktop,
      builder: (context, _) => _menu(context, desktop),
    );
  }

  Widget _menu(BuildContext context, DesktopViewModel? desktop) {
    final l10n = context.mirroringL10n;
    final drops = this.drops;

    final settings = [
      if (desktop != null && desktop.keepWindowOnTop != null)
        _checked(
          label: l10n.appKeepOnTop,
          on: desktop.isOnTop(windowId),
          onSelected: (on) => unawaited(desktop.setOnTop(windowId, onTop: on)),
        ),
      if (desktop != null && session.canTurnPhoneScreenOff)
        _checked(
          label: l10n.phoneScreenOff,
          on: desktop.isPhoneScreenOff(windowId),
          onSelected: (off) => desktop.setPhoneScreenOff(windowId, off: off),
        ),
    ];
    final sending = [
      if (drops != null)
        MenuEntry(
          label: l10n.sendFile,
          icon: LucideIcons.filePlus,
          shortcut: switch (defaultTargetPlatform) {
            .macOS => '⇧⌘O',
            _ => 'Ctrl+Shift+O',
          },
          onSelected: () => unawaited(drops.pickAndSend()),
        ),
    ];
    final leaving = [
      if (desktop != null && desktop.canMoveToDesktop(windowId))
        MenuEntry(
          label: l10n.appMoveToDesktop,
          icon: LucideIcons.layoutDashboard,
          onSelected: () =>
              unawaited(desktop.moveWindow(windowId, toDesktop: true)),
        ),
      MenuEntry(
        label: l10n.appMoveToPhone(session.deviceName),
        icon: LucideIcons.smartphone,
        onSelected: switch (desktop) {
          final desktop? => () => unawaited(desktop.moveToPhone(windowId)),
          null => onClose,
        },
      ),
    ];

    return MenuButton(
      icon: LucideIcons.ellipsis,
      tooltip: l10n.more,
      entries: [
        for (final (index, group) in [
          settings,
          sending,
          leaving,
        ].where((group) => group.isNotEmpty).indexed)
          for (final (row, entry) in group.indexed)
            MenuEntry(
              label: entry.label,
              icon: entry.icon,
              shortcut: entry.shortcut,
              startsGroup: index > 0 && row == 0,
              onSelected: entry.onSelected,
            ),
      ],
    );
  }

  /// A row ticked while [on], that sets the other way when picked.
  static MenuEntry _checked({
    required String label,
    required bool on,
    required ValueChanged<bool> onSelected,
  }) => MenuEntry(
    label: label,
    icon: switch (on) {
      true => LucideIcons.check,
      false => null,
    },
    onSelected: () => onSelected(!on),
  );
}

/// Fires before Back on the bar takes the app elsewhere.
class _Leaving extends ChangeNotifier {
  void fire() => notifyListeners();
}
