import 'dart:convert';
import 'dart:io';

import 'package:core/core.dart';
import 'package:path/path.dart' as p;

/// Notes on transfers that aren't over yet, so they go on after Ferret
/// restarts. Each one is a file of JSON lines: the first says what is sent
/// and to whom, each later one what happened since. A line cut off by a
/// crash is ignored. Nothing is written before the first transfer starts,
/// and a transfer's file goes away with it.
class TransferJournal {
  TransferJournal(this._folder, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  /// How long an unfinished transfer can still go on. Android deletes the
  /// half-written files it keeps for apps after a week as well.
  static const keptFor = Duration(days: 7);

  static const _extension = '.jsonl';

  final Future<Directory> Function() _folder;
  final DateTime Function() _now;

  /// Starts the notes on transfer [name], in place of any there.
  TransferRecord start(String name, Map<String, Object?> first) =>
      TransferRecord._(_file(name), replaces: true)..add(first);

  /// Every transfer noted whose name starts with [prefix]. One that is
  /// older than [keptFor] is marked expired, for whoever wrote it to clean
  /// up after.
  Future<List<SavedRecord>> load(String prefix) async {
    final folder = await _folder();
    if (!await folder.exists()) {
      return const [];
    }

    final oldest = _now().subtract(keptFor);
    final records = <SavedRecord>[];
    await for (final entry in folder.list(followLinks: false)) {
      final name = p.basename(entry.path);
      if (entry is! File ||
          !name.startsWith(prefix) ||
          !name.endsWith(_extension)) {
        continue;
      }

      final record = TransferRecord._(Future.value(entry), replaces: false);
      try {
        final changed = (await entry.stat()).modified;
        final lines = _parse(await entry.readAsString());
        if (lines.isEmpty) {
          await record.delete();
          continue;
        }

        records.add((
          id: name.substring(prefix.length, name.length - _extension.length),
          record: record,
          lines: lines,
          changedAt: changed,
          isExpired: changed.isBefore(oldest),
        ));
      } on Object catch (error) {
        printWarning('Drop could not read its notes: ${error.runtimeType}');
      }
    }

    return records;
  }

  Future<File> _file(String name) async =>
      File(p.join((await _folder()).path, '$name$_extension'));

  static List<Map<String, Object?>> _parse(String text) {
    final lines = <Map<String, Object?>>[];
    for (final line in const LineSplitter().convert(text)) {
      try {
        if (jsonDecode(line) case final Map<String, Object?> values) {
          lines.add(values);
        }
      } on FormatException {
        // Cut off by a crash or a full disk; the other lines still count.
        continue;
      }
    }

    return lines;
  }
}

/// One transfer's notes, as [TransferJournal.load] found them.
typedef SavedRecord = ({
  String id,
  TransferRecord record,
  List<Map<String, Object?>> lines,
  DateTime changedAt,
  bool isExpired,
});

/// Adds to one transfer's notes. Lines are written in order, the ones that
/// come while another is written together. Trouble writing never stops the
/// transfer: it only can't go on after a restart then.
class TransferRecord {
  TransferRecord._(this._file, {required bool replaces})
    : _replaces = replaces,
      _mayBeCutOff = !replaces;

  final Future<File> _file;
  bool _replaces;
  StringBuffer _waiting = StringBuffer();
  Future<void>? _writing;
  bool _isDeleted = false;

  /// Whether the last line there may lack its end, so the next one has to
  /// start on its own.
  bool _mayBeCutOff;

  /// Whether a line that waits has to be on disk for sure.
  bool _isVital = false;

  /// Adds [line]. A [vital] one is on disk for sure once [flushed] is done,
  /// even if the power goes; when it can't be written, the notes go away,
  /// as going by them would be wrong.
  void add(Map<String, Object?> line, {bool vital = false}) {
    if (_isDeleted) {
      return;
    }

    _isVital = _isVital || vital;
    _waiting.writeln(jsonEncode(line));
    _writing ??= _write().whenComplete(() => _writing = null);
  }

  /// Waits until everything added is on disk.
  Future<void> get flushed => _writing ?? Future.value();

  /// Forgets the transfer.
  Future<void> delete() async {
    _isDeleted = true;
    _waiting.clear();
    await flushed;
    try {
      await (await _file).delete();
    } on Object {
      return;
    }
  }

  Future<void> _write() async {
    while (_waiting.isNotEmpty) {
      final lines = _waiting.toString();
      final isVital = _isVital;
      _waiting = StringBuffer();
      _isVital = false;
      try {
        await _append(lines, isVital: isVital);
      } on Object catch (error) {
        printWarning('Drop could not note a transfer: ${error.runtimeType}');
        _mayBeCutOff = true;
        if (isVital) {
          await _abandon();
        }
      }
    }
  }

  Future<void> _append(String lines, {required bool isVital}) async {
    final file = await _file;
    if (_replaces) {
      await file.parent.create(recursive: true);
      await file.writeAsString(lines, flush: isVital);
      _replaces = false;
      return;
    }

    final start = switch (_mayBeCutOff) {
      true => '\n',
      false => '',
    };
    await file.writeAsString(
      '$start$lines',
      mode: FileMode.append,
      flush: isVital,
    );
    _mayBeCutOff = false;
  }

  Future<void> _abandon() async {
    _isDeleted = true;
    _waiting.clear();
    try {
      await (await _file).delete();
    } on Object {
      return;
    }
  }
}
