import 'dart:io';

import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:drop/services/file_names.dart';
import 'package:drop/services/receive_part.dart';
import 'package:drop/services/receive_store.dart';
import 'package:drop/services/stale_parts.dart';
import 'package:path/path.dart' as p;

/// Saves received files into a plain folder, such as ~/Downloads/Ferret.
/// Parts live in a hidden folder inside it, so the final move is a rename.
/// The parts folder goes away once nothing is left in it.
class FolderReceiveStore implements ReceiveStore {
  FolderReceiveStore(this.folder, {this.freeSpace, HideFolder? hide})
    : _hide = hide ?? hideOnWindows;

  /// Resolves the receive folder each time, so a changed setting applies to
  /// the next file.
  final Future<String> Function() folder;

  /// Reads the bytes free on the volume that holds a path. Without it the
  /// free space is unknown and every offer may go ahead.
  final Future<int?> Function(String path)? freeSpace;

  /// Marks a folder hidden where a leading dot doesn't: Windows.
  final HideFolder _hide;

  static const _partsFolder = '.ferret-partial';
  static const _maxAttempts = 10000;

  /// Folders claimed by transfers under way, so two that arrive at once
  /// never share one, even before either wrote a file.
  final Set<String> _claimed = {};

  @override
  Future<Directory> partsDirectory() async {
    final parts = Directory(p.join(await folder(), _partsFolder));
    await _makeHidden(parts);
    return parts;
  }

  Future<void> _makeHidden(Directory parts) async {
    if (await parts.exists()) {
      return;
    }

    await parts.create(recursive: true);
    try {
      await _hide(parts);
    } on Object catch (error) {
      printDebug('Drop left the parts folder visible: $error');
    }
  }

  @override
  Future<String> reserveFolder(String name) async {
    final base = await folder();
    await Directory(base).create(recursive: true);

    for (var attempt = 0; attempt < _maxAttempts; attempt++) {
      final candidate = FileNames.numberedFolder(name, attempt);
      final path = p.join(base, candidate);
      final taken =
          candidate == _partsFolder ||
          _claimed.contains(path) ||
          await FileSystemEntity.type(path, followLinks: false) !=
              FileSystemEntityType.notFound;
      if (taken) {
        continue;
      }

      _claimed.add(path);
      await Directory(path).create();
      return candidate;
    }

    throw FileSystemException('No free name for the received folder', name);
  }

  @override
  Future<ReceivedFile> save(
    File part, {
    required String name,
    required String mime,
    String? folder,
    DateTime? modified,
  }) async {
    final base = await this.folder();
    final target = Directory(
      p.normalize(p.joinAll([base, ...?folder?.split('/')])),
    );
    if (folder != null && !p.isWithin(base, target.path)) {
      throw FileSystemException('A received folder points outside', folder);
    }

    await target.create(recursive: true);

    for (var attempt = 0; attempt < _maxAttempts; attempt++) {
      final candidate = FileNames.numbered(name, attempt);
      final path = p.join(target.path, candidate);
      if (!await _reserve(path)) {
        continue;
      }

      try {
        await _move(part, path);
      } on FileSystemException {
        // Only the empty file that held the name, or half a copy.
        await _discard(File(path));
        rethrow;
      }

      await _touch(path, modified);
      await _tidy(part.parent);
      return ReceivedFile(location: path, name: candidate);
    }

    throw FileSystemException('No free name for the received file', name);
  }

  @override
  Future<List<ReceivePart>> partsFor(
    String id,
    List<PartTarget> files, {
    Map<int, String> places = const {},
  }) async {
    final parts = await partsDirectory();
    return [
      for (final (index, target) in files.indexed)
        _part(
          _partAt(places[index], '$id-$index.part') ??
              File(p.join(parts.path, '$id-$index.part')),
          target,
        ),
    ];
  }

  FilePart _part(File file, PartTarget target) => FilePart(
    file,
    prepare: () => _makeHidden(file.parent),
    onDelete: () => _tidy(file.parent),
    onSave: (part, {modified}) => save(
      part,
      name: target.name,
      mime: target.mime,
      folder: target.folder,
      modified: modified,
    ),
  );

  /// The part called [name] at [place], where it may be from before the
  /// receive folder was changed. Null when there is none.
  File? _partAt(String? place, String name) {
    if (place == null ||
        p.basename(place) != name ||
        p.basename(p.dirname(place)) != _partsFolder) {
      return null;
    }

    final file = File(place);
    return switch (file.existsSync()) {
      true => file,
      false => null,
    };
  }

  @override
  Future<void> deleteStaleParts(
    DateTime oldest, {
    required Set<String> keep,
  }) async => StaleParts.delete(
    Directory(p.join(await folder(), _partsFolder)),
    oldest: oldest,
    keep: keep,
  );

  @override
  Future<int?> freeBytes() async => switch (freeSpace) {
    final read? => read(await folder()),
    null => null,
  };

  /// Creates an empty placeholder so two files saved at once never pick the
  /// same name. Returns false when the name is taken.
  Future<bool> _reserve(String path) async {
    if (await FileSystemEntity.type(path, followLinks: false) !=
        FileSystemEntityType.notFound) {
      return false;
    }

    try {
      await File(path).create(exclusive: true);
      return true;
    } on FileSystemException {
      return false;
    }
  }

  Future<void> _move(File part, String path) async {
    try {
      await part.rename(path);
    } on FileSystemException {
      final copy = await part.copy(path);
      final open = await copy.open(mode: FileMode.append);
      try {
        await open.flush();
      } finally {
        await open.close();
      }

      await part.delete();
    }
  }

  Future<void> _discard(File file) async {
    try {
      await file.delete();
    } on FileSystemException {
      return;
    }
  }

  /// Removes the parts folder once it holds nothing, so no empty folder is
  /// left behind. Parts kept to resume a transfer stay, and so does the
  /// folder around them.
  Future<void> _tidy(Directory parts) async {
    if (p.basename(parts.path) != _partsFolder) {
      return;
    }

    try {
      if (await parts.list().isEmpty) {
        await parts.delete();
      }
    } on FileSystemException {
      return;
    }
  }

  Future<void> _touch(String path, DateTime? modified) async {
    if (modified == null) {
      return;
    }

    try {
      await File(path).setLastModified(modified);
    } on FileSystemException catch (error) {
      printDebug('Drop kept the arrival time: ${error.osError?.message}');
    }
  }
}

/// Marks [folder] hidden.
typedef HideFolder = Future<void> Function(Directory folder);

/// Sets the Hidden attribute on Windows, where a leading dot doesn't hide a
/// folder. Elsewhere the dot already does.
Future<void> hideOnWindows(Directory folder) async {
  if (!Platform.isWindows) {
    return;
  }

  final result = await Process.run('attrib', ['+h', folder.path]);
  if (result.exitCode != 0) {
    throw ProcessException('attrib', ['+h', folder.path], '${result.stderr}');
  }
}
