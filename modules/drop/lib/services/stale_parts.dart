import 'dart:io';

import 'package:path/path.dart' as p;

/// Part files nothing goes on with any more, such as after a crash took the
/// notes about them, or from a Ferret that kept none.
abstract final class StaleParts {
  /// What every part Ferret makes is called: the transfer and the file's
  /// place in it. Anything else in the folder isn't Ferret's to delete.
  static final _name = RegExp(r'^[A-Za-z0-9_-]{1,64}-\d+\.part$');

  /// Deletes the parts in [folder] last written before [oldest], but for
  /// those of the transfers in [keep]. Does nothing without the folder, and
  /// leaves it there: a transfer that starts right now may be about to
  /// write to it.
  static Future<void> delete(
    Directory folder, {
    required DateTime oldest,
    required Set<String> keep,
  }) async {
    if (await FileSystemEntity.type(folder.path, followLinks: false) !=
        FileSystemEntityType.directory) {
      return;
    }

    await for (final entry in folder.list(followLinks: false)) {
      final name = p.basename(entry.path);
      if (entry is! File ||
          !_name.hasMatch(name) ||
          keep.any((id) => name.startsWith('$id-'))) {
        continue;
      }

      try {
        if ((await entry.stat()).modified.isBefore(oldest)) {
          await entry.delete();
        }
      } on FileSystemException {
        // Finished or taken away meanwhile.
        continue;
      }
    }
  }
}
