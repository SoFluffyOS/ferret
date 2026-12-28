import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/frames/drop_sending_status.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:shell/view_models/view_models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// How sending goes, in a small view such as the popover: a card between
/// the page and the shelf. It takes its own room, so the page ends above
/// it and nothing on it is covered. Nothing in a window, which has
/// `DropCornerCard`.
class DropFooterCard extends StatelessWidget {
  const DropFooterCard({super.key});

  /// Between the view's edges, or the shelf, and the card.
  static double get inset => Spacing.d8;

  @override
  Widget build(BuildContext context) {
    final send = context.select<OsDropViewModel, DropSend?>(
      (drop) => drop.cardSend,
    );
    if (send == null || WindowLayout.splits(context)) {
      return const SizedBox.shrink();
    }

    return PageEndFade(
      child: ColoredBox(
        color: context.palette.background,
        child: Padding(
          padding: EdgeInsets.all(inset),
          child: DropCardPanel(
            radius: Corners.concentric(Corners.popover, inset),
            floats: false,
            child: DropSendingStatus(send: send),
          ),
        ),
      ),
    );
  }
}
