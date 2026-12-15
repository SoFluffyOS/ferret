import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/ui/widgets/app_icon.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// One app in Ferret Desktop's launcher: its icon and name, a dot under it
/// while its window is open. Right-click or a long press offers [menu].
class AppTile extends StatelessWidget {
  const AppTile({
    super.key,
    required this.app,
    required this.onOpen,
    this.isOpen = false,
    this.isFirst = false,
    this.menu = const [],
  });

  static final double width = Spacing.d84;
  static final double iconSize = Spacing.d48;

  final PhoneApp app;
  final VoidCallback onOpen;

  /// Its window is open: opening it again brings it forward.
  final bool isOpen;

  /// What Enter in the search field opens.
  final bool isFirst;
  final List<MenuEntry> menu;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return ContextMenuRegion(
      entries: menu,
      child: Tappable(
        onTap: onOpen,
        child: Semantics(
          button: true,
          label: app.label,
          excludeSemantics: true,
          child: Container(
            width: width,
            padding: EdgeInsets.symmetric(vertical: Spacing.d8),
            decoration: BoxDecoration(
              color: switch (isFirst) {
                true => palette.accent.withValues(alpha: 0.1),
                false => null,
              },
              borderRadius: BorderRadius.circular(Spacing.d12),
            ),
            child: Column(
              mainAxisSize: .min,
              children: [
                AppIcon(app: app, size: iconSize),
                Spacing.v6,
                Text(
                  app.label,
                  maxLines: 2,
                  overflow: .ellipsis,
                  textAlign: .center,
                  style: typography.caption1.copyWith(color: palette.text),
                ),
                Spacing.v4,
                Container(
                  width: Spacing.d4,
                  height: Spacing.d4,
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: switch (isOpen) {
                      true => palette.mutedText,
                      false => null,
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
