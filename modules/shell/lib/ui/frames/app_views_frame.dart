import 'dart:ui';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app.dart';
import 'package:shell/services/services.dart';

/// Draws the app once per view Ferret has: the main one, and the desktop
/// window while it is open. A feature's own window is one more view, with
/// only what the feature draws. Goes to `runWidget`, above any view.
class AppViewsFrame extends StatelessWidget {
  const AppViewsFrame({super.key, required this.views, required this.builder});

  final AppViews views;

  /// The app for one view, around the navigator that view owns.
  final Widget Function(GlobalKey<NavigatorState> navigatorKey) builder;

  @override
  Widget build(BuildContext context) {
    final window = context.select<AppViews, FlutterView?>(
      (views) => views.window,
    );

    final featureView = context.select<FeatureWindowHost?, FlutterView?>(
      (host) => host?.view,
    );
    final featureWindow = context.select<FeatureWindowHost?, FeatureWindow?>(
      (host) => host?.window,
    );
    final alongside = context.select<FeatureWindowHost?, List<AlongsideView>>(
      (host) => host?.alongside ?? const [],
    );
    final panelView = context.select<FloatingPanelHost?, FlutterView?>(
      (host) => host?.view,
    );
    final panelBuilder = context.select<FloatingPanelHost?, WidgetBuilder?>(
      (host) => host?.builder,
    );
    final menubar = context.read<FerretMenubar?>();

    return ViewCollection(
      views: [
        View(
          key: ValueKey(views.main.viewId),
          view: views.main,
          child: builder(views.mainNavigatorKey),
        ),
        if (window != null)
          View(
            key: ValueKey(window.viewId),
            view: window,
            child: builder(views.windowNavigatorKey),
          ),
        if ((featureView, featureWindow) case (final view?, final window?))
          View(
            key: ValueKey(view.viewId),
            view: view,
            child: FeatureWindowView(window: window),
          ),
        for (final open in alongside)
          View(
            key: ValueKey(open.view.viewId),
            view: open.view,
            child: FeatureWindowView(
              window: open.window,
              shown: open.shown,
            ),
          ),
        if ((panelView, panelBuilder, menubar) case (
          final view?,
          final builder?,
          final menubar?,
        ))
          View(
            key: ValueKey(view.viewId),
            view: view,
            child: FloatingPanelView(builder: builder, menubar: menubar),
          ),
      ],
    );
  }
}
