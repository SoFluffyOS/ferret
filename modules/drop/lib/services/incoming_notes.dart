import 'dart:convert';

import 'package:drop/models/models.dart';
import 'package:protocol/drop.dart';

/// What the receiver notes about a transfer to go on after a restart, and
/// how it reads that back.
class IncomingNotes {
  IncomingNotes._(this.deviceId, this.offer, this.folders, this.startedAt);

  /// Reads [lines], or returns null when they make no sense.
  static IncomingNotes? read(List<Map<String, Object?>> lines) {
    if (lines.first case {
      'device': final String deviceId,
      'offer': final String offer,
      'folders': final List<Object?> folders,
      'started': final int started,
    }) {
      final notes = IncomingNotes._(
        deviceId,
        _decode(offer),
        [for (final folder in folders) folder as String?],
        DateTime.fromMillisecondsSinceEpoch(started),
      );
      if (notes.folders.length != notes.offer.files.length) {
        return null;
      }

      lines.skip(1).forEach(notes._add);
      return notes;
    }

    return null;
  }

  static Map<String, Object?> first({
    required String deviceId,
    required List<FileInfo> files,
    required List<String?> folders,
    required DateTime startedAt,
  }) => {
    'device': deviceId,
    'offer': _encode(files),
    'folders': folders,
    'started': startedAt.millisecondsSinceEpoch,
  };

  /// The sender changed some of the files before it went on.
  static Map<String, Object?> changed(List<FileInfo> files) => {
    'offer': _encode(files),
  };

  /// File [index] started to arrive, at [place] when that has to be known.
  static Map<String, Object?> opened(int index, String? place) => {
    'part': index,
    'at': ?place,
  };

  /// File [index] is about to be put in place where it arrived. From here
  /// on it may be the person's own file, so after a crash it is never
  /// written to or deleted again, even if it is sent once more.
  static Map<String, Object?> saving(int index) => {'saving': index};

  static Map<String, Object?> saved(int index, ReceivedFile file) => {
    'saved': index,
    'name': file.name,
    'location': file.location,
  };

  final String deviceId;
  TransferOffer offer;

  /// The folder of each file inside the receive folder.
  final List<String?> folders;
  final DateTime startedAt;

  /// The files that started to arrive.
  final Set<int> openedFiles = {};

  /// Where some of them are.
  final Map<int, String> places = {};
  final Map<int, ReceivedFile> savedFiles = {};
  final TransferEnding ending = TransferEnding();

  void _add(Map<String, Object?> line) {
    switch (line) {
      case {'offer': final String files}:
        offer = _decode(files);
      case {'saving': final int index}:
        openedFiles.remove(index);
        places.remove(index);
      case {'part': final int index}:
        openedFiles.add(index);
        if (line['at'] case final String place) {
          places[index] = place;
        }
      case {
        'saved': final int index,
        'name': final String name,
        'location': final String location,
      }:
        savedFiles[index] = ReceivedFile(location: location, name: name);
      default:
        ending.add(line);
    }
  }

  /// The offer as it came, which keeps every detail of its files.
  static String _encode(List<FileInfo> files) =>
      base64Encode(TransferOffer(files: files).writeToBuffer());

  static TransferOffer _decode(String offer) =>
      TransferOffer.fromBuffer(base64Decode(offer));
}

/// How a transfer stood when it stopped, noted the same way on both sides.
class TransferEnding {
  /// Why it stopped; null when Ferret quit while it was going.
  TransferFailure? failure;
  int? failedFile;

  /// Someone took it off the list. It can still go on.
  bool isHidden = false;

  static Map<String, Object?> stopped(Transfer transfer) => {
    'failure': transfer.failure?.name,
    'file': transfer.failedFile,
  };

  static Map<String, Object?> hidden({required bool isHidden}) => {
    'hidden': isHidden,
  };

  void add(Map<String, Object?> line) {
    if (line['hidden'] case final bool hidden) {
      isHidden = hidden;
    }

    if (line.containsKey('failure')) {
      // Something happened to it since, so it is worth showing again.
      isHidden = false;
      failure = TransferFailure.values.asNameMap()[line['failure']];
      failedFile = switch (line['file']) {
        final int index => index,
        _ => null,
      };
    }
  }
}
