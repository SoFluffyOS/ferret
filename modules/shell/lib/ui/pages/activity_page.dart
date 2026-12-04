import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/app/app.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/frames.dart';

/// Everything that happened lately, not only the last three. Clear takes
/// away what is over at once; for a moment it can be undone.
class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  /// How long Undo stays after Clear.
  static const undoFor = Duration(seconds: 6);

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  Timer? _undoTimer;
  ActivityClears? _clears;

  /// Leaving the page ends the chance to undo, after the tree settles.
  @override
  void dispose() {
    _undoTimer?.cancel();
    if (_clears case final clears?) {
      scheduleMicrotask(clears.forgetUndo);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;
    final scope = ShellScope.of(context);
    final clears = _clears = ActivityClears.of(scope.featureContext);

    return ListenableBuilder(
      listenable: clears,
      builder: (context, _) => FeatureChangesListener(
        features: scope.features,
        builder: (context) => FerretPage(
          title: l10n.activityTitle,
          backLabel: l10n.back,
          actions: [
            switch ((clears.canUndo, _hasOver(context, scope))) {
              (false, false) => const SizedBox.shrink(),
              (true, _) => GhostButton(
                mainAxisSize: .min,
                label: l10n.activityUndo,
                onPressed: () {
                  _undoTimer?.cancel();
                  clears.undo();
                },
              ),
              (false, true) => GhostButton(
                mainAxisSize: .min,
                label: l10n.activityClear,
                tooltip: l10n.activityClearHint,
                onPressed: () => _clear(context, scope, clears),
              ),
            },
          ],
          children: const [ActivityFrame()],
        ),
      ),
    );
  }

  bool _hasOver(BuildContext context, ShellScope scope) => ActivityFeed.gather(
    context,
    scope.features,
    scope.featureContext,
  ).recent.isNotEmpty;

  void _clear(BuildContext context, ShellScope scope, ActivityClears clears) {
    final feed = ActivityFeed.gather(
      context,
      scope.features,
      scope.featureContext,
    );
    clears.clear(feed.recent);
    _undoTimer?.cancel();
    _undoTimer = Timer(ActivityPage.undoFor, clears.forgetUndo);
  }
}
