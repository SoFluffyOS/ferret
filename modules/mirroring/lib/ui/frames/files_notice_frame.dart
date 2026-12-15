import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// The line over a device's screen about the files and apps dropped on
/// it, with what can be done about it.
class FilesNoticeFrame extends StatelessWidget {
  const FilesNoticeFrame({
    super.key,
    required this.deviceId,
    required this.deviceName,
  });

  /// Where the docs say what to turn on when a phone blocks installs from
  /// a computer.
  static final blockedHelp = Uri.parse(
    'https://ferret.sofluffy.io/docs/features/mirroring'
    '#when-the-phone-blocks-installs',
  );

  final String deviceId;
  final String deviceName;

  @override
  Widget build(BuildContext context) {
    final notice = context.select<StageDropsViewModel, FilesNotice?>(
      (drops) => drops.notice,
    );
    final hasCable = context.select<ViewerViewModel, bool>(
      (viewModel) => viewModel.hasCable,
    );
    final drops = context.read<StageDropsViewModel>();
    final viewModel = context.read<ViewerViewModel>();
    final l10n = context.mirroringL10n;
    if (notice == null) {
      return const SizedBox.shrink();
    }

    final device = deviceName;
    final (text, actionLabel, onAction) = switch (notice) {
      FilesCopying(overAdb: true, count: 1, :final name, :final fraction) => (
        l10n.filesCopying(name, device, _percent(fraction)),
        l10n.cancel,
        drops.cancelCopy,
      ),
      FilesCopying(overAdb: true, :final count, :final fraction) => (
        l10n.filesCopyingCount(count, device, _percent(fraction)),
        l10n.cancel,
        drops.cancelCopy,
      ),
      FilesCopying(count: 1, :final name, :final fraction) => (
        l10n.filesSending(name, device, _percent(fraction)),
        null,
        null,
      ),
      FilesCopying(:final count, :final fraction) => (
        l10n.filesSendingCount(count, device, _percent(fraction)),
        null,
        null,
      ),
      AppCopying(:final app, :final fraction) => (
        l10n.appCopying(app, device, _percent(fraction)),
        l10n.cancel,
        drops.cancelCopy,
      ),
      AppInstalling(slow: true, :final app) => (
        l10n.appInstallingCheck(app, device),
        null,
        null,
      ),
      AppInstalling(:final app, :final index, :final total) when total > 1 => (
        l10n.appInstallingOf(app, index, total),
        null,
        null,
      ),
      AppInstalling(:final app) => (l10n.appInstalling(app), null, null),
      AppInstalled(
        :final app,
        :final updated,
        canOpen: true,
        packageName: final packageName?,
      ) =>
        (
          _installedText(l10n, app, updated: updated),
          l10n.openApp,
          () => unawaited(drops.openApp(packageName)),
        ),
      AppInstalled(:final app, :final updated) => (
        _installedText(l10n, app, updated: updated),
        null,
        null,
      ),
      AppsInstalled(:final installed, failed: 0) => (
        l10n.appsInstalled(installed),
        null,
        null,
      ),
      AppsInstalled(:final installed, :final failed) => (
        l10n.appsInstalledSome(installed, failed),
        l10n.showFailed,
        drops.showFailures,
      ),
      AppFailed() => _failure(context, notice),
      FailureDetails(:final code) => (l10n.appFailureCode(code), null, null),
      FilesCopied(count: 1, :final name) => (
        l10n.filesInDownloads(name, device),
        null,
        null,
      ),
      FilesCopied(:final count) => (
        l10n.filesInDownloadsCount(count, device),
        null,
        null,
      ),
      BundleCopied(:final extension) => (
        l10n.bundleInDownloads(extension, device),
        null,
        null,
      ),
      FoldersSkipped() => (l10n.foldersNotYet, null, null),
      FilesFailed(count: 1, :final name) => (
        l10n.filesCouldNotSend(name, device),
        null,
        null,
      ),
      FilesFailed(:final count) => (
        l10n.filesCouldNotSendCount(count, device),
        null,
        null,
      ),
      FilesSentWithDrop(app: true, :final name) => (
        l10n.apkInDownloads(name, device),
        switch (hasCable) {
          true => l10n.how,
          false => null,
        },
        () => viewModel.openCableGuide(deviceId),
      ),
      FilesSentWithDrop(android: true, count: 1, :final name) => (
        l10n.filesInDownloads(name, device),
        null,
        null,
      ),
      FilesSentWithDrop(android: true, :final count) => (
        l10n.filesInDownloadsCount(count, device),
        null,
        null,
      ),
      FilesSentWithDrop(count: 1, :final name) => (
        l10n.filesSent(name, device),
        null,
        null,
      ),
      FilesSentWithDrop(:final count) => (
        l10n.filesSentCount(count, device),
        null,
        null,
      ),
    };

    return StageNoticeBar(
      text: text,
      actionLabel: actionLabel,
      onAction: onAction,
      dismissLabel: l10n.dismiss,
      onDismiss: drops.dismiss,
    );
  }

  /// One plain line for why [failed] didn't install, and the one thing to
  /// do about it, if any.
  (String, String?, VoidCallback?) _failure(
    BuildContext context,
    AppFailed failed,
  ) {
    final drops = context.read<StageDropsViewModel>();
    final l10n = context.mirroringL10n;
    final app = failed.app;
    final device = deviceName;
    void details() => drops.showDetails(failed);

    return switch (failed.failure) {
      .versionDowngrade when failed.retried => (
        l10n.appOlderFailed(app, device),
        l10n.showDetails,
        details,
      ),
      .versionDowngrade => (
        l10n.appNewerThere(device, app),
        l10n.installAnyway,
        () => drops.installAnyway(failed),
      ),
      .updateIncompatible => (
        l10n.appFromSomeoneElse(app, device),
        null,
        null,
      ),
      .insufficientStorage => (l10n.appNoSpace(device, app), null, null),
      .noMatchingAbis => (l10n.appWrongProcessor(app, device), null, null),
      .olderSdk => (l10n.appNeedsNewerAndroid(app), null, null),
      .userRestricted => (
        l10n.appInstallsBlocked(device),
        l10n.how,
        () => unawaited(launchUrl(blockedHelp)),
      ),
      .other => (l10n.appCouldNotInstall(app), l10n.showDetails, details),
    };
  }

  static String _installedText(
    MirroringLocalizations l10n,
    String app, {
    required bool updated,
  }) => switch (updated) {
    true => l10n.appUpdated(app),
    false => l10n.appInstalled(app),
  };

  static int _percent(double fraction) => (fraction * 100).floor();
}
