import 'dart:ui';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/app/app.dart';
import 'package:shell/services/services.dart';

/// On Windows and Linux, where Ferret draws its one main view, the windows
/// a feature opened alongside hang off it: each is one more view with
/// only what the feature draws. Always there, so [child] keeps its state
/// as windows open and close.
class AlongsideViewsFrame extends StatelessWidget {
  const AlongsideViewsFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final alongside = context
        .select<
          FeatureWindowHost?,
          List<({FeatureWindow window, FlutterView view})>
        >((host) => host?.alongside ?? const []);

    return ViewAnchor(
      view: switch (alongside) {
        [] => null,
        _ => ViewCollection(
          views: [
            for (final open in alongside)
              View(
                key: ValueKey(open.view.viewId),
                view: open.view,
                child: FeatureWindowView(window: open.window),
              ),
          ],
        ),
      },
      child: child,
    );
  }
}
