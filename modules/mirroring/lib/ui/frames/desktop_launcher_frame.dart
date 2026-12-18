import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/ui/widgets/widgets.dart';
import 'package:mirroring/view_models/view_models.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Ferret Desktop's launcher for one phone, search first: the field takes
/// the keyboard, Enter opens the first app found. Without a search: what
/// is open on the phone, favourites, recent, then every app.
class DesktopLauncherFrame extends StatelessWidget {
  const DesktopLauncherFrame({
    super.key,
    required this.searchFocus,
    required this.onHowCable,
  });

  final FocusNode searchFocus;

  /// Opens the cable steps, for a phone no cable reaches yet.
  final VoidCallback onHowCable;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final viewModel = context.read<DesktopLauncher>();
    final state = context.select<DesktopLauncher, DesktopLauncherState>(
      (viewModel) => viewModel.state,
    );
    final deviceName = context.select<DesktopLauncher, String>(
      (viewModel) => viewModel.deviceName,
    );

    return switch (state) {
      DesktopLoading() => MirrorMessage(
        icon: LucideIcons.layoutGrid,
        title: l10n.desktopLoading(deviceName),
      ),
      DesktopNeedsCable() => MirrorMessage(
        icon: LucideIcons.usb,
        title: l10n.desktopNeedsCableTitle(deviceName),
        body: l10n.desktopNeedsCableBody,
        actions: [
          MessageAction(label: l10n.how, primary: true, onPressed: onHowCable),
          MessageAction(label: l10n.tryAgain, onPressed: viewModel.refresh),
        ],
      ),
      DesktopNeedsAndroid10(:final androidVersion) => MirrorMessage(
        icon: LucideIcons.smartphone,
        title: l10n.desktopNeedsAndroidTitle,
        body: l10n.desktopNeedsAndroidBody(deviceName, androidVersion),
      ),
      DesktopNeedsDecoder(:final package) => MirrorMessage(
        icon: LucideIcons.triangleAlert,
        tone: .warning,
        title: l10n.endDecoderMissingTitle,
        body: switch (package) {
          final package? => l10n.endDecoderMissingBody(deviceName, package),
          null => l10n.endDecoderMissingWindowsBody(deviceName),
        },
        actions: [
          MessageAction(
            label: l10n.tryAgain,
            primary: true,
            onPressed: viewModel.refresh,
          ),
        ],
      ),
      DesktopUnreachable() => MirrorMessage(
        icon: LucideIcons.triangleAlert,
        tone: .warning,
        title: l10n.desktopUnreachableTitle(deviceName),
        body: l10n.appFailedBody,
        actions: [
          MessageAction(
            label: l10n.tryAgain,
            primary: true,
            onPressed: viewModel.refresh,
          ),
        ],
      ),
      DesktopNoApps() => MirrorMessage(
        icon: LucideIcons.layoutGrid,
        title: l10n.desktopNoAppsTitle,
        body: l10n.desktopNoAppsBody(deviceName),
        actions: [
          MessageAction(
            label: l10n.tryAgain,
            primary: true,
            onPressed: viewModel.refresh,
          ),
        ],
      ),
      DesktopReady() => _Apps(searchFocus: searchFocus),
    };
  }
}

class _Apps extends StatelessWidget {
  const _Apps({required this.searchFocus});

  final FocusNode searchFocus;

  @override
  Widget build(BuildContext context) {
    final l10n = context.mirroringL10n;
    final viewModel = context.read<DesktopLauncher>();
    final deviceName = context.select<DesktopLauncher, String>(
      (viewModel) => viewModel.deviceName,
    );
    final query = context.select<DesktopLauncher, String>(
      (viewModel) => viewModel.query,
    );
    final results = context.select<DesktopLauncher, List<PhoneApp>>(
      (viewModel) => viewModel.results,
    );
    final onPhone = context
        .select<DesktopLauncher, List<({PhoneApp app, PhoneTask task})>>(
          (viewModel) => switch (viewModel.state) {
            DesktopReady(:final onPhone) => onPhone,
            _ => const [],
          },
        );
    final favourites = context.select<DesktopLauncher, List<PhoneApp>>(
      (viewModel) => viewModel.favourites,
    );
    final recent = context.select<DesktopLauncher, List<PhoneApp>>(
      (viewModel) => viewModel.recent,
    );
    final limitReachedFor = context.select<DesktopLauncher, String?>(
      (viewModel) => viewModel.limitReachedFor,
    );
    final leftBehind = context.select<DesktopLauncher, String?>(
      (viewModel) => viewModel.leftBehind,
    );
    // Rebuilds the dots under the apps whose windows open and close.
    context.select<DesktopLauncher, int>(
      (viewModel) => viewModel.openWindows,
    );
    final isSearching = query.trim().isNotEmpty;

    Widget tile(PhoneApp app, {VoidCallback? onOpen, bool isFirst = false}) {
      final isFavourite = viewModel.isFavourite(app);
      return AppTile(
        app: app,
        isOpen: viewModel.isOpen(app),
        isFirst: isFirst,
        onOpen: onOpen ?? () => viewModel.open(app),
        menu: [
          MenuEntry(
            label: switch (isFavourite) {
              true => l10n.desktopRemoveFavourite,
              false => l10n.desktopAddFavourite,
            },
            icon: switch (isFavourite) {
              true => LucideIcons.starOff,
              false => LucideIcons.star,
            },
            onSelected: () =>
                viewModel.setFavourite(app, favourite: !isFavourite),
          ),
        ],
      );
    }

    final sections = switch (isSearching) {
      true => [
        if (results.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: Spacing.d24),
            child: Text(
              l10n.desktopNoResults(query.trim()),
              textAlign: .center,
              style: context.fluffyTheme.typography.base2.copyWith(
                color: context.palette.mutedText,
              ),
            ),
          ),
        if (results.isNotEmpty)
          AppSection(
            title: l10n.desktopAllApps,
            tiles: [
              for (final (index, app) in results.indexed)
                tile(app, isFirst: index == 0),
            ],
          ),
      ],
      false => [
        if (onPhone.isNotEmpty)
          AppSection(
            title: l10n.desktopOnPhone(deviceName),
            tiles: [
              for (final open in onPhone)
                tile(
                  open.app,
                  onOpen: () => viewModel.moveFromPhone(open.app, open.task),
                ),
            ],
          ),
        if (favourites.isNotEmpty)
          AppSection(
            title: l10n.desktopFavourites,
            tiles: [for (final app in favourites) tile(app)],
          ),
        if (recent.isNotEmpty)
          AppSection(
            title: l10n.desktopRecent,
            tiles: [for (final app in recent) tile(app)],
          ),
        AppSection(
          title: l10n.desktopAllApps,
          tiles: [for (final app in results) tile(app)],
        ),
      ],
    };

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        InputText(
          focusNode: searchFocus,
          hintText: l10n.desktopSearchHint(deviceName),
          onChanged: viewModel.search,
          onSubmitted: (_) => viewModel.openFirstResult(),
          textInputAction: .search,
        ),
        if (limitReachedFor case final app?) ...[
          Spacing.v12,
          DesktopNotice(
            title: l10n.desktopLimitTitle(deviceName),
            body: l10n.desktopLimitBody(app),
            dismissLabel: l10n.close,
            onDismiss: viewModel.dismissLimit,
          ),
        ],
        if (leftBehind case final app?) ...[
          Spacing.v12,
          DesktopNotice(
            title: l10n.desktopLeftBehindTitle(app, deviceName),
            body: l10n.desktopLeftBehindBody,
            dismissLabel: l10n.close,
            onDismiss: viewModel.dismissLeftBehind,
          ),
        ],
        Spacing.v16,
        ...sections,
      ],
    );
  }
}
