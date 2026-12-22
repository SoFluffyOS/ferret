import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app.dart';
import 'package:shell/services/services.dart';

/// On Windows and Linux, where Ferret draws its one main view, the windows
/// a feature opened alongside hang off it: each is one more view with
/// only what the feature draws. So does the Windows tray popover, with the
/// whole app in one column. Always there, so [child] keeps its state
/// as windows open and close.
class AlongsideViewsFrame extends StatelessWidget {
  const AlongsideViewsFrame({super.key, required this.child, this.popover});

  final Widget child;

  /// What the tray popover shows, where there is one.
  final WidgetBuilder? popover;

  @override
  Widget build(BuildContext context) {
    final alongside = context.select<FeatureWindowHost?, List<AlongsideView>>(
      (host) => host?.alongside ?? const [],
    );
    final popoverView = context.select<TrayPopover?, FlutterView?>(
      (popover) => popover?.view,
    );
    final views = [
      if ((popoverView, popover) case (final view?, final builder?))
        View(
          key: ValueKey(view.viewId),
          view: view,
          child: Builder(builder: builder),
        ),
      for (final open in alongside)
        View(
          key: ValueKey(open.view.viewId),
          view: open.view,
          child: FeatureWindowView(window: open.window, shown: open.shown),
        ),
    ];

    return ViewAnchor(
      view: switch (views) {
        [] => null,
        _ => ViewCollection(views: views),
      },
      child: child,
    );
  }
}
