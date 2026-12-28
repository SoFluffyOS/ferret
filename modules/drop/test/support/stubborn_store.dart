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

/// Saves into a plain folder, but takes until [mayDelete] to throw a
/// half-written file away.
class SlowDeleteStore extends FolderReceiveStore {
  SlowDeleteStore(super.folder, {required this.mayDelete});

  final Future<void> mayDelete;

  @override
  Future<List<ReceivePart>> partsFor(
    String id,
    List<PartTarget> files, {
    Map<int, String> places = const {},
  }) async => [
    for (final part in await super.partsFor(id, files, places: places))
      switch (part) {
        FilePart(:final file, :final onSave, :final prepare) => FilePart(
          file,
          onSave: onSave,
          prepare: prepare,
          onDelete: () => mayDelete,
        ),
        _ => part,
      },
  ];
}

/// Saves into a plain folder, and lets a test step in once a file is on
/// disk but not in place yet.
class PausingStore extends FolderReceiveStore {
  PausingStore(super.folder, {required this.pausesAt, required this.onSynced});

  final int pausesAt;
  final Future<void> Function() onSynced;

  @override
  Future<List<ReceivePart>> partsFor(
    String id,
    List<PartTarget> files, {
    Map<int, String> places = const {},
  }) async {
    final parts = await super.partsFor(id, files, places: places);
    if (parts[pausesAt] case final FilePart part) {
      parts[pausesAt] = _PausingPart(part, onSynced);
    }

    return parts;
  }
}

class _PausingPart extends FilePart {
  _PausingPart(FilePart part, this._onSynced)
    : super(
        part.file,
        onSave: part.onSave,
        prepare: part.prepare,
        onDelete: part.onDelete,
      );

  final Future<void> Function() _onSynced;

  @override
  Future<void> sync() async {
    await _onSynced();
    await super.sync();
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
  bool get isSavedInPlace => false;

  @override
  Future<void> sync() => throw const FileSystemException('No room');

  @override
  Future<ReceivedFile> save({DateTime? modified}) =>
      throw const FileSystemException('No room');

  @override
  Future<void> delete() async {}
}
