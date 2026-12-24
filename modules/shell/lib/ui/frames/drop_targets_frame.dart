import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/drop_choosing_tiles.dart';
import 'package:shell/view_models/view_models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// While files are dragged in, a small view (a phone, the popover) becomes
/// one big tile per device (offline ones faded) plus "All my devices". A
/// window keeps its page: its device list and pane are the targets. Once
/// a device is picked, the page is back: how sending goes shows on a card.
class DropTargetsFrame extends StatelessWidget {
  const DropTargetsFrame({super.key});

  @override
  Widget build(BuildContext context) {
    final phase = context.select<OsDropViewModel, DropPhase>(
      (drop) => drop.phase,
    );
    final fromApp = context.select<OsDropViewModel, bool>(
      (drop) => drop.fromApp,
    );
    if (phase is! DropChoosing) {
      return const SizedBox.shrink();
    }

    if (!phase.held && (fromApp || WindowLayout.splits(context))) {
      return const SizedBox.shrink();
    }

    return ColoredBox(
      color: context.palette.background,
      child: Padding(
        padding: EdgeInsets.all(Spacing.d16),
        child: DropChoosingTiles(held: phase.held),
      ),
    );
  }
}
