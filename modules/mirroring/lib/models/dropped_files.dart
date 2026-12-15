import 'package:path/path.dart' as p;

/// What was dropped on a device's screen, sorted by what happens to it.
class DroppedFiles {
  const DroppedFiles({
    this.apps = const [],
    this.bundles = const [],
    this.files = const [],
    this.folders = const [],
  });

  /// Sorts [paths]: apps one by one, or a base with its splits as one app;
  /// app bundles Ferret can't install yet; the other files; and folders.
  factory DroppedFiles.of(
    List<String> paths, {
    required bool Function(String path) isFolder,
  }) {
    final apks = <String>[];
    final bundles = <String>[];
    final files = <String>[];
    final folders = <String>[];
    for (final path in paths) {
      final extension = p.extension(path).toLowerCase();
      switch (extension) {
        case _ when isFolder(path):
          folders.add(path);
        case '.apk':
          apks.add(path);
        case final bundle when bundleExtensions.contains(bundle):
          bundles.add(path);
        default:
          files.add(path);
      }
    }

    final split = apks.length > 1 && apks.any(_isSplitPart);

    return DroppedFiles(
      apps: switch (split) {
        true => [apks],
        false => [
          for (final apk in apks) [apk],
        ],
      },
      bundles: bundles,
      files: files,
      folders: folders,
    );
  }

  /// Apps split in several files, packed in one: Ferret copies them
  /// rather than installing them, for now.
  static const bundleExtensions = {'.apks', '.xapk', '.apkm'};

  /// Each app to install, as its files: one `.apk`, or a base and its
  /// splits.
  final List<List<String>> apps;
  final List<String> bundles;
  final List<String> files;
  final List<String> folders;

  bool get isEmpty =>
      apps.isEmpty && bundles.isEmpty && files.isEmpty && folders.isEmpty;

  /// The base of an app in several files, or one of its splits.
  static bool _isSplitPart(String path) {
    final name = p.basename(path).toLowerCase();
    return name == 'base.apk' || name.startsWith('split_');
  }
}
