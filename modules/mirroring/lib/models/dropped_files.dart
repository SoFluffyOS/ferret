import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:path/path.dart' as p;

/// What was dropped on a device's screen, sorted by what happens to it.
class DroppedFiles {
  const DroppedFiles({
    this.apks = const [],
    this.bundles = const [],
    this.files = const [],
    this.folders = const [],
  });

  /// Sorts [paths]: apps, app bundles Ferret can't install yet, the other
  /// files, and folders.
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

    return DroppedFiles(
      apks: apks,
      bundles: bundles,
      files: files,
      folders: folders,
    );
  }

  /// Apps split in several files, packed in one: Ferret copies them
  /// rather than installing them, for now.
  static const bundleExtensions = {'.apks', '.xapk', '.apkm'};

  /// Each app to install, as its files, from what each `.apk` says it is:
  /// a base with the splits of the same package and version code is one
  /// app, when there is exactly one base for them. Every other file is an
  /// app of its own, so an unrelated app dropped with a base and its
  /// splits goes on its own, whatever its name.
  static List<List<String>> appsOf(List<(String, AppPackage?)> apks) {
    // Each package and build in the order it first came, with its files;
    // a file nothing could be read from is a group of its own.
    final groups = <Object, List<(String, AppPackage?)>>{};
    for (final (index, (path, app)) in apks.indexed) {
      final Object key = switch (app) {
        final app? => (app.packageName, app.versionCode ?? app.version),
        null => index,
      };
      groups.putIfAbsent(key, () => []).add((path, app));
    }

    return [
      for (final files in groups.values)
        ...switch (_isOneApp(files)) {
          // The base first: it names the app, whatever its file is called.
          true => [
            [
              for (final (path, app) in files)
                if (app?.split == null) path,
              for (final (path, app) in files)
                if (app?.split != null) path,
            ],
          ],
          false => [
            for (final (path, _) in files) [path],
          ],
        },
    ];
  }

  /// One base and at least one of its splits, each split once: two files
  /// that say they are the same split leave Android to say no to each.
  static bool _isOneApp(List<(String, AppPackage?)> files) {
    final bases = files.where((file) => file.$2?.split == null).length;
    final splits = [for (final (_, app) in files) ?app?.split];
    return bases == 1 &&
        splits.isNotEmpty &&
        splits.toSet().length == splits.length;
  }

  final List<String> apks;
  final List<String> bundles;
  final List<String> files;
  final List<String> folders;

  bool get isEmpty =>
      apks.isEmpty && bundles.isEmpty && files.isEmpty && folders.isEmpty;
}
