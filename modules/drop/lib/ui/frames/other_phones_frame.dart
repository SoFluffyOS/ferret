import 'package:drop/l10n/l10n.dart';
import 'package:drop/models/models.dart';
import 'package:drop/ui/widgets/widgets.dart';
import 'package:drop/view_models/view_models.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Whether phones and computers without Ferret may send here: a row each
/// for LocalSend and Quick Share, where they are turned on, with the
/// countdown and one button to open or close. Drop's home card and the
/// Files settings both show it.
class OtherPhonesFrame extends StatelessWidget {
  const OtherPhonesFrame({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DropViewModel>();
    final localSend = context.select<DropViewModel, bool>(
      (model) => model.localSendEnabled,
    );
    final receiving = context.select<DropViewModel, LocalSendReceiveState>(
      (model) => model.receiveState,
    );
    final secondsLeft = context.select<DropViewModel, int?>(
      (model) => model.receiveSecondsLeft,
    );
    final quickShare = context.select<DropViewModel, bool>(
      (model) => model.quickShareEnabled,
    );
    final visibility = context.select<DropViewModel, QuickShareReceiveState>(
      (model) => model.quickShareState,
    );
    final visibleSecondsLeft = context.select<DropViewModel, int?>(
      (model) => model.quickShareSecondsLeft,
    );
    final guestOnce = context.select<DropViewModel, bool>(
      (model) => model.isGuestOnce,
    );
    final guestUnseen = context.select<DropViewModel, bool>(
      (model) => model.guestSeemsUnseen,
    );
    final l10n = context.dropL10n;
    final texts = context.transferTexts;

    final hint = context.fluffyTheme.typography.caption1.copyWith(
      color: context.palette.mutedText,
    );

    // "Allow once" is open: what a guest does, a hint when nobody seems to
    // see this device, and Stop, which also covers a Ferret guest alone.
    final rows = <Widget>[
      if (guestOnce) Text(l10n.guestWaiting, style: hint),
      if (guestUnseen) Text(l10n.guestUnseen, style: hint),
      if (guestOnce)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: GhostButton(
            mainAxisSize: .min,
            label: l10n.receiveStop,
            onPressed: viewModel.stopGuestOnce,
          ),
        ),
      if (localSend)
        ReceiveRow(
          title: l10n.receiveTitle,
          status: _receiveStatus(receiving, secondsLeft, l10n, texts),
          hasProblem: receiving.problem != null,
          actionLabel: _receiveAction(receiving, l10n),
          onAction: switch ((receiving.isStarting, receiving.isOn)) {
            (true, _) => null,
            (false, true) => viewModel.stopReceiving,
            (false, false) => viewModel.receiveFromLocalSend,
          },
        ),
      if (quickShare)
        ReceiveRow(
          icon: LucideIcons.smartphone,
          title: l10n.quickShareTitle,
          status: _visibilityStatus(
            visibility,
            visibleSecondsLeft,
            l10n,
            texts,
          ),
          hasProblem: visibility.problem != null,
          actionLabel: _visibilityAction(visibility, l10n),
          onAction: switch ((visibility.isStarting, visibility.isOn)) {
            (true, _) => null,
            (false, true) => viewModel.stopQuickShare,
            (false, false) => viewModel.receiveFromQuickShare,
          },
        ),
    ];

    return Column(
      crossAxisAlignment: .stretch,
      mainAxisSize: .min,
      children: [
        for (final (index, row) in rows.indexed) ...[
          if (index > 0) Spacing.v12,
          row,
        ],
      ],
    );
  }

  String _receiveStatus(
    LocalSendReceiveState state,
    int? secondsLeft,
    DropLocalizations l10n,
    TransferTexts texts,
  ) {
    if (state.isStarting) {
      return l10n.receiveStarting;
    }

    if (state.problem case final problem?) {
      return switch (problem) {
        LocalSendProblem.cannotListen => l10n.receiveCannotListen,
        LocalSendProblem.noIdentity => l10n.receiveNoIdentity,
      };
    }

    if (!state.isOn) {
      return l10n.receiveOff;
    }

    if (secondsLeft == null) {
      return l10n.receiveAlwaysOn(state.alias);
    }

    return l10n.receiveTimed(
      state.alias,
      texts.countdown(Duration(seconds: secondsLeft)),
    );
  }

  String _receiveAction(LocalSendReceiveState state, DropLocalizations l10n) {
    if (state.isOn) {
      return l10n.receiveStop;
    }

    if (state.problem != null) {
      return l10n.receiveTryAgain;
    }

    return l10n.receiveTurnOn;
  }

  String _visibilityStatus(
    QuickShareReceiveState state,
    int? secondsLeft,
    DropLocalizations l10n,
    TransferTexts texts,
  ) {
    if (state.isStarting) {
      return l10n.receiveStarting;
    }

    if (state.problem case final problem?) {
      return switch (problem) {
        QuickShareProblem.cannotListen => l10n.receiveCannotListen,
        QuickShareProblem.cannotAdvertise => l10n.quickShareCannotAdvertise,
      };
    }

    if (!state.isOn) {
      return l10n.quickShareOff;
    }

    if (secondsLeft == null || secondsLeft <= 0) {
      return l10n.quickShareFinishing;
    }

    return l10n.receiveTimed(
      state.name,
      texts.countdown(Duration(seconds: secondsLeft)),
    );
  }

  String _visibilityAction(
    QuickShareReceiveState state,
    DropLocalizations l10n,
  ) {
    if (state.isOn) {
      return l10n.receiveStop;
    }

    if (state.problem != null) {
      return l10n.receiveTryAgain;
    }

    return l10n.quickShareTurnOn;
  }
}
