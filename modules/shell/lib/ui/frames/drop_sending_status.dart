import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:shell/view_models/view_models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// How [send] goes, and what to do about it: Hide and Cancel on the way,
/// ✕ and Try again once it failed.
class DropSendingStatus extends StatelessWidget {
  const DropSendingStatus({super.key, required this.send});

  final DropSend send;

  @override
  Widget build(BuildContext context) {
    final phase = context.select<OsDropViewModel, DropPhase>(
      (_) => send.phase,
    );
    final canCancel = context.select<OsDropViewModel, bool>(
      (_) => send.canCancel,
    );
    final devices = context.select<EngineHost, List<DeviceStatus>>(
      (host) => host.devices,
    );
    final viewModel = context.read<OsDropViewModel>();
    final l10n = context.shellL10n;
    final (name, icon) = switch (send.target) {
      DeviceDropTarget(:final deviceId, :final name) => (
        name,
        _iconOf(devices, deviceId),
      ),
      _ => (l10n.dropAllDevicesName, LucideIcons.monitorSmartphone),
    };
    final title = switch (phase) {
      DropSent() => l10n.dropSentTo(name),
      DropFailed() => l10n.dropFailedTo(name),
      _ => l10n.dropSendingTo(name),
    };
    final actions = switch (phase) {
      DropSending() => [
        RowActionButton(
          label: l10n.dropHide,
          onPressed: viewModel.hideSend,
        ),
        if (canCancel)
          RowActionButton(
            label: l10n.dropCancel,
            onPressed: () => unawaited(viewModel.cancelSend()),
          ),
      ],
      DropFailed(:final canResume) => [
        RowActionButton(
          label: switch (canResume) {
            true => l10n.dropResume,
            false => l10n.dropTryAgain,
          },
          isPrimary: true,
          onPressed: () => unawaited(viewModel.retry()),
        ),
      ],
      _ => const <Widget>[],
    };

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        DropProgressCard(
          icon: icon,
          title: title,
          fileCount: send.itemCount,
          folderCount: send.folderCount,
          kind: send.kind,
          phase: phase,
          onClose: viewModel.closeFailed,
        ),
        if (actions.isNotEmpty) ...[
          Spacing.v12,
          // Under the words, away from the ✕ that does the opposite.
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: DropProgressCard.iconSize + DropProgressCard.iconGap,
            ),
            child: Wrap(
              spacing: Spacing.d8,
              runSpacing: Spacing.d8,
              children: actions,
            ),
          ),
        ],
      ],
    );
  }

  IconData _iconOf(List<DeviceStatus> devices, String deviceId) {
    for (final status in devices) {
      if (status.device.id == deviceId) {
        return deviceIconFor(status.device.formFactor, status.device.platform);
      }
    }

    return LucideIcons.monitorSmartphone;
  }
}
