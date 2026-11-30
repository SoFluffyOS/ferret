import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';
import 'package:updates/l10n/l10n.dart';
import 'package:updates/ui/widgets/widgets.dart';
import 'package:updates/view_models/view_models.dart';

/// The release notes of the newer Ferret, with Install where Ferret
/// installs itself, or Open Play Store for a Play install. Wider in a
/// window, so the notes read as a page.
abstract final class WhatsNewDialog {
  static Future<void> show(
    BuildContext context, {
    required UpdatesViewModel viewModel,
    required VoidCallback onOpenStore,
  }) async {
    final release = viewModel.release;
    if (release == null) {
      return;
    }

    final fluffyTheme = context.fluffyTheme;
    final l10n = context.updatesL10n;
    final controller = ScrollController();
    final version = release.versionText;
    void closeThen(VoidCallback next) {
      Navigator.of(context).pop();
      next();
    }

    final action = switch (viewModel.kind) {
      _ when viewModel.phase != .available => null,
      .playStore => (
        label: l10n.openPlayStore,
        tooltip: l10n.openPlayStoreTooltip,
        onPressed: () => closeThen(onOpenStore),
      ),
      final kind when kind.installsItself => (
        label: l10n.install,
        tooltip: l10n.installTooltip(version),
        onPressed: () => closeThen(() => unawaited(viewModel.install())),
      ),
      _ => null,
    };
    try {
      await showGeneralDialog<void>(
        context: context,
        barrierDismissible: true,
        barrierLabel: l10n.close,
        barrierColor: FluffyColors.barrier,
        transitionDuration: FluffyDurations.dialogTransition,
        transitionBuilder: (context, animation, _, child) =>
            FluffyDialogTransition(animation: animation, child: child),
        pageBuilder: (context, _, _) => FluffyTheme(
          data: fluffyTheme,
          child: WhatsNewCard(
            version: version,
            notes: release.notes,
            controller: controller,
            action: action,
          ),
        ),
      );
    } finally {
      controller.dispose();
    }
  }
}

/// The dialog itself, apart from how it opens, so it can be drawn alone.
class WhatsNewCard extends StatelessWidget {
  const WhatsNewCard({
    super.key,
    required this.version,
    required this.notes,
    required this.controller,
    this.action,
  });

  final String version;
  final String notes;
  final ScrollController controller;

  /// The next step beside Later, or null for Close alone.
  final ({String label, String tooltip, VoidCallback onPressed})? action;

  @override
  Widget build(BuildContext context) {
    final l10n = context.updatesL10n;
    final action = this.action;
    final hasAction = action != null;
    void close() => Navigator.of(context).pop();
    final closeButton = GhostFill(
      child: Button(
        variant: switch (hasAction) {
          true => .ghost,
          false => .primary,
        },
        label: switch (hasAction) {
          true => l10n.later,
          false => l10n.close,
        },
        titleExpand: .shrink,
        mainAxisSize: .max,
        onPressed: close,
      ),
    );

    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): close},
      child: Focus(
        autofocus: true,
        child: FerretDialogCard(
          maxWidth: switch (context.screenSize) {
            .small => null,
            _ => Spacing.d440,
          },
          title: Text(l10n.whatsNewTitle(version)),
          content: RawScrollbar(
            controller: controller,
            child: SingleChildScrollView(
              controller: controller,
              child: ReleaseNotesText(notes, empty: l10n.noNotes),
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(child: closeButton),
                if (action case final action?) ...[
                  Spacing.h8,
                  Expanded(
                    child: Button(
                      variant: .primary,
                      label: action.label,
                      tooltip: action.tooltip,
                      semanticLabel: action.tooltip,
                      titleExpand: .shrink,
                      mainAxisSize: .max,
                      onPressed: action.onPressed,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
