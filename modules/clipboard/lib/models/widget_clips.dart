import 'package:clipboard/models/clip_entry.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_system/ferret_system.dart';

/// Which clips a home screen widget may show, and how: text that arrived
/// from another device and went on the clipboard as it is, never a private
/// clip or a one-time code, and one line of it.
abstract final class WidgetClips {
  /// How many clips a widget gets.
  static const limit = 5;

  /// How many characters of a clip a widget gets: one line's worth.
  static const previewLength = 80;

  /// The newest clips of [history] (newest first) a widget may show.
  static List<HomeWidgetClip> of(List<ClipEntry> history) => [
    for (final entry in history.where(shows).take(limit))
      (
        id: entry.id,
        preview: previewOf(entry.item.text),
        deviceName: entry.deviceNames.firstOrNull ?? '',
        at: entry.at,
      ),
  ];

  /// Whether [entry] may show in a widget.
  static bool shows(ClipEntry entry) {
    if (entry.direction != .received || entry.skip != .none) {
      return false;
    }

    if (!entry.hasContent || entry.isSensitive || entry.isImage) {
      return false;
    }

    final text = entry.item.text;
    return text.trim().isNotEmpty && !OneTimeCode.isIn(text);
  }

  /// The clip with [id] in [history], when a widget may show it.
  static ClipEntry? find(List<ClipEntry> history, String id) =>
      history.where((entry) => entry.id == id && shows(entry)).firstOrNull;

  /// [text] on one line: its first line that isn't blank, with runs of
  /// spaces made one, cut at [previewLength].
  static String previewOf(String text) {
    final line = text
        .split('\n')
        .map((line) => line.trim().replaceAll(RegExp(r'\s+'), ' '))
        .firstWhere((line) => line.isNotEmpty, orElse: () => '');
    if (line.length <= previewLength) {
      return line;
    }

    return '${line.substring(0, previewLength - 1)}…';
  }
}
