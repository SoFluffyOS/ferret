import 'dart:async';

import 'package:drop/l10n/l10n.dart';
import 'package:drop/models/models.dart';
import 'package:drop/ui/frames/transfer_actions.dart';
import 'package:drop/view_models/view_models.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Drop's lines in Activity: each transfer, pinned with its progress while
/// bytes move, then where it went, with Open and Show in Finder. Files a
/// device offers and waits on, such as a phone without Ferret, sit under
/// Needs you with their size, Decline and Accept. A send waiting for a
/// PIN stays on the card, where the PIN is typed. [onOfferDetails] shows
/// all there is to know about an offer before answering it.
List<ActivityItem> dropActivity(
  DropLocalizations l10n,
  DropViewModel viewModel, {
  ValueChanged<Transfer>? onOfferDetails,
}) {
  final texts = TransferTexts(l10n);

  return [
    for (final transfer in viewModel.transfers)
      if (transfer.needsAnswer && transfer.status.isActive)
        _offer(l10n, texts, viewModel, transfer, onOfferDetails)
      else if (!transfer.needsAnswer && !viewModel.needsPin(transfer))
        ActivityItem(
          id: 'drop.${transfer.id}',
          deviceId: transfer.deviceId,
          icon: _icon(transfer),
          tone: _tone(transfer),
          title: _title(l10n, texts, transfer),
          detail: _detail(l10n, texts, viewModel, transfer),
          at: transfer.startedAt,
          pinned: transfer.status.isActive || transfer.isPaused,
          progress: switch (transfer.status) {
            .transferring || .verifying => transfer.progress,
            _ => null,
          },
          actions: _actions(l10n, texts, viewModel, transfer),
          files: _savedFiles(transfer),
          onHidden: (isHidden) =>
              viewModel.feature.setHidden(transfer.id, isHidden: isHidden),
        ),
  ];
}

/// Where a received file was saved, when it is a path on this device.
List<String> _savedFiles(Transfer transfer) {
  if (transfer.isOutgoing || transfer.isText || transfer.status != .done) {
    return const [];
  }

  if (transfer.folderLocation case final folder?) {
    return [folder];
  }

  return [
    for (final file in transfer.files)
      if (file.location case final location? when !location.contains('://'))
        location,
  ];
}

/// "Ana's Pixel wants to send" · "2 files · 6 MB", and the PIN to compare
/// for Quick Share or the code for a Ferret guest.
ActivityItem _offer(
  DropLocalizations l10n,
  TransferTexts texts,
  DropViewModel viewModel,
  Transfer transfer,
  ValueChanged<Transfer>? onDetails,
) {
  final what = switch (transfer.isText) {
    true => l10n.activityText,
    false => l10n.activityOfferSize(
      texts.title(transfer),
      texts.size(transfer.totalBytes),
    ),
  };

  return ActivityItem(
    id: 'drop.${transfer.id}',
    icon: LucideIcons.arrowDown,
    tone: .accent,
    title: l10n.activityOffer(transfer.deviceName),
    detail: [
      what,
      if (transfer.quickShare case final origin?) l10n.noticePin(origin.pin),
      if (transfer.guestCode case final code?)
        l10n.noticeCode(TransferTexts.spacedCode(code)),
    ].join(' · '),
    at: transfer.startedAt,
    pinned: true,
    needsYou: true,
    onTap: switch (onDetails) {
      final onDetails? => () => onDetails(transfer),
      null => null,
    },
    actions: [
      ActivityAction(
        label: l10n.actionDecline,
        onPressed: () => viewModel.decline(transfer),
      ),
      ActivityAction(
        label: l10n.actionAccept,
        primary: true,
        onPressed: () => viewModel.accept(transfer),
      ),
    ],
  );
}

IconData _icon(Transfer transfer) => switch (transfer.status) {
  .failed when transfer.isPaused => LucideIcons.pause,
  .failed => LucideIcons.triangleAlert,
  _ => switch ((transfer.isOutgoing, transfer.isFolder)) {
    (true, true) => LucideIcons.folderUp,
    (true, false) => LucideIcons.arrowUp,
    (false, true) => LucideIcons.folderDown,
    (false, false) => LucideIcons.arrowDown,
  },
};

FeatureTone _tone(Transfer transfer) => switch (transfer.status) {
  .failed when transfer.isPaused => .warning,
  .failed => .danger,
  .cancelled => .muted,
  _ => .normal,
};

/// "IMG_2041.jpg from Pixel 9", "3 files to Pixel 9".
String _title(
  DropLocalizations l10n,
  TransferTexts texts,
  Transfer transfer,
) {
  final what = switch (transfer.isText) {
    true => l10n.activityText,
    false => texts.title(transfer),
  };

  return switch (transfer.isOutgoing) {
    true => l10n.activityTo(what, transfer.deviceName),
    false => l10n.activityFrom(what, transfer.deviceName),
  };
}

String _detail(
  DropLocalizations l10n,
  TransferTexts texts,
  DropViewModel viewModel,
  Transfer transfer,
) {
  // The person at the other device compares this code before saying yes.
  if ((transfer.isOutgoing, transfer.status, transfer.guestCode) case (
    true,
    TransferStatus.waiting,
    final code?,
  )) {
    return l10n.guestSendingCode(
      transfer.deviceName,
      TransferTexts.spacedCode(code),
    );
  }

  if (transfer.status.isActive) {
    return texts.progress(transfer, isWeak: viewModel.isWeak(transfer));
  }

  if (transfer.status != .done) {
    return texts.status(transfer);
  }

  if (transfer.isOutgoing) {
    return l10n.activitySent;
  }

  if (transfer.isText) {
    return texts.preview(transfer.text ?? '');
  }

  final folder = viewModel.receiveFolderText(l10n);
  if (folder.isEmpty) {
    return l10n.activitySaved;
  }

  return l10n.activitySavedTo(folder);
}

List<ActivityAction> _actions(
  DropLocalizations l10n,
  TransferTexts texts,
  DropViewModel viewModel,
  Transfer transfer,
) {
  if (transfer.status.isActive) {
    return [
      ActivityAction(
        label: l10n.actionCancel,
        onPressed: () => unawaited(viewModel.cancel(transfer)),
      ),
    ];
  }

  if (transfer.isPaused) {
    return [
      ActivityAction(
        label: l10n.actionCancel,
        onPressed: () => unawaited(viewModel.cancel(transfer)),
      ),
      if (viewModel.canRetry(transfer))
        ActivityAction(
          label: retryLabel(l10n, viewModel, transfer),
          onPressed: () => unawaited(viewModel.retry(transfer)),
        ),
    ];
  }

  return switch ((transfer.status, transfer.isOutgoing, transfer.isText)) {
    (.done, false, true) => [
      ActivityAction(
        label: l10n.actionCopy,
        onPressed: () => unawaited(viewModel.copy(transfer)),
      ),
    ],
    (.done, false, false) => [
      if (transfer.files.length == 1 || transfer.isFolder)
        ActivityAction(
          label: l10n.actionOpen,
          onPressed: () => unawaited(viewModel.open(transfer)),
        ),
      ActivityAction(
        label: texts.revealLabel(),
        onPressed: () => unawaited(viewModel.reveal(transfer)),
      ),
    ],
    (.failed, _, _) when viewModel.canMakeRoom(transfer) => [
      ActivityAction(
        label: makeRoomLabel(l10n),
        onPressed: () => unawaited(viewModel.makeRoom()),
      ),
    ],
    (.failed, _, _) when viewModel.canSendLoose(transfer) => [
      if (viewModel.canRetry(transfer))
        ActivityAction(
          label: l10n.actionRetry,
          onPressed: () => unawaited(viewModel.retry(transfer)),
        ),
      ActivityAction(
        label: l10n.actionSendLoose,
        primary: true,
        onPressed: () => unawaited(viewModel.sendLoose(transfer)),
      ),
    ],
    (.failed, _, _) when viewModel.canRetry(transfer) => [
      ActivityAction(
        label: retryLabel(l10n, viewModel, transfer),
        onPressed: () => unawaited(viewModel.retry(transfer)),
      ),
    ],
    _ => const [],
  };
}
