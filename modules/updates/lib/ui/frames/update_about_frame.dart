import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_updates/ferret_updates.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:updates/l10n/l10n.dart';
import 'package:updates/models/models.dart';
import 'package:updates/ui/update_activity.dart';
import 'package:updates/ui/widgets/widgets.dart';
import 'package:updates/view_models/view_models.dart';

/// Updates in About: the switch that says what the check sends, betas,
/// and the update itself, step by step where the person started it:
/// Install, the download, Android's permission and prompt, or why it
/// stopped.
class UpdateAboutFrame extends StatelessWidget {
  const UpdateAboutFrame({
    super.key,
    required this.onWhatsNew,
    required this.onDownloadPage,
  });

  final VoidCallback onWhatsNew;

  /// Opens the download page, or the Play Store for a Play install.
  final VoidCallback onDownloadPage;

  @override
  Widget build(BuildContext context) {
    final checks = context.select<UpdatesViewModel, bool>(
      (viewModel) => viewModel.checks,
    );
    final betas = context.select<UpdatesViewModel, bool>(
      (viewModel) => viewModel.betas,
    );
    context.select<UpdatesViewModel, (UpdatePhase, UpdateProblem?, double?)>(
      (viewModel) => (viewModel.phase, viewModel.problem, viewModel.progress),
    );
    final release = context.select<UpdatesViewModel, UpdateRelease?>(
      (viewModel) => viewModel.release,
    );
    final viewModel = context.read<UpdatesViewModel>();
    final l10n = context.updatesL10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        SectionTitle(l10n.title),
        GroupedCard(
          children: [
            SettingSwitchRow(
              title: l10n.checkSwitch,
              body: l10n.checkSwitchBody,
              value: checks,
              onChanged: (value) => unawaited(viewModel.setChecks(value)),
            ),
            if (checks)
              SettingSwitchRow(
                title: l10n.betaSwitch,
                body: l10n.betaSwitchBody,
                value: betas,
                onChanged: (value) => unawaited(viewModel.setBetas(value)),
              ),
            switch (release) {
              final release? => _releaseCell(l10n, viewModel, release),
              null => _checkCell(l10n, viewModel, checks: checks),
            },
          ],
        ),
      ],
    );
  }

  Widget _checkCell(
    UpdatesLocalizations l10n,
    UpdatesViewModel viewModel, {
    required bool checks,
  }) {
    final current = viewModel.currentVersion;
    final phase = viewModel.phase;

    return UpdateStatusCell(
      title: switch (phase) {
        .checking => l10n.checking,
        .failed => UpdateActivity.problemText(l10n, viewModel.problem),
        .upToDate => l10n.upToDate(current),
        _ when !checks => l10n.statusOff(current),
        _ => l10n.youHave(current),
      },
      danger: phase == .failed,
      actions: [
        GhostButton(
          mainAxisSize: .min,
          label: l10n.checkNow,
          tooltip: l10n.checkNowTooltip,
          semanticLabel: l10n.checkNowTooltip,
          enable: !phase.isBusy,
          onPressed: () => unawaited(viewModel.check()),
        ),
      ],
    );
  }

  Widget _releaseCell(
    UpdatesLocalizations l10n,
    UpdatesViewModel viewModel,
    UpdateRelease release,
  ) {
    final version = release.versionText;
    final kind = viewModel.kind;
    final whatsNew = GhostButton(
      mainAxisSize: .min,
      label: l10n.whatsNew,
      onPressed: onWhatsNew,
    );
    Widget primary(String label, VoidCallback onPressed, {String? tooltip}) =>
        Button(
          variant: .primary,
          label: label,
          tooltip: tooltip,
          semanticLabel: tooltip,
          titleExpand: .shrink,
          mainAxisSize: .max,
          onPressed: onPressed,
        );

    return switch (viewModel.phase) {
      .downloading ||
      .verifying ||
      .installing ||
      .restarting => UpdateStatusCell(
        title: l10n.ready(version),
        detail: UpdateActivity.progressText(l10n, viewModel),
        busy: true,
        progress: switch (viewModel.phase) {
          .downloading => viewModel.progress ?? 0,
          .restarting => 1,
          _ => null,
        },
        actions: [
          if (viewModel.phase == .downloading)
            GhostButton(
              mainAxisSize: .min,
              label: l10n.cancel,
              onPressed: viewModel.cancel,
            ),
        ],
      ),
      .needsPermission => UpdateStatusCell(
        title: l10n.permissionTitle,
        detail: l10n.permissionBody,
        primary: primary(
          l10n.openSettings,
          () => unawaited(viewModel.allowInstalls()),
          tooltip: l10n.openSettingsTooltip,
        ),
      ),
      .handedToSystem => UpdateStatusCell(
        title: l10n.ready(version),
        detail: l10n.confirmOnPhone,
        primary: primary(
          l10n.showPrompt,
          () => unawaited(viewModel.install()),
          tooltip: l10n.showPromptTooltip,
        ),
      ),
      .openedForYou => UpdateStatusCell(
        title: l10n.dragTitle,
        detail: l10n.dragBody,
      ),
      .failed when viewModel.problem == .checkFailed => UpdateStatusCell(
        title: l10n.checkFailed,
        danger: true,
        actions: [whatsNew],
      ),
      .failed => UpdateStatusCell(
        title: l10n.notInstalled,
        detail: UpdateActivity.problemText(l10n, viewModel.problem),
        danger: true,
        actions: [
          GhostButton(
            mainAxisSize: .min,
            label: l10n.downloadPage,
            tooltip: l10n.downloadPageTooltip,
            onPressed: onDownloadPage,
          ),
        ],
        primary: switch (viewModel.problem?.canRetry ?? false) {
          true => primary(
            l10n.tryAgain,
            () => unawaited(viewModel.install()),
          ),
          false => null,
        },
      ),
      _ => UpdateStatusCell(
        title: switch (kind.installsItself) {
          true => l10n.ready(version),
          false => l10n.readyOut(version),
        },
        detail: UpdateActivity.outDetail(l10n, viewModel),
        actions: [whatsNew],
        primary: switch (kind) {
          _ when kind.installsItself => primary(
            l10n.install,
            () => unawaited(viewModel.install()),
            tooltip: l10n.installTooltip(version),
          ),
          .playStore => primary(
            l10n.openPlayStore,
            onDownloadPage,
            tooltip: l10n.openPlayStoreTooltip,
          ),
          .manual => primary(
            l10n.downloadPage,
            onDownloadPage,
            tooltip: l10n.downloadPageTooltip,
          ),
          _ => null,
        },
      ),
    };
  }
}
