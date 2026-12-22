import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart' hide DesktopPaletteContext;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/ui/dialogs/dialogs.dart';
import 'package:mirroring/ui/frames/frames.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Ferret Desktop for one phone: a desktop of its own, with the phone's
/// apps in the dock and the launcher, each open app in a window. Until the
/// phone's apps arrive, it says where it stands, as the launcher does.
///
/// In a window of its own that can fill the screen, the bar has Full
/// screen and F11 does the same. In full screen the bar goes: the dock is
/// the one bar left, with the way out beside Settings, and a hint says F11
/// leaves too. Until the dock comes, as while the phone can't be reached,
/// the bar stays in full screen with Close and Exit full screen.
class PhoneDesktopPage extends StatefulWidget {
  const PhoneDesktopPage({
    super.key,
    required this.deviceId,
    required this.deviceName,
    required this.onHowCable,
    this.onLeave,
    this.onClose,
    this.onDragWindow,
    this.windows,
    this.windowId,
    this.notifications,
    this.media,
    this.battery,
  });

  /// Whether [event] is the key that puts the desktop's own window in
  /// full screen, or takes it out: ⌃⌘F on a Mac, as its View menu has it,
  /// F11 elsewhere.
  static bool isFullScreenKey(KeyEvent event) =>
      switch (defaultTargetPlatform) {
        .macOS =>
          event.logicalKey == LogicalKeyboardKey.keyF &&
              HardwareKeyboard.instance.isControlPressed &&
              HardwareKeyboard.instance.isMetaPressed,
        _ => event.logicalKey == LogicalKeyboardKey.f11,
      };

  /// The full screen key, as tooltips and the hint show it.
  static String get fullScreenKeyLabel => switch (defaultTargetPlatform) {
    .macOS => '⌃⌘F',
    _ => 'F11',
  };

  final String deviceId;
  final String deviceName;

  /// Opens the cable steps, for a phone no cable reaches yet.
  final VoidCallback onHowCable;

  /// Leaves the desktop, where it fills Ferret's own window: the bar
  /// shows Back for it.
  final VoidCallback? onLeave;

  /// Closes the desktop's own window: in full screen, its title bar's close
  /// is gone, so the bar shows Close until the dock comes.
  final VoidCallback? onClose;

  /// Moves the window with the pointer, from a press on the bar, where the
  /// desktop has a window of its own.
  final VoidCallback? onDragWindow;

  /// The windows the desktop's own window, [windowId], is one of.
  final FeatureWindows? windows;
  final String? windowId;

  /// The phones' notifications, for the dock; null where they don't come
  /// to this computer.
  final PhoneNotifications? notifications;

  /// What the phones play, for the panel's media control; null where it
  /// doesn't come to this computer.
  final PhoneMedia? media;

  /// Makes what tells the dock the phone's battery; the desktop lets go of
  /// it.
  final PhoneBattery Function()? battery;

  @override
  State<PhoneDesktopPage> createState() => _PhoneDesktopPageState();
}

class _PhoneDesktopPageState extends State<PhoneDesktopPage> {
  final FocusNode _search = FocusNode(debugLabel: 'desktop search');
  late final DesktopViewModel _viewModel;
  late final PhoneDesktop _desktop;

  /// Each app's window, by Ferret's window id, and the dock's tray: what
  /// the desktop asks over, in its own look.
  final Map<String, GlobalKey> _windowKeys = {};
  final GlobalKey _trayKey = GlobalKey(debugLabel: 'desktop tray');

  /// The hint on how to leave full screen shows a moment after it starts.
  static const _hintTime = Duration(seconds: 3);
  bool _wasFullScreen = false;
  bool _hint = false;
  Timer? _hideHint;

  @override
  void initState() {
    super.initState();
    widget.windows?.addListener(_windowsChanged);
    // Opened in full screen: the hint shows from the start.
    _wasFullScreen = _fullScreen ?? false;
    _hint = _wasFullScreen;
    if (_hint) {
      _hideHint = Timer(_hintTime, () => _showHint(false));
    }
    _viewModel = context.read<DesktopViewModel>();
    _desktop = PhoneDesktop(
      _viewModel,
      deviceId: widget.deviceId,
      deviceName: widget.deviceName,
      notifications: widget.notifications,
      media: widget.media,
      battery: widget.battery?.call(),
      buildWindow: (id, session, close, openAgain) => PhoneWindowFrame(
        key: _windowKeys[id] = GlobalKey(debugLabel: id),
        desktop: _viewModel,
        windowId: id,
        session: session,
        onClose: close,
        onOpenAgain: openAgain,
      ),
      buildSettings: () => DesktopSettings(
        controller: _desktop.controller,
        preferences: _desktop.preferences,
        // As on the desktop: the computer shows the time, and Ferret
        // speaks the language of its own Settings.
        showClock: false,
        allowLanguage: false,
        allowMedia: true,
        sections: [phoneAppsSettings(_viewModel)],
      ),
    );
    _desktop
      ..askToClose = _askToClose
      ..askToForceStop = _askToForceStop;
    // Not while the page is being built: starting it notifies.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      unawaited(_desktop.start());
    });
  }

  /// Inside the desktop, over the window [windowId] or the dock: the
  /// question takes the desktop's look, not Ferret's.
  BuildContext _askingContext([String? windowId]) =>
      _windowKeys[windowId]?.currentContext ??
      _trayKey.currentContext ??
      context;

  Future<CloseAppAnswer> _askToClose(PhoneApp app, {String? windowId}) =>
      CloseAppDialog.show(
        _askingContext(windowId),
        app: app.label,
        device: widget.deviceName,
      );

  Future<bool> _askToForceStop(PhoneApp app) => ForceStopDialog.show(
    _askingContext(),
    app: app.label,
    device: widget.deviceName,
  );

  @override
  void dispose() {
    widget.windows?.removeListener(_windowsChanged);
    _hideHint?.cancel();
    _desktop.dispose();
    _search.dispose();
    super.dispose();
  }

  /// Whether the desktop's window fills the screen; null where that can't
  /// change.
  bool? get _fullScreen => switch ((widget.windows, widget.windowId)) {
    (final windows?, final id?) => windows.isAlongsideFullScreen(id),
    _ => null,
  };

  void _windowsChanged() {
    final fullScreen = _fullScreen ?? false;
    if (fullScreen == _wasFullScreen) {
      return;
    }

    _wasFullScreen = fullScreen;
    _hideHint?.cancel();
    if (fullScreen) {
      _hideHint = Timer(_hintTime, () => _showHint(false));
    }

    if (!mounted) {
      return;
    }

    // The bar's button changes with it, hint or not.
    setState(() => _hint = fullScreen);
  }

  void _showHint(bool shown) {
    if (!mounted || _hint == shown) {
      return;
    }

    setState(() => _hint = shown);
  }

  void _toggleFullScreen() {
    final windows = widget.windows;
    final id = widget.windowId;
    final fullScreen = _fullScreen;
    if (windows == null || id == null || fullScreen == null) {
      return;
    }

    unawaited(windows.setAlongsideFullScreen(id, fullScreen: !fullScreen));
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (!PhoneDesktopPage.isFullScreenKey(event) || _fullScreen == null) {
      return .ignored;
    }

    if (event is KeyDownEvent) {
      _toggleFullScreen();
    }

    return .handled;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _desktop,
      child: Builder(builder: _buildDesktop),
    );
  }

  Widget _buildDesktop(BuildContext context) {
    final l10n = context.mirroringL10n;
    final palette = context.palette;
    final leave = widget.onLeave;
    final close = widget.onClose;
    final fullScreen = _fullScreen;
    final key = PhoneDesktopPage.fullScreenKeyLabel;
    final ready = context.select<PhoneDesktop, bool>(
      (desktop) => desktop.launcher.state is DesktopReady,
    );
    // Without the dock, the bar is the only way out of full screen.
    final waitingInFullScreen = fullScreen == true && !ready;
    final barShown = fullScreen != true || waitingInFullScreen;

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKey,
      child: ColoredBox(
        color: palette.background,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: .stretch,
              children: [
                if (barShown)
                  MirrorWindowBar(
                    title: l10n.desktopWindowTitle(widget.deviceName),
                    onDragStart: widget.onDragWindow,
                    leading: switch ((leave, close, waitingInFullScreen)) {
                      (final leave?, _, _) => HeaderIconButton(
                        icon: LucideIcons.arrowLeft,
                        tooltip: l10n.back,
                        mirrors: true,
                        onTap: leave,
                      ),
                      (null, final close?, true) => HeaderIconButton(
                        icon: LucideIcons.x,
                        tooltip: l10n.close,
                        onTap: close,
                      ),
                      _ => null,
                    },
                    trailing: switch (fullScreen) {
                      false => HeaderIconButton(
                        icon: LucideIcons.maximize2,
                        tooltip: l10n.tooltipWithKey(l10n.fullScreen, key),
                        onTap: _toggleFullScreen,
                      ),
                      true => HeaderIconButton(
                        icon: LucideIcons.minimize2,
                        tooltip: l10n.tooltipWithKey(
                          l10n.exitFullScreen,
                          key,
                        ),
                        onTap: _toggleFullScreen,
                      ),
                      null => null,
                    },
                  ),
                Expanded(
                  child: _Content(
                    search: _search,
                    trayKey: _trayKey,
                    onHowCable: widget.onHowCable,
                    onExitFullScreen: switch (fullScreen) {
                      true => _toggleFullScreen,
                      _ => null,
                    },
                    fullScreenKey: key,
                  ),
                ),
              ],
            ),
            if (fullScreen != null)
              Positioned(
                top: switch (barShown) {
                  true => MirrorWindowBar.height + Spacing.d12,
                  false => Spacing.d12,
                },
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Center(
                    child: AnimatedOpacity(
                      opacity: switch (_hint) {
                        true => 1,
                        false => 0,
                      },
                      duration: const Duration(milliseconds: 200),
                      child: _Hint(l10n.desktopFullScreenHint(key)),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A word on the desktop, such as how to leave full screen.
class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: palette.text.withValues(alpha: 0.85),
        shape: const RoundedSuperellipseBorder(borderRadius: Spacing.r12),
      ),
      child: Padding(
        padding: EdgeInsets.all(Spacing.d12),
        child: Text(
          text,
          style: context.fluffyTheme.typography.caption1.copyWith(
            color: palette.background,
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.search,
    required this.trayKey,
    required this.onHowCable,
    required this.onExitFullScreen,
    required this.fullScreenKey,
  });

  final FocusNode search;

  /// The dock's tray, for what the desktop asks over it.
  final GlobalKey trayKey;
  final VoidCallback onHowCable;

  /// Leaves full screen, from the dock; null out of it.
  final VoidCallback? onExitFullScreen;
  final String fullScreenKey;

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

    final l10n = context.mirroringL10n;
    final leftBehind = context.select<PhoneDesktop, String?>(
      (desktop) => desktop.launcher.leftBehind,
    );
    final welcome = context.select<PhoneDesktop, bool>(
      (desktop) => desktop.welcome,
    );
    // What the desktop says over its windows, one thing at a time.
    DesktopNotice? noticeOf(DesktopPreferences preferences) =>
        switch ((leftBehind, welcome)) {
          // An app moved to the phone that the phone didn't bring forward: it
          // is there, behind what it shows.
          (final app?, _) => DesktopNotice(
            title: l10n.desktopLeftBehindTitle(app, desktop.deviceName),
            body: l10n.desktopLeftBehindBody,
            dismissLabel: l10n.close,
            onDismiss: desktop.launcher.dismissLeftBehind,
          ),
          // The first time: where the phone's apps are.
          (null, true) => DesktopNotice(
            title: l10n.desktopWelcomeTitle(desktop.deviceName),
            body: switch (preferences.keymap.label(DesktopCommand.launcher)) {
              final keys? => l10n.desktopWelcomeBody(keys),
              null => l10n.desktopWelcomeBodyNoKeys,
            },
            dismissLabel: l10n.close,
            onDismiss: () => unawaited(desktop.dismissWelcome()),
            icon: LucideIcons.lightbulb,
            tone: .accent,
            accent: preferences.accent.color(preferences.dark),
          ),
          _ => null,
        };

    final desktopView = FluffyDesktop(
      controller: desktop.controller,
      preferences: desktop.preferences,
      // The computer shows the time already.
      showClock: false,
      // A minimized window shows nothing, so its apps' pictures stop.
      visible: FeatureWindowShown.of(context),
      settingsId: PhoneDesktop.settingsId,
      wallpaperStore: context.read<DesktopViewModel>().wallpaper,
      notifications: desktop.notifications,
      media: desktop.media,
      system: desktop.battery,
      sound: desktop.sound,
      chooseWallpaper: () =>
          pickPicture(label: context.mirroringL10n.desktopPictures),
      // An app with no launcher icon, such as Android System, takes the
      // icon its notifications carry, or its initial.
      iconBuilder: (id, size) =>
          switch ((id, desktop.appOf(id) ?? desktop.notifications?.appOf(id))) {
            (PhoneDesktop.settingsId, _) => DesktopSettingsIcon(size: size),
            (_, final app?) => AppIcon(app: app, size: size),
            _ => SizedBox.square(dimension: size),
          },
      // What is open on the phone changes as the launcher looks, and
      // Settings opens and closes with the windows.
      systemTrayBuilder: (context) => PhoneDesktopTray(
        key: trayKey,
        onExitFullScreen: onExitFullScreen,
        fullScreenKey: fullScreenKey,
      ),
      // What is open on the phone's own screen, at the top of the
      // launcher: click to bring it over, ✕ to close it there.
      launcherSection: () => _onPhoneSection(context, desktop),
      launcherSectionChanges: desktop.launcher,
    );

    return Stack(
      fit: .expand,
      children: [
        // The desktop's automatic theme follows Ferret's, not the computer's.
        MediaQuery(
          data: MediaQuery.of(context).copyWith(
            platformBrightness: switch (context.fluffyTheme.isDark) {
              true => .dark,
              false => .light,
            },
          ),
          // On a Mac, the desktop's commands are in the menu bar while
          // its window has the keyboard, with the keys picked for them.
          child: ListenableBuilder(
            listenable: desktop.preferences,
            builder: (context, child) => WindowMenus(
              menus: [
                desktopPlatformMenu(
                  controller: desktop.controller,
                  keymap: desktop.preferences.keymap,
                  notifications: desktop.notifications != null,
                ),
              ],
              child: child ?? const SizedBox.shrink(),
            ),
            child: desktopView,
          ),
        ),
        // The keys and the accent the person picked show as they change.
        ListenableBuilder(
          listenable: desktop.preferences,
          builder: (context, _) => switch (noticeOf(desktop.preferences)) {
            final notice? => Positioned(
              top: Spacing.d12,
              left: Spacing.d12,
              right: Spacing.d12,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: context.palette.background,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: Spacing.r12,
                      ),
                    ),
                    child: notice,
                  ),
                ),
              ),
            ),
            null => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }
}

/// The apps open on the phone's own screen, for the top of the launcher:
/// pressed, one comes into a window; ✕ closes it on the phone; its menu
/// also force stops it. Null while there are none.
LauncherSection? _onPhoneSection(BuildContext context, PhoneDesktop desktop) {
  final open = switch (desktop.launcher.state) {
    DesktopReady(:final onPhone) => onPhone,
    _ => const <({PhoneApp app, PhoneTask task})>[],
  };
  if (open.isEmpty) {
    return null;
  }

  final l10n = context.mirroringL10n;
  final canClose = desktop.launcher.canCloseOnPhone;
  return LauncherSection(
    title: l10n.desktopOnPhone(desktop.deviceName),
    items: [
      for (final (:app, :task) in open)
        LauncherItem(
          app: PhoneDesktop.appIdOf(app),
          label: app.label,
          onPressed: () => unawaited(desktop.launcher.moveFromPhone(app, task)),
          onClose: switch (canClose) {
            true => () => unawaited(desktop.closeOnPhone(app, task)),
            false => null,
          },
          closeLabel: l10n.closeAppNamed(app.label),
          menu: [
            MenuEntry(
              label: l10n.desktopOpenInWindow,
              icon: LucideIcons.appWindow,
              onSelected: () =>
                  unawaited(desktop.launcher.moveFromPhone(app, task)),
            ),
            if (canClose) ...[
              MenuEntry(
                label: l10n.close,
                icon: LucideIcons.x,
                onSelected: () => unawaited(desktop.closeOnPhone(app, task)),
              ),
              MenuEntry(
                label: l10n.forceStop,
                icon: LucideIcons.octagonX,
                startsGroup: true,
                onSelected: () => unawaited(desktop.forceStop(app)),
              ),
            ],
          ],
        ),
    ],
  );
}
