import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_drag/ferret_drag.dart';

/// Drags out of Ferret on Windows and Linux.
class SystemDragOut implements DragOut {
  const SystemDragOut(this._drag);

  final FerretDrag _drag;

  @override
  Future<bool> files(int viewId, List<String> paths) =>
      _drag.startFiles(viewId, paths);

  @override
  Future<bool> promisedFiles(int viewId, List<PromisedFile> files) =>
      _drag.startPromisedFiles(viewId, [
        for (final file in files)
          PromisedDrag(name: file.name, image: file.image, fetch: file.fetch),
      ]);

  @override
  Future<bool> text(int viewId, String text, {bool isLink = false}) =>
      _drag.startText(viewId, text, isLink: isLink);
}
