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

/// One phone app in a window of its own: a slim bar with its icon, its
/// name, Screenshot and Back, and the app filling the rest at the window's size. The
/// app lays itself out again whenever the window is resized. Closing the
/// window gives the app back to the phone.
class AppWindowPage extends StatefulWidget {
  const AppWindowPage({
    super.key,
    required this.session,
    required this.scale,
    required this.onClose,
    this.onGone,
    this.onDragWindow,
    this.hasBar = true,
    this.drops,
    this.windowId = '',
  });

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

  @override
  State<AppWindowPage> createState() => _AppWindowPageState();
}

class _AppWindowPageState extends State<AppWindowPage> {
  ({int width, int height})? _sent;

  @override
  void dispose() {
    widget.onGone?.call();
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
                leading: AppIcon(app: session.app, size: Spacing.d16),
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
                    // Far enough apart that aiming for one never hits the
                    // other.
                    Spacing.h16,
                    HeaderIconButton(
                      icon: LucideIcons.arrowLeft,
                      tooltip: l10n.back,
                      mirrors: true,
                      onTap: () =>
                          session.perform(const PressButton(DeviceButton.back)),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _follow(context, constraints.biggest);
                  final picture = _AppPicture(onClose: widget.onClose);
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
    if (pixels == _sent) {
      return;
    }

    final isFirst = _sent == null;
    _sent = pixels;
    if (isFirst) {
      unawaited(
        widget.session.start(
          width: width,
          height: height,
          dpi: widget.scale.dpiFor(ratio),
        ),
      );
      return;
    }

    widget.session.resize(width, height);
  }
}

class _AppPicture extends StatelessWidget {
  const _AppPicture({required this.onClose});

  final VoidCallback onClose;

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
      .busy || .failed => MirrorMessage(
        icon: LucideIcons.triangleAlert,
        tone: .warning,
        title: l10n.appFailedTitle(device, app),
        body: l10n.appFailedBody,
        actions: [
          MessageAction(label: l10n.close, primary: true, onPressed: onClose),
        ],
      ),
      .disconnected || .closedOnPhone => MirrorMessage(
        icon: LucideIcons.unplug,
        title: l10n.appDisconnectedTitle(device),
        body: l10n.appDisconnectedBody(app),
        actions: [
          MessageAction(label: l10n.close, primary: true, onPressed: onClose),
        ],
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

            return MirrorInput(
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
              onAction: (action) => switch (action) {
                PickFiles() => unawaited(
                  context.read<StageDropsViewModel?>()?.pickAndSend(),
                ),
                _ => session.perform(action),
              },
              child: MirrorSurface(picture: picture),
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
