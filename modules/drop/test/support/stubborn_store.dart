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

/// Saves into a plain folder whose disk has no room left for file
/// [fullAt] while it arrives.
class FullDiskStore extends FolderReceiveStore {
  FullDiskStore(super.folder, {required this.fullAt});

  final int fullAt;

  @override
  Future<List<ReceivePart>> partsFor(
    String id,
    List<PartTarget> files, {
    Map<int, String> places = const {},
  }) async {
    final parts = await super.partsFor(id, files, places: places);
    return [
      for (final (index, part) in parts.indexed)
        switch (index == fullAt) {
          true => _FullPart(),
          false => part,
        },
    ];
  }
}

class _FullPart implements ReceivePart {
  @override
  String? get place => null;

  @override
  Future<int> length() async => 0;

  @override
  Future<PartWriter> open(int offset) =>
      throw const FileSystemException('No room');

  @override
  Future<List<int>> hash() => throw const FileSystemException('No room');

  @override
  Future<void> sync() => throw const FileSystemException('No room');

  @override
  Future<ReceivedFile> save({DateTime? modified}) =>
      throw const FileSystemException('No room');

  @override
  Future<void> delete() async {}
}
