import 'dart:async';

import 'package:drop/models/models.dart';
import 'package:drop/services/outgoing_file.dart';
import 'package:drop/services/progress_throttle.dart';
import 'package:drop/services/speed_meter.dart';
import 'package:drop/services/transfer_journal.dart';

/// What the sender remembers about one outgoing transfer, so it can resume
/// it after a dropped session.
class OutgoingJob {
  OutgoingJob({
    required this.id,
    required this.deviceId,
    required List<OutgoingFile> files,
    this.text,
    this.temporary = false,
  }) : files = [...files];

  final String id;
  final String deviceId;
  final List<OutgoingFile> files;
  final String? text;

  /// The files are copies made for this transfer, such as shares from other
  /// apps, and are deleted once it finishes.
  final bool temporary;

  final SpeedMeter speed = SpeedMeter();

  /// Its notes for after a restart, once the receiver said yes; null when
  /// it can't go on then, such as with a guest.
  TransferRecord? record;

  /// How it was listed last, to list it again if it goes on after someone
  /// took it off the list.
  Transfer? listed;

  /// When something last happened to it, so one nobody goes on with is let
  /// go after [TransferJournal.keptFor].
  DateTime changedAt = DateTime.now();

  /// How often its progress is noted.
  final ProgressThrottle noteThrottle = ProgressThrottle(
    interval: const Duration(seconds: 2),
  );

  /// The files the receiver has checked and saved.
  final Set<int> arrived = {};

  /// Bytes sent so far, those from before a resume included.
  int sentBytes = 0;

  /// The file being sent, or the last one that was.
  int sendingIndex = 0;

  /// Set when a file changed or couldn't be read: it and those after it are
  /// described again before the next offer, as their sizes may be old.
  int? staleFrom;

  /// Set when someone cancels; the send loop stops at the next chunk.
  bool cancelled = false;

  Completer<void>? _run;

  bool get isRunning => _run != null;

  /// Completes when the current run, if any, has stopped.
  Future<void> get stopped => _run?.future ?? Future.value();

  void markRunning() => _run = Completer<void>();

  void markStopped() {
    final run = _run;
    _run = null;
    run?.complete();
  }

  bool get hasFolders => files.any((file) => file.folder != null);

  /// Bytes of every file before [fileIndex].
  int bytesBefore(int fileIndex) =>
      files.take(fileIndex).fold(0, (sum, file) => sum + file.size);
}
