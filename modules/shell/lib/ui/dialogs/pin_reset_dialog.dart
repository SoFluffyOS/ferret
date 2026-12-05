import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// "Reset the Ferret PIN on Work PC?" on the owner's phone, with the
/// computer's name large, so nobody approves the wrong one. Approve goes
/// on to unlocking this phone; [onAnswer] hears the choice.
class PinResetDialog extends StatelessWidget {
  const PinResetDialog({
    super.key,
    required this.deviceName,
    required this.onAnswer,
  });

  final String deviceName;
  final ValueChanged<bool> onAnswer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;
    final typography = context.fluffyTheme.typography;

    return FerretDialogCard(
      title: Text(l10n.resetAskTitle(deviceName)),
      content: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Text(
            deviceName,
            style: typography.title2.copyWith(color: context.palette.text),
          ),
          Spacing.v8,
          Text(l10n.resetAskBody(deviceName)),
        ],
      ),
      actions: [
        Button(
          mainAxisSize: .max,
          variant: .primary,
          label: l10n.resetApprove,
          tooltip: l10n.resetApprove,
          onPressed: () => onAnswer(true),
        ),
        Spacing.v8,
        GhostButton(
          mainAxisSize: .max,
          label: l10n.resetDecline,
          tooltip: l10n.resetDecline,
          onPressed: () => onAnswer(false),
        ),
      ],
    );
  }
}
