import 'package:ferret_drag/ferret_drag.dart';
import 'package:ferret_menubar/ferret_menubar.dart';

/// Things other apps drag over Ferret's windows, whichever way this
/// computer brings them.
abstract interface class ViewDrops {
  /// Each event names the view it is over.
  Stream<PopoverDrag> get drags;

  /// Takes drags over the view [viewId] from now on.
  Future<void> watch(int viewId);

  /// Says whether a drop where the pointer is now, over the view [viewId],
  /// would be taken.
  Future<void> setDropAllowed(int viewId, {required bool allowed});
}

/// A Mac's, whose windows the menubar plugin makes and watches itself.
class MenubarViewDrops implements ViewDrops {
  const MenubarViewDrops(this._menubar);

  final FerretMenubar _menubar;

  @override
  Stream<PopoverDrag> get drags => _menubar.drags;

  @override
  Future<void> watch(int viewId) async {}

  @override
  Future<void> setDropAllowed(int viewId, {required bool allowed}) =>
      _menubar.setDropAllowed(viewId, allowed: allowed);
}

/// Windows' and Linux's.
class SystemViewDrops implements ViewDrops {
  SystemViewDrops(this._drag);

  final FerretDrag _drag;

  @override
  late final Stream<PopoverDrag> drags = _drag.events
      .map(_dragOf)
      .asBroadcastStream();

  @override
  Future<void> watch(int viewId) => _drag.watch(viewId);

  @override
  Future<void> setDropAllowed(int viewId, {required bool allowed}) =>
      _drag.setDropAllowed(viewId, allowed: allowed);

  static PopoverDrag _dragOf(DragEvent event) => switch (event) {
    DragEntered(
      :final viewId,
      :final position,
      :final count,
      :final content,
      :final fromApp,
    ) =>
      PopoverDragEntered(
        viewId,
        position,
        count,
        kind: switch (content) {
          .files => .files,
          .text => .text,
          .link => .link,
        },
        fromApp: fromApp,
      ),
    DragMoved(:final viewId, :final position) => PopoverDragMoved(
      viewId,
      position,
    ),
    DragExited(:final viewId) => PopoverDragExited(viewId),
    FilesDropped(:final viewId, :final paths, :final position) =>
      PopoverDragDropped(viewId, paths, position),
    TextDropped(
      :final viewId,
      :final text,
      :final position,
      :final isLink,
    ) =>
      PopoverTextDropped(viewId, text, position, isLink: isLink),
  };
}
