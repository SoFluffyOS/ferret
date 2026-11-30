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
    final phase = context.select<UpdatesViewModel, UpdatePhase>(
      (viewModel) => viewModel.phase,
    );
    final problem = context.select<UpdatesViewModel, UpdateProblem?>(
      (viewModel) => viewModel.problem,
    );
    context.select<UpdatesViewModel, double?>(
      (viewModel) => viewModel.progress,
    );
    final release = context.select<UpdatesViewModel, UpdateRelease?>(
      (viewModel) => viewModel.release,
    );
    final viewModel = context.read<UpdatesViewModel>();
    final l10n = context.updatesL10n;
    final current = viewModel.currentVersion;
    final checkNow = GhostButton(
      mainAxisSize: .min,
      label: l10n.checkNow,
      tooltip: l10n.checkNowTooltip,
      semanticLabel: l10n.checkNowTooltip,
      enable: !phase.isBusy,
      onPressed: () => unawaited(viewModel.check()),
    );
    final whatsNew = GhostButton(
      mainAxisSize: .min,
      label: l10n.whatsNew,
      onPressed: onWhatsNew,
    );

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
            switch ((release, phase, problem)) {
              (null, _, _) => UpdateStatusLine(
                text: switch (phase) {
                  .checking => l10n.checking,
                  .failed => UpdateActivity.problemText(l10n, problem),
                  .upToDate => l10n.upToDate(current),
                  _ when !checks => l10n.statusOff(current),
                  _ => l10n.youHave(current),
                },
                danger: phase == .failed,
                action: checkNow,
              ),
              (_, .failed, .checkFailed) => UpdateStatusLine(
                text: l10n.checkFailed,
                danger: true,
                action: whatsNew,
              ),
              (final release?, _, _) => Semantics(
                // Said again when the step changes, not at every percent.
                liveRegion: !phase.isBusy,
                child: _releaseRow(l10n, viewModel, release, whatsNew),
              ),
            },
          ],
        ),
      ],
    );
  }

  Widget _releaseRow(
    UpdatesLocalizations l10n,
    UpdatesViewModel viewModel,
    UpdateRelease release,
    Widget whatsNew,
  ) {
    final version = release.versionText;
    final kind = viewModel.kind;
    Widget action(String label, VoidCallback onPressed, {String? tooltip}) =>
        GhostButton(
          mainAxisSize: .min,
          label: label,
          tooltip: tooltip,
          semanticLabel: tooltip,
          onPressed: onPressed,
        );
    Widget actions(List<Widget> buttons) => Row(
      mainAxisSize: .min,
      children: [
        for (final (index, button) in buttons.indexed) ...[
          if (index > 0) Spacing.h8,
          button,
        ],
      ],
    );

    return switch (viewModel.phase) {
      .downloading || .verifying || .installing || .restarting => GroupedRow(
        title: l10n.ready(version),
        subtitle: UpdateActivity.progressText(l10n, viewModel),
        trailing: switch (viewModel.phase) {
          .downloading => action(l10n.cancel, viewModel.cancel),
          _ => null,
        },
      ),
      .needsPermission => GroupedRow(
        title: l10n.permissionTitle,
        subtitle: l10n.permissionBody,
        trailing: action(
          l10n.openSettings,
          () => unawaited(viewModel.allowInstalls()),
          tooltip: l10n.openSettingsTooltip,
        ),
      ),
      .handedToSystem => GroupedRow(
        title: l10n.ready(version),
        subtitle: l10n.confirmOnPhone,
        trailing: action(
          l10n.showPrompt,
          () => unawaited(viewModel.install()),
          tooltip: l10n.showPromptTooltip,
        ),
      ),
      .openedForYou => GroupedRow(
        title: l10n.dragTitle,
        subtitle: l10n.dragBody,
      ),
      .failed => GroupedRow(
        title: l10n.notInstalled,
        subtitle: UpdateActivity.problemText(l10n, viewModel.problem),
        trailing: switch (viewModel.problem?.canRetry ?? false) {
          true => action(
            l10n.tryAgain,
            () => unawaited(viewModel.install()),
          ),
          false => action(
            l10n.downloadPage,
            onDownloadPage,
            tooltip: l10n.downloadPageTooltip,
          ),
        },
      ),
      _ => GroupedRow(
        title: switch (kind.installsItself) {
          true => l10n.ready(version),
          false => l10n.readyOut(version),
        },
        subtitle: UpdateActivity.outDetail(l10n, viewModel),
        trailing: actions([
          whatsNew,
          ?switch (kind) {
            _ when kind.installsItself => action(
              l10n.install,
              () => unawaited(viewModel.install()),
              tooltip: l10n.installTooltip(version),
            ),
            .playStore => action(
              l10n.openPlayStore,
              onDownloadPage,
              tooltip: l10n.openPlayStoreTooltip,
            ),
            .manual => action(
              l10n.downloadPage,
              onDownloadPage,
              tooltip: l10n.downloadPageTooltip,
            ),
            _ => null,
          },
        ]),
      ),
    };
  }
}
