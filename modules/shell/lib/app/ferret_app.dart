import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app_view.dart';
import 'package:shell/app/shell_scope.dart';
import 'package:shell/app/tray_popover_scope.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/ui.dart';
import 'package:shell/view_models/view_models.dart';

/// The whole app: theme, localizations, navigation and the home page.
///
/// With [views] it draws every view Ferret has (the popover and the desktop
/// window on a Mac) and must be given to `runWidget`. Without, it draws the
/// one view it is put in.
class FerretApp extends StatelessWidget {
  const FerretApp({
    super.key,
    required this.host,
    required this.pause,
    required this.features,
    required this.featureContext,
    this.menubar,
    this.drops,
    this.views,
    this.trayViews,
    this.navigation,
    this.featureWindows,
    this.floatingPanel,
    this.quit,
    this.appLock,
  });

  final EngineHost host;

  /// Shared with the Android service notification, so a pause from either
  /// place shows in both.
  final PauseController pause;
  final List<FeatureUi> features;
  final FeatureContext featureContext;

  /// The macOS menubar, for files dropped on its icon.
  final FerretMenubar? menubar;

  /// Things dragged over any of Ferret's windows, on computers.
  final ViewDrops? drops;

  final AppViews? views;

  /// The window and the popover under the tray icon, on Windows. The window
  /// is the view the app is put in.
  final AppViews? trayViews;

  /// Every view's navigation, when something outside the app (the menubar)
  /// needs to go places too. Without, the app keeps its own.
  final WindowNavRegistry? navigation;

  /// The window a feature opens for itself, drawn next to [views].
  final FeatureWindowHost? featureWindows;

  /// The floating panel a feature shows over other apps, such as the shelf
  /// while dragging.
  final FloatingPanelHost? floatingPanel;

  /// How Quit ends Ferret. Without, Quit only ends the app.
  final AppQuit? quit;

  /// The Ferret PIN, which puts every view behind the lock screen while
  /// locked. Without, Ferret never locks.
  final AppLock? appLock;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: host),
        ChangeNotifierProvider.value(value: pause),
        ChangeNotifierProvider<ValueNotifier<Locale?>>.value(
          value: AppLocale.chosen,
        ),
        if (views case final views?) ChangeNotifierProvider.value(value: views),
        if (views case final views?)
          ChangeNotifierProvider.value(value: views.windowMenus),
        Provider<WindowMenuBar?>.value(value: views?.windowMenus.bar),
        if (trayViews?.trayPopover case final popover?)
          ChangeNotifierProvider.value(value: popover),
        if (menubar case final menubar?) Provider.value(value: menubar),
        Provider<ViewDrops?>.value(value: drops),
        Provider<DropHandover?>(create: (_) => DropHandover()),
        Provider<DragOut?>.value(value: featureContext.dragOut),
        if (featureWindows case final featureWindows?)
          ChangeNotifierProvider.value(value: featureWindows),
        if (floatingPanel case final floatingPanel?)
          ChangeNotifierProvider.value(value: floatingPanel),
        Provider.value(value: quit ?? AppQuit()),
        if (appLock case final appLock?)
          ChangeNotifierProvider.value(value: appLock),
        Provider<WindowNavRegistry>(
          create: (_) => navigation ?? WindowNavRegistry(featureContext),
          lazy: false,
        ),
      ],
      child: ShellScope(
        features: features,
        featureContext: featureContext,
        child: switch (views) {
          null => AlongsideViewsFrame(
            popover: _trayPopover(),
            child: AppView(
              navigatorKey:
                  trayViews?.mainNavigatorKey ?? featureContext.navigatorKey,
              menubar: menubar,
            ),
          ),
          final views => AppViewsFrame(
            views: views,
            builder: (navigatorKey) =>
                AppView(navigatorKey: navigatorKey, menubar: menubar),
          ),
        },
      ),
    );
  }

  WidgetBuilder? _trayPopover() {
    final views = trayViews;
    final popover = views?.trayPopover;
    if (views == null || popover == null) {
      return null;
    }

    return (context) => TickerMode(
      enabled: context.select<TrayPopover, bool>((popover) => popover.isShown),
      child: TrayPopoverScope(
        onClose: () => unawaited(popover.hide()),
        onOpenWindow: () => unawaited(views.moveToWindow()),
        child: AppView(navigatorKey: popover.navigatorKey),
      ),
    );
  }
}
