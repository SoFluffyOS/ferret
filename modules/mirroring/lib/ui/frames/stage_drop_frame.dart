import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';

/// A device's screen as a place to drop files and apps on: while they are
/// dragged over it, a card says what a drop does. Where nothing can go,
/// such as a camera, it takes no drop.
class StageDropFrame extends StatelessWidget {
  const StageDropFrame({
    super.key,
    required this.deviceName,
    required this.child,
    this.way,
  });

  final String deviceName;
  final Widget child;

  /// How a drop goes, where it isn't the stage's, such as an app's own
  /// window on a cable.
  final DropWay? way;

  @override
  Widget build(BuildContext context) {
    final way =
        this.way ??
        context.select<ViewerViewModel?, DropWay>(
          (viewModel) => viewModel?.dropWay ?? .none,
        );
    final hovering = context.select<StageDropsViewModel, bool>(
      (drops) => drops.hovering,
    );
    final drops = context.read<StageDropsViewModel>();
    final l10n = context.mirroringL10n;
    if (!way.takesDrops) {
      return child;
    }

    final body = switch (way) {
      .adb => l10n.dropHoverAdb,
      .ferretAndroid => l10n.dropHoverFerret,
      .ferret || .none => null,
    };

    return DropReceiverRegion(
      receiver: drops,
      child: Stack(
        fit: .expand,
        children: [
          // Under the card the screen is a dimmed backdrop, so for that
          // moment it isn't there for a screen reader either.
          ExcludeSemantics(excluding: hovering, child: child),
          if (hovering)
            Positioned.fill(
              child: IgnorePointer(
                child: StageDropCard(
                  title: l10n.dropHoverTitle(deviceName),
                  body: body,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
