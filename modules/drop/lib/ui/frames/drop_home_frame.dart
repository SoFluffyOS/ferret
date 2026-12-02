import 'dart:async';

import 'package:drop/l10n/l10n.dart';
import 'package:drop/models/models.dart';
import 'package:drop/ui/frames/other_phones_frame.dart';
import 'package:drop/ui/frames/transfer_actions.dart';
import 'package:drop/ui/widgets/widgets.dart';
import 'package:drop/view_models/view_models.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Drop's home card: active and recent transfers, or a hint to send some,
/// and, folded under "Receive from other apps", the switches that let
/// LocalSend devices and Quick Share on phones send here for a while.
class DropHomeFrame extends StatelessWidget {
  const DropHomeFrame({
    super.key,
    required this.onSendFiles,
    this.needsYouOnly = false,
  });

  /// Shows only what waits for the person here: a PIN to enter, and who
  /// may send here right now. Home uses it; offers to answer and
  /// everything else are lines from Drop's activity.
  final bool needsYouOnly;

  /// Picks files and a device, then sends.
  final VoidCallback onSendFiles;

  static const _shown = 5;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DropViewModel>();
    final transfers = context.select<DropViewModel, List<Transfer>>(
      (model) => switch (needsYouOnly) {
        true => model.needingPin,
        false => model.transfers,
      },
    );
    final canSend = context.select<DropViewModel, bool>(
      (model) => model.canSend,
    );
    final localSend = context.select<DropViewModel, bool>(
      (model) => model.localSendEnabled,
    );
    final receiving = context.select<DropViewModel, LocalSendReceiveState>(
      (model) => model.receiveState,
    );
    final quickShare = context.select<DropViewModel, bool>(
      (model) => model.quickShareEnabled,
    );
    final visibility = context.select<DropViewModel, QuickShareReceiveState>(
      (model) => model.quickShareState,
    );
    final hasFinished = context.select<DropViewModel, bool>(
      (model) => model.hasFinished,
    );
    final guestOnce = context.select<DropViewModel, bool>(
      (model) => model.isGuestOnce,
    );
    final l10n = context.dropL10n;
    final texts = context.transferTexts;

    return FeatureCard(
      icon: LucideIcons.send,
      title: l10n.title,
      subtitle: switch (transfers.isEmpty && !needsYouOnly) {
        true => _emptyLine(l10n),
        false => null,
      },
      trailing: switch (hasFinished && !needsYouOnly) {
        true => GhostButton(
          mainAxisSize: .min,
          label: l10n.clearFinished,
          onPressed: viewModel.clearFinished,
        ),
        false => null,
      },
      children: [
        for (final (index, transfer) in transfers.take(_shown).indexed) ...[
          if (index > 0) Spacing.v16,
          TransferTile(
            key: ValueKey(transfer.id),
            transfer: transfer,
            title: texts.title(transfer),
            status: texts.status(transfer),
            speed: texts.speed(
              transfer,
              isWeak: viewModel.isWeak(transfer),
            ),
            details: [
              ...texts.offerDetails(transfer),
              ...texts.folderDetails(transfer),
            ],
            actions: transferActions(
              viewModel,
              transfer,
              l10n,
              onEnterPin: (failed) =>
                  unawaited(_enterPin(context, viewModel, failed)),
            ),
            dismissLabel: l10n.actionDismiss,
            onDismiss: switch (transfer.status.isActive) {
              true => null,
              false => () => viewModel.dismiss(transfer),
            },
          ),
        ],
        // Allow once for Ferret guests alone has no other apps to sit
        // with, so it says it's open, with Stop, on the card.
        if (guestOnce && !localSend && !quickShare) ...[
          if (transfers.isNotEmpty) Spacing.v16,
          const OtherPhonesFrame(),
        ],
        if (localSend || quickShare) ...[
          if (transfers.isNotEmpty) Spacing.v16,
          DisclosureRow(
            title: l10n.otherApps,
            keepOpen: guestOnce || _isBusy(receiving) || _isVisible(visibility),
            children: const [OtherPhonesFrame()],
          ),
        ],
      ],
      actions: [
        if (canSend && !needsYouOnly)
          GhostButton(
            mainAxisSize: .min,
            label: l10n.sendFiles,
            icon: Icon(LucideIcons.upload, size: Spacing.d14),
            onPressed: onSendFiles,
          ),
      ],
    );
  }

  String _emptyLine(DropLocalizations l10n) => switch (defaultTargetPlatform) {
    .android || .iOS => l10n.cardEmptyPhone,
    _ => l10n.cardEmpty,
  };

  bool _isBusy(LocalSendReceiveState state) =>
      state.isStarting || state.isOn || state.problem != null;

  bool _isVisible(QuickShareReceiveState state) =>
      state.isStarting || state.isOn || state.problem != null;

  Future<void> _enterPin(
    BuildContext context,
    DropViewModel viewModel,
    Transfer transfer,
  ) async {
    final l10n = context.dropL10n;
    final pin = await FerretTextDialog.show(
      context,
      title: l10n.pinTitle(transfer.deviceName),
      labelText: l10n.pinLabel,
      cancelText: l10n.actionCancel,
      confirmText: l10n.pinSend,
    );
    if (pin == null || pin.trim().isEmpty) {
      return;
    }

    await viewModel.retryWithPin(transfer, pin);
  }
}
