import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shell/l10n/l10n.dart';
import 'package:shell/models/models.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// How sending a drop goes, for the card that holds it: where it goes and
/// what it is, with a progress bar, then a check, or what went wrong.
class DropProgressCard extends StatelessWidget {
  const DropProgressCard({
    super.key,
    required this.icon,
    required this.title,
    required this.fileCount,
    required this.phase,
    required this.onClose,
    this.folderCount = 0,
    this.kind = .files,
  });

  final IconData icon;

  /// The icon, and the room between it and the words.
  static double get iconSize => Spacing.d24;
  static double get iconGap => Spacing.d12;

  /// Where it goes and how that went, such as "Sending to Pixel 9".
  final String title;

  /// Everything dropped, folders included.
  final int fileCount;

  /// How many of [fileCount] are folders.
  final int folderCount;

  /// What was dropped: files, text or a link.
  final DropKind kind;
  final DropPhase phase;

  /// Puts a failed send away, by the ✕ in the corner.
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = context.shellL10n;
    final detail = switch (phase) {
      DropFailed(:final reason) when reason.isNotEmpty => reason,
      DropFailed() => l10n.dropFailedDetail,
      _ => switch (kind) {
        .files => _items(l10n),
        .text => l10n.dropKindText,
        .link => l10n.dropKindLink,
      },
    };

    return Semantics(
      container: true,
      liveRegion: true,
      child: _row(context, detail),
    );
  }

  /// "3 files", "1 folder" or "2 files and 1 folder".
  String _items(ShellLocalizations l10n) {
    final files = fileCount - folderCount;

    return switch ((files, folderCount)) {
      (_, 0) => l10n.dropFileCount(files),
      (0, _) => l10n.dropFolderCount(folderCount),
      _ => l10n.dropFilesAndFolders(
        l10n.dropFileCount(files),
        l10n.dropFolderCount(folderCount),
      ),
    };
  }

  Widget _row(BuildContext context, String detail) {
    final l10n = context.shellL10n;
    final palette = context.palette;
    final typography = context.fluffyTheme.typography;

    return Row(
      children: [
        Icon(icon, size: iconSize, color: palette.text),
        SizedBox(width: iconGap),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Row(
                crossAxisAlignment: .start,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: typography.base1.copyWith(
                        color: palette.text,
                        fontWeight: .w600,
                      ),
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                  ),
                  if (phase is DropFailed) ...[
                    Spacing.h8,
                    // A stop of its own, not part of the words read out.
                    Semantics(
                      container: true,
                      child: OutsetTouchTarget(
                        child: Tappable(
                          tooltip: l10n.dropClose,
                          onTap: onClose,
                          enableHover: true,
                          enableHoverOverlay: true,
                          hoverOverlayBorderRadius: Spacing.d12,
                          hoverOverlayColorTint: palette.text,
                          child: Padding(
                            padding: EdgeInsets.all(Spacing.d4),
                            child: Icon(
                              LucideIcons.x,
                              size: Spacing.d16,
                              color: palette.mutedText,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              Spacing.vertical(Spacing.d2),
              Text(
                detail,
                style: typography.caption1.copyWith(
                  color: palette.mutedText,
                ),
              ),
              if (phase case DropSending(:final fraction)) ...[
                Spacing.v8,
                FluffyProgressBar(
                  value: fraction.clamp(0, 1).toDouble(),
                  color: palette.accent,
                  backgroundColor: switch (context.isDark) {
                    true => palette.background,
                    false => palette.surface,
                  },
                ),
              ],
            ],
          ),
        ),
        if (phase is DropSent) ...[
          Spacing.h12,
          Icon(
            LucideIcons.circleCheck,
            size: Spacing.d24,
            color: palette.success,
          ),
        ],
      ],
    );
  }
}
