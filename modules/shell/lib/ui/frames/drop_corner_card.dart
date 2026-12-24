import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/drop_sending_status.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:shell/view_models/view_models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// How sending goes, in a window: a card in the pane's corner over the
/// page that stays. It sits in the window's corner, so its corner follows
/// the window's at the same gap from the side and the bottom. Nothing in a
/// small view, which has `DropFooterCard`.
class DropCornerCard extends StatelessWidget {
  const DropCornerCard({super.key});

  /// Between the window's edges and the card.
  static double get inset => Spacing.d4;

  static double get radius => Corners.concentric(Corners.window, inset);

  @override
  Widget build(BuildContext context) {
    final send = context.select<OsDropViewModel, DropSend?>(
      (drop) => drop.cardSend,
    );
    if (send == null || !WindowLayout.splits(context)) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: EdgeInsets.all(inset),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PaneWidths.narrowContent),
          child: DropCardPanel(
            radius: radius,
            floats: true,
            child: DropSendingStatus(send: send),
          ),
        ),
      ),
    );
  }
}
