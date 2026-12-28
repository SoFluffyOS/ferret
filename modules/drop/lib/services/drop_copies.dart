import 'dart:io';

import 'package:drop/services/transfer_journal.dart';
import 'package:path/path.dart' as p;

/// The copies made of things dropped on Ferret that were no file on this
/// computer yet, such as a mail's attachment or a picture's data. On
/// Windows and Linux `ferret_drag` writes them to folders of their own in
/// the temporary folder, and nobody else deletes them.
class DropCopies {
  DropCopies({Directory? root, bool? supported})
    : _root = root ?? Directory.systemTemp,
      _isSupported = supported ?? (Platform.isWindows || Platform.isLinux);

  /// What the names of the folders `ferret_drag` makes start with.
  static const folderPrefix = 'ferret-drops';

  /// How long a copy that was never sent, or failed to, stays: a day more
  /// than the transfer it may belong to ([TransferJournal.keptFor]).
  static const keptFor = Duration(days: 8);

  final Directory _root;
  final bool _isSupported;

  /// Whether every one of [paths] is such a copy, never a file of the
  /// person's own.
  bool areCopies(List<String> paths) =>
      _isSupported && paths.isNotEmpty && paths.every(_isCopy);

  bool _isCopy(String path) {
    if (!p.isWithin(_root.path, path)) {
      return false;
    }

    final parts = p.split(p.relative(path, from: _root.path));
    return parts.length > 2 && parts.first == folderPrefix ||
        parts.length > 1 && parts.first.startsWith('$folderPrefix-');
  }

  /// Deletes what was left behind longer than [keptFor] ago.
  Future<void> sweep({DateTime? now}) async {
    if (!_isSupported) {
      return;
    }

    final oldest = (now ?? DateTime.now()).subtract(keptFor);
    await for (final folder in _folders()) {
      try {
        final made = (await folder.stat()).modified;
        if (made.isBefore(oldest)) {
          await folder.delete(recursive: true);
        }
      } on FileSystemException {
        // Another app still reads it, or another user owns it.
        continue;
      }
    }
  }

  Stream<Directory> _folders() async* {
    await for (final entry in _list(_root)) {
      final name = p.basename(entry.path);
      if (name == folderPrefix) {
        yield* _list(entry);
      }

      if (name.startsWith('$folderPrefix-')) {
        yield entry;
      }
    }
  }

  /// The folders in [folder], without following links.
  Stream<Directory> _list(Directory folder) => folder
      .list(followLinks: false)
      .where((entry) => entry is Directory)
      .cast<Directory>()
      .handleError((_) {}, test: (error) => error is FileSystemException);
}
