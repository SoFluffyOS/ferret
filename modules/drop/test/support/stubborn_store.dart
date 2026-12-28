import 'dart:io';

import 'package:drop/drop.dart';

/// Saves into a plain folder, but fails the first time file [failsAt] is
/// put in place, like a disk that is full for a moment.
class StubbornStore extends FolderReceiveStore {
  StubbornStore(super.folder, {required this.failsAt, this.before});

  final int failsAt;

  /// Runs before that one failure, such as to let later files be saved
  /// first.
  final Future<void> Function()? before;
  bool _hasFailed = false;

  @override
  Future<ReceivedFile> save(
    File part, {
    required String name,
    required String mime,
    String? folder,
    DateTime? modified,
  }) async {
    if (!_hasFailed && part.path.endsWith('-$failsAt.part')) {
      _hasFailed = true;
      await before?.call();
      throw const FileSystemException('No room');
    }

    return super.save(
      part,
      name: name,
      mime: mime,
      folder: folder,
      modified: modified,
    );
  }
}
