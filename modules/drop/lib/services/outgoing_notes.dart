import 'package:drop/services/incoming_notes.dart';
import 'package:drop/services/outgoing_file.dart';

/// What the sender notes about a transfer to go on after a restart, and how
/// it reads that back.
class OutgoingNotes {
  OutgoingNotes._(
    this.deviceId,
    this.files,
    this.startedAt, {
    required this.isTemporary,
    required this.skipped,
  });

  /// Reads [lines], or returns null when they make no sense.
  static OutgoingNotes? read(List<Map<String, Object?>> lines) {
    if (lines.first case {
      'device': final String deviceId,
      'files': final List<Object?> files,
      'started': final int started,
      'temporary': final bool isTemporary,
      'skipped': final int skipped,
    }) {
      final notes = OutgoingNotes._(
        deviceId,
        _decode(files),
        DateTime.fromMillisecondsSinceEpoch(started),
        isTemporary: isTemporary,
        skipped: skipped,
      );
      lines.skip(1).forEach(notes._add);
      return notes;
    }

    return null;
  }

  static Map<String, Object?> first({
    required String deviceId,
    required List<OutgoingFile> files,
    required DateTime startedAt,
    required bool isTemporary,
    required int skipped,
  }) => {
    'device': deviceId,
    'files': _encode(files),
    'started': startedAt.millisecondsSinceEpoch,
    'temporary': isTemporary,
    'skipped': skipped,
  };

  /// Some of the files changed before it went on.
  static Map<String, Object?> changed(List<OutgoingFile> files) => {
    'files': _encode(files),
  };

  /// How far it got, to show. The receiver knows where it really goes on.
  static Map<String, Object?> progress({
    required int bytes,
    required int files,
  }) => {'sent': bytes, 'arrived': files};

  final String deviceId;
  List<OutgoingFile> files;
  final DateTime startedAt;
  final bool isTemporary;
  final int skipped;
  int sentBytes = 0;
  int arrivedFiles = 0;
  final TransferEnding ending = TransferEnding();

  void _add(Map<String, Object?> line) {
    switch (line) {
      case {'files': final List<Object?> changed}:
        files = _decode(changed);
      case {'sent': final int bytes, 'arrived': final int count}:
        sentBytes = bytes;
        arrivedFiles = count;
      default:
        ending.add(line);
    }
  }

  static List<Object?> _encode(List<OutgoingFile> files) => [
    for (final file in files)
      {
        'path': file.path,
        'name': file.name,
        'size': file.size,
        'mime': file.mime,
        'folder': ?file.folder,
        'modified': ?file.modified?.millisecondsSinceEpoch,
      },
  ];

  static List<OutgoingFile> _decode(List<Object?> files) => [
    for (final file in files.cast<Map<String, Object?>>())
      OutgoingFile(
        path: file['path'] as String,
        name: file['name'] as String,
        size: file['size'] as int,
        mime: file['mime'] as String,
        folder: file['folder'] as String?,
        modified: switch (file['modified']) {
          final int millis => DateTime.fromMillisecondsSinceEpoch(millis),
          _ => null,
        },
      ),
  ];
}
