import 'dart:ui';

/// What is dragged. A picture dragged as data counts as a file.
enum DragContent { files, text, link }

/// Something that happened while a drag was over one of the app's views.
/// Positions are logical pixels from that view's top left.
sealed class DragEvent {
  const DragEvent(this.viewId);

  /// The Flutter view the drag is over.
  final int viewId;
}

final class DragEntered extends DragEvent {
  const DragEntered(
    super.viewId,
    this.position, {
    required this.count,
    required this.content,
    required this.fromApp,
  });

  final Offset position;

  /// How many files, 1 for text and links, or 0 when the other app doesn't
  /// say.
  final int count;
  final DragContent content;

  /// The drag started in this app.
  final bool fromApp;
}

final class DragMoved extends DragEvent {
  const DragMoved(super.viewId, this.position);

  final Offset position;
}

/// The drag left the view or was cancelled.
final class DragExited extends DragEvent {
  const DragExited(super.viewId);
}

final class FilesDropped extends DragEvent {
  const FilesDropped(super.viewId, this.paths, this.position);

  final List<String> paths;
  final Offset position;
}

final class TextDropped extends DragEvent {
  const TextDropped(
    super.viewId,
    this.text,
    this.position, {
    required this.isLink,
  });

  final String text;
  final bool isLink;
  final Offset position;
}
