import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:core/core.dart';
import 'package:drop/models/models.dart';
import 'package:drop/services/failure_codes.dart';
import 'package:drop/services/file_hasher.dart';
import 'package:drop/services/file_names.dart';
import 'package:drop/services/folder_plan.dart';
import 'package:drop/services/incoming_job.dart';
import 'package:drop/services/incoming_notes.dart';
import 'package:drop/services/progress_throttle.dart';
import 'package:drop/services/receive_part.dart';
import 'package:drop/services/receive_store.dart';
import 'package:drop/services/transfer_journal.dart';
import 'package:drop/services/transfer_registry.dart';
import 'package:engine/engine.dart';
import 'package:fixnum/fixnum.dart';
import 'package:protocol/drop.dart';

/// Receives files and text over Ferret sessions: answers offers, writes
/// chunks in order to part files, verifies each file's SHA-256 before
/// saving it, and asks to resume after a dropped session.
class DropReceiver {
  DropReceiver({
    required this.featureId,
    required this.registry,
    required this.store,
    required this.sessionFor,
    required this.deviceName,
    required this.autoAccept,
    this.journal,
    this.answerTimeout = const Duration(seconds: 100),
  });

  final String featureId;
  final TransferRegistry registry;
  final ReceiveStore store;
  final Session? Function(String deviceId) sessionFor;
  final String Function(String deviceId) deviceName;

  /// Whether paired devices may send without asking.
  final bool Function() autoAccept;

  /// Where transfers are noted to go on after a restart; without it they
  /// end with this run.
  final TransferJournal? journal;

  /// How long an offer waits for someone here to accept it. Shorter than the
  /// sender's offer timeout so it hears the answer.
  final Duration answerTimeout;

  /// Room left free on top of what an offer needs, so a transfer never
  /// fills the disk to the last byte.
  static const spaceMargin = 64 * 1024 * 1024;

  /// Verified files saved at the same time while later ones arrive.
  static const savesAtOnce = 4;

  static final _validId = RegExp(r'^[A-Za-z0-9_-]{1,64}$');
  static const _maxFiles = 10000;
  static const _noted = 'in-';

  /// How long quitting waits for files being put in place.
  static const _quitGrace = Duration(seconds: 2);

  final Map<String, IncomingJob> _jobs = {};
  final Map<String, Completer<bool>> _answers = {};
  final Map<String, ProgressThrottle> _throttles = {};

  /// Transfers over on this side that the sender may not have heard of yet,
  /// so it isn't offered a second copy when it asks again.
  final Map<String, _Over> _over = {};
  Future<void> _ending = Future.value();

  /// Notes that couldn't be taken up because the receive folder couldn't be
  /// reached, such as on a drive that isn't there. Tried again when the
  /// sender asks.
  final Map<String, SavedRecord> _waitingForFolder = {};

  /// Offers whose place to go to is being made ready, by id, with the
  /// device each came from.
  final Map<String, String> _preparing = {};

  /// Transfers being let go of. The same one offered again waits, so its
  /// new notes and file aren't taken for the old ones.
  final Map<String, Future<void>> _dropping = {};

  /// Transfers let go of while a file was still being put in place, which
  /// quitting waits for too, so no empty part stays behind.
  final Set<IncomingJob> _leaving = {};
  DateTime? _partsSweptAt;

  /// Takes up what was arriving before Ferret restarted. Each one waits
  /// for its device, or for a retry when something had gone wrong.
  Future<void> restore() async {
    final restored = <Transfer>[];
    for (final saved in await journal?.load(_noted) ?? const <SavedRecord>[]) {
      try {
        if (await _restore(saved) case final transfer?) {
          restored.add(transfer);
        }
      } on FileSystemException catch (error) {
        printWarning(
          'Drop could not reach a folder: ${error.osError?.message}',
        );
        await _keepForLater(saved);
      } on Object catch (error) {
        printWarning('Drop could not take up a transfer: ${error.runtimeType}');
        await saved.record.delete();
      }
    }

    registry.restore(restored);
  }

  /// An expired one isn't waited for: its half-written file goes as one
  /// nobody knows of.
  Future<void> _keepForLater(SavedRecord saved) async {
    if (saved.isExpired) {
      await saved.record.delete();
      return;
    }

    _waitingForFolder[saved.id] = saved;
  }

  /// Takes up transfer [id] if it waits for the receive folder. Returns
  /// false when that still can't be reached.
  Future<bool> _restoreLate(String id) async {
    final saved = _waitingForFolder[id];
    if (saved == null) {
      return true;
    }

    try {
      final transfer = await _restore(saved);
      if (_waitingForFolder.remove(id) == null) {
        // Forgotten meanwhile, such as by unpairing.
        if (_jobs[id] case final job?) {
          await _drop(job);
        }

        return true;
      }

      registry.restore([?transfer]);
      return true;
    } on FileSystemException {
      return false;
    }
  }

  Future<Transfer?> _restore(SavedRecord saved) async {
    final id = saved.id;
    if (_Over.read(saved) case final over?) {
      if (saved.isExpired) {
        await saved.record.delete();
        return null;
      }

      _over[id] = over;
      return null;
    }

    final notes = IncomingNotes.read(saved.lines);
    if (notes == null) {
      await saved.record.delete();
      return null;
    }

    final files = notes.offer.files;
    final names = [for (final file in files) FileNames.safe(file.name)];
    final parts = await store.partsFor(id, [
      for (final (index, file) in files.indexed)
        (name: names[index], mime: file.mime, folder: notes.folders[index]),
    ], places: notes.places);
    if (saved.isExpired) {
      for (final index in notes.openedFiles) {
        if (!notes.savedFiles.containsKey(index)) {
          await parts[index].delete();
        }
      }

      await saved.record.delete();
      return null;
    }

    final job = IncomingJob(
      id: id,
      deviceId: notes.deviceId,
      files: files,
      names: names,
      folders: notes.folders,
      parts: parts,
    )..record = saved.record;
    await job.restore(saved: notes.savedFiles, opened: notes.openedFiles);

    final ending = notes.ending;
    final transfer = Transfer(
      id: id,
      direction: .incoming,
      deviceId: notes.deviceId,
      deviceName: deviceName(notes.deviceId),
      files: [
        for (final (index, file) in files.indexed)
          TransferFile(
            name: job.saved[index]?.name ?? names[index],
            size: file.size.toInt(),
            mime: file.mime,
            folder: notes.folders[index],
            location: job.saved[index]?.location,
            modified: _modifiedOf(file),
          ),
      ],
      status: .failed,
      failure: ending.failure ?? .disconnected,
      failedFile: ending.failedFile,
      savedFiles: job.savedCount,
      bytesDone: job.receivedBytes,
      startedAt: notes.startedAt,
    );
    _jobs[id] = job
      ..listed = transfer
      ..changedAt = saved.changedAt;
    return switch (ending.isHidden) {
      true => null,
      false => transfer,
    };
  }

  /// Lets go of what stopped longer than [TransferJournal.keptFor] ago,
  /// with its half-written file and its line in the list. What was saved
  /// stays.
  Future<void> sweep({DateTime? now}) async {
    final oldest = (now ?? DateTime.now()).subtract(TransferJournal.keptFor);
    for (final job in [..._jobs.values]) {
      final isGoing = registry[job.id]?.status.isActive ?? false;
      if (isGoing || job.changedAt.isAfter(oldest)) {
        continue;
      }

      await _drop(job);
      registry.remove(job.id);
    }

    for (final saved in [..._waitingForFolder.values]) {
      if (saved.changedAt.isBefore(oldest)) {
        await _forgetWaiting(saved);
      }
    }

    for (final MapEntry(key: id, value: over) in [..._over.entries]) {
      if (over.since.isBefore(oldest)) {
        await _forgetOver(id);
      }
    }
  }

  /// Its half-written file can't be reached, and goes as one nobody knows
  /// of.
  Future<void> _forgetWaiting(SavedRecord saved) async {
    _waitingForFolder.remove(saved.id);
    await saved.record.delete();
  }

  static String? _senderOf(SavedRecord saved) =>
      IncomingNotes.read(saved.lines)?.deviceId;

  /// Parts nobody knows of any more are looked for when files arrive, at
  /// most once a day: at start it could make macOS ask for the Downloads
  /// folder out of the blue.
  Future<void> _deleteStaleParts() async {
    final now = DateTime.now();
    if (_partsSweptAt case final last?
        when now.difference(last) < const Duration(days: 1)) {
      return;
    }

    _partsSweptAt = now;
    try {
      await store.deleteStaleParts(
        now.subtract(TransferJournal.keptFor),
        keep: {..._jobs.keys, ..._waitingForFolder.keys},
      );
    } on Object catch (error) {
      printWarning('Drop could not clean up parts: ${error.runtimeType}');
    }
  }

  /// Someone took [id] off the list, or brought it back. Hidden, it can
  /// still go on until its notes expire, and is listed again when it does.
  void setHidden(String id, {required bool isHidden}) =>
      _jobs[id]?.record?.add(TransferEnding.hidden(isHidden: isHidden));

  /// Lets go of every transfer that [matches], with what arrived of its
  /// unfinished file. One under way is cancelled, but for a guest's, which
  /// was never noted and ends by itself.
  Future<void> forgetWhere(bool Function(String deviceId) matches) async {
    _preparing.removeWhere((_, deviceId) => matches(deviceId));
    for (final job in [..._jobs.values]) {
      final isGoing = registry[job.id]?.status.isActive ?? false;
      final isGuest = job.listed?.isGuest ?? false;
      if (!matches(job.deviceId) || (isGoing && isGuest)) {
        continue;
      }

      await _drop(job);
      if (isGoing) {
        _set(
          job.id,
          (transfer) =>
              transfer.copyWith(status: .cancelled, bytesPerSecond: 0),
        );
      }
    }

    for (final saved in [..._waitingForFolder.values]) {
      if (matches(_senderOf(saved) ?? '')) {
        await _forgetWaiting(saved);
      }
    }

    for (final MapEntry(key: id, value: over) in [..._over.entries]) {
      if (matches(over.deviceId)) {
        await _forgetOver(id);
      }
    }
  }

  /// Whether a job for [id] is kept, so Retry can resume it.
  bool ownsJob(String id) => _jobs.containsKey(id);

  Future<TransferAnswer> onOffer(Session session, TransferOffer offer) async {
    final id = offer.transferId;
    final deviceId = session.remoteDeviceId;
    final plan = FolderPlan.parse([
      for (final file in offer.files) file.folder,
    ]);
    if (!_isValidOffer(offer) || plan == null) {
      return _decline(id, .DECLINE_REASON_INVALID);
    }

    await _dropping[id];
    if (!await _restoreLate(id)) {
      return _decline(id, .DECLINE_REASON_STORAGE);
    }

    if (_jobs[id] case final existing?) {
      if (existing.deviceId != deviceId) {
        return _decline(id, .DECLINE_REASON_INVALID);
      }

      await existing.settled;
      await existing.syncWithDisk();
      if (existing.cancelled) {
        return _decline(id, .DECLINE_REASON_DECLINED);
      }

      if (!await existing.adopt(offer.files)) {
        return _decline(id, .DECLINE_REASON_INVALID);
      }

      // Finished meanwhile, it is answered as such below.
      if (_jobs[id] == existing) {
        return _resumeAnswer(existing);
      }
    }

    if (registry[id] case final known?) {
      if (known.deviceId != deviceId || known.isOutgoing) {
        return _decline(id, .DECLINE_REASON_INVALID);
      }

      // Only a finished transfer is answered as complete. One that was
      // cancelled stays so; one that never got an answer, such as an offer
      // cut off by a dropped link, is asked again.
      switch (known.status) {
        case .done:
          return TransferAnswer(
            transferId: id,
            accepted: true,
            fileIndex: known.files.length,
          );
        case .cancelled:
          return _decline(id, .DECLINE_REASON_DECLINED);
        default:
          break;
      }
    }

    if (_over[id] case final over?) {
      if (over.deviceId != deviceId) {
        return _decline(id, .DECLINE_REASON_INVALID);
      }

      if (over.wasCancelled) {
        return _decline(id, .DECLINE_REASON_DECLINED);
      }

      return TransferAnswer(
        transferId: id,
        accepted: true,
        fileIndex: offer.files.length,
      );
    }

    final transfer = Transfer(
      id: id,
      direction: .incoming,
      deviceId: deviceId,
      deviceName: deviceName(deviceId),
      files: [
        for (final (index, file) in offer.files.indexed)
          TransferFile(
            name: FileNames.safe(file.name),
            size: file.size.toInt(),
            mime: file.mime,
            folder: plan.remote[index],
            modified: _modifiedOf(file),
          ),
      ],
      text: switch (offer.text.isEmpty) {
        true => null,
        false => offer.text,
      },
      status: .waiting,
      startedAt: DateTime.now(),
      guestCode: session.guestCode,
    );

    if (await _shortOfSpace(transfer) case final free?) {
      registry.put(
        transfer.copyWith(
          status: .failed,
          failure: .outOfSpace,
          freeBytes: free,
          needsAnswer: false,
        ),
      );
      // The free bytes ride along so the sender can say how short it is;
      // at least 1, as 0 reads as "not told" there.
      return TransferAnswer(
        transferId: id,
        reason: .DECLINE_REASON_STORAGE,
        offset: Int64(max(free, 1)),
      );
    }

    // Auto accept is for the person's own devices; a guest always asks.
    if (session.isGuest || !autoAccept()) {
      final accepted = await _ask(transfer);
      if (!accepted.accepted) {
        return accepted;
      }
    }

    if (offer.files.isEmpty) {
      registry.put(transfer.copyWith(status: .done, needsAnswer: false));
      return TransferAnswer(transferId: id, accepted: true);
    }

    final List<ReceivePart> parts;
    final List<String?> folders;
    _preparing[id] = deviceId;
    try {
      folders = await plan.place(store);
      parts = await store.partsFor(id, [
        for (final (index, file) in transfer.files.indexed)
          (name: file.name, mime: file.mime, folder: folders[index]),
      ]);
    } on Object catch (error) {
      _preparing.remove(id);
      printWarning(
        'Drop could not prepare the receive folder: ${error.runtimeType}',
      );
      registry.put(
        transfer.copyWith(
          status: .failed,
          failure: .storage,
          needsAnswer: false,
        ),
      );
      return _decline(id, .DECLINE_REASON_STORAGE);
    }

    final job = IncomingJob(
      id: id,
      deviceId: deviceId,
      files: offer.files,
      names: [for (final file in transfer.files) file.name],
      folders: folders,
      parts: parts,
    );
    await job.discard();
    if (_preparing.remove(id) == null) {
      // Its device was unpaired meanwhile.
      registry.remove(id);
      return _decline(id, .DECLINE_REASON_DECLINED);
    }

    if (!session.isGuest) {
      job.record = journal?.start(
        '$_noted$id',
        IncomingNotes.first(
          deviceId: deviceId,
          files: job.files,
          folders: folders,
          startedAt: transfer.startedAt,
        ),
      );
    }

    _jobs[id] = job;
    registry.put(
      transfer.copyWith(
        status: .transferring,
        needsAnswer: false,
        savedFiles: 0,
        files: [
          for (final (index, file) in transfer.files.indexed)
            file.copyWith(folder: folders[index]),
        ],
      ),
    );
    job.listed = registry[id];
    unawaited(_deleteStaleParts());
    return TransferAnswer(transferId: id, accepted: true);
  }

  /// Writes [chunk] in order. Returns the acknowledgement for chunks sent
  /// as requests, or null when the transfer isn't accepting chunks.
  Future<ChunkReceived?> onChunk(Session session, Chunk chunk) {
    final job = _activeJob(session, chunk.transferId);
    if (job == null) {
      return Future.value();
    }

    return job.enqueue(() => _write(session, job, chunk));
  }

  Future<FileVerified> onFileComplete(
    Session session,
    FileComplete complete,
  ) async {
    final job = _activeJob(session, complete.transferId);
    if (job == null) {
      return FileVerified(
        transferId: complete.transferId,
        fileIndex: complete.fileIndex,
        reason: .FAILURE_REASON_UNKNOWN_TRANSFER,
      );
    }

    final check = await job.enqueue(() => _verify(job, complete));
    return check.answer;
  }

  Future<void> onTransferComplete(
    Session session,
    TransferComplete complete,
  ) async {
    final id = complete.transferId;
    if (_activeJob(session, id) case final job?) {
      await job.settled;
      if (job.isComplete) {
        _finish(job);
      }
    }

    // The sender knows now, so it won't ask about it again.
    if (_over[id]?.deviceId == session.remoteDeviceId) {
      await _forgetOver(id);
    }
  }

  /// The sender stopped the transfer.
  Future<void> onCancel(Session session, Cancel cancel) async {
    final id = cancel.transferId;
    if (_waitingForFolder[id] case final waiting?
        when _senderOf(waiting) == session.remoteDeviceId) {
      if (!await _restoreLate(id)) {
        await _forgetWaiting(waiting);
        return;
      }
    }

    // One taken off the list is still its sender's to cancel.
    final deviceId = _jobs[id]?.deviceId ?? registry[id]?.deviceId;
    final fromSender = deviceId == session.remoteDeviceId;
    if (!fromSender) {
      return;
    }

    if (_answers.remove(id) case final pending?) {
      pending.complete(false);
      registry.update(
        id,
        (transfer) => transfer.copyWith(
          status: .cancelled,
          failure: .cancelledByPeer,
          needsAnswer: false,
        ),
      );
      return;
    }

    final job = _jobs[id];
    if (job == null || job.deviceId != session.remoteDeviceId) {
      return;
    }

    // A guest's session ends with its transfer, so nothing resumes it.
    final failure = FailureCodes.fromWire(cancel.reason);
    final keepParts = switch (failure) {
      TransferFailure.storage ||
      TransferFailure.checksum ||
      TransferFailure.sourceChanged ||
      TransferFailure.protocol => !(registry[id]?.isGuest ?? false),
      _ => false,
    };
    if (keepParts) {
      unawaited(job.enqueue(job.closePart));
      if (failure == .sourceChanged) {
        unawaited(job.enqueue(job.resetUndated));
      }

      _set(
        job.id,
        (transfer) => transfer.copyWith(
          status: .failed,
          failure: failure,
          failedFile: switch (cancel.hasFileIndex()) {
            true => cancel.fileIndex,
            false => null,
          },
          bytesDone: job.receivedBytes,
          bytesPerSecond: 0,
        ),
      );
      return;
    }

    await _drop(job);
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: switch (failure) {
          TransferFailure.cancelledByPeer => TransferStatus.cancelled,
          _ => TransferStatus.failed,
        },
        failure: failure,
        bytesPerSecond: 0,
      ),
    );
  }

  /// Answers an offer that waits for someone on this device.
  void answer(String id, {required bool accept}) =>
      _answers.remove(id)?.complete(accept);

  /// Cancels from this side and tells the sender.
  Future<void> cancel(String id) async {
    if (_answers.containsKey(id)) {
      answer(id, accept: false);
      return;
    }

    final job = _jobs[id];
    if (job == null) {
      if (registry[id]?.status == .done) {
        return;
      }

      _set(
        id,
        (transfer) => transfer.copyWith(status: .cancelled, bytesPerSecond: 0),
      );
      return;
    }

    await _drop(job);
    _set(
      id,
      (transfer) => transfer.copyWith(status: .cancelled, bytesPerSecond: 0),
    );
    // Nothing answers a Cancel, so it is kept in case it never arrives.
    _noteOver(job, wasCancelled: true);
    if (sessionFor(job.deviceId) case final session?) {
      await _sendQuietly(
        session,
        Cancel(transferId: id, reason: .FAILURE_REASON_CANCELLED),
      );
    }
  }

  /// Asks the sender to continue where this side stopped.
  Future<void> retry(String id) async {
    final job = _jobs[id];
    if (job == null || job.cancelled) {
      return;
    }

    _relist(job);
    final session = sessionFor(job.deviceId);
    if (session == null) {
      _set(
        id,
        (transfer) =>
            transfer.copyWith(status: .failed, failure: .notConnected),
      );
      return;
    }

    await job.settled;
    await job.syncWithDisk();
    // Meanwhile it may have been cancelled, or the sender offered it again
    // and it goes on, or is finished already.
    final isGoing = registry[id]?.status.isActive ?? false;
    if (isGoing || _jobs[id] != job) {
      return;
    }

    job
      ..halted = false
      ..speed.reset();
    final resume = job.resumeFromHere();
    _set(
      id,
      (transfer) => transfer.copyWith(
        status: .transferring,
        clearFailure: true,
        bytesDone: job.receivedBytes,
        bytesPerSecond: 0,
      ),
    );

    try {
      await session.send(
        featureId,
        ResumeRequest(
          transferId: id,
          fileIndex: resume.fileIndex,
          offset: Int64(resume.offset),
          saved: job.savedAfter(resume.fileIndex),
        ),
      );
    } on Object {
      _interrupt(job);
    }
  }

  void onSessionOpened(Session session) {
    for (final job in [..._jobs.values]) {
      final transfer = registry[job.id] ?? job.listed;
      if (job.deviceId != session.remoteDeviceId || transfer == null) {
        continue;
      }

      final resumable = switch (transfer.failure) {
        TransferFailure.disconnected || TransferFailure.notConnected => true,
        _ => false,
      };
      if (transfer.status == .failed && resumable) {
        unawaited(retry(job.id));
      }
    }
  }

  void onSessionClosed(Session session) {
    for (final entry in [..._answers.entries]) {
      if (registry[entry.key]?.deviceId != session.remoteDeviceId) {
        continue;
      }

      _answers.remove(entry.key);
      registry.update(
        entry.key,
        (transfer) => transfer.copyWith(
          status: .failed,
          failure: .disconnected,
          needsAnswer: false,
        ),
      );
      entry.value.complete(false);
    }

    for (final job in [..._jobs.values]) {
      if (job.deviceId != session.remoteDeviceId) {
        continue;
      }

      if (registry[job.id]?.status.isActive ?? false) {
        _interrupt(job);
      }
    }
  }

  /// Ferret quits: what arrived is put away and noted first.
  Future<void> dispose() async {
    for (final job in [..._jobs.values]) {
      await job.settled.timeout(_quitGrace, onTimeout: () {});
      await job.close();
      await job.record?.flushed;
    }

    for (final job in [..._leaving]) {
      await job.settled.timeout(_quitGrace, onTimeout: () {});
    }

    await _ending;
    for (final over in [..._over.values]) {
      await over.record?.flushed;
    }
  }

  Future<ChunkReceived?> _write(
    Session session,
    IncomingJob job,
    Chunk chunk,
  ) async {
    if (job.cancelled) {
      return null;
    }

    if (job.halted) {
      // A file before this one didn't check out or couldn't be saved; the
      // sender hears so from its answer. Until then its next file's chunks
      // are let through unwritten, so it isn't left waiting on them.
      return ChunkReceived(
        transferId: job.id,
        fileIndex: chunk.fileIndex,
        offset: Int64(chunk.offset.toInt() + chunk.data.length),
      );
    }

    final index = chunk.fileIndex;
    final offset = chunk.offset.toInt();
    if (index < job.files.length && job.saved[index] != null) {
      // Saves finish out of order, so a resume can start before a file
      // that is already here. Its bytes are let through unwritten.
      return ChunkReceived(
        transferId: job.id,
        fileIndex: index,
        offset: Int64(offset + chunk.data.length),
      );
    }

    final valid =
        index < job.files.length &&
        job.saved[index] == null &&
        offset == job.written[index] &&
        offset + chunk.data.length <= job.sizeOf(index);
    if (!valid) {
      await _stop(session, job, .protocol);
      return null;
    }

    try {
      final part = await job.openPart(index);
      await part.write(chunk.data);
      await job.hasher.add(index, offset, chunk.data);
    } on FileSystemException catch (error) {
      printWarning('Drop could not write a received file', error.osError);
      await _stop(session, job, .storage, fileIndex: index);
      return null;
    }

    job.written[index] += chunk.data.length;
    job.speed.add(job.receivedBytes);
    final throttle = _throttles.putIfAbsent(job.id, ProgressThrottle.new);
    if (throttle.shouldEmit) {
      _set(
        job.id,
        (transfer) => transfer.copyWith(
          bytesDone: job.receivedBytes,
          bytesPerSecond: job.speed.bytesPerSecond,
        ),
      );
    }

    return ChunkReceived(
      transferId: job.id,
      fileIndex: index,
      offset: Int64(job.written[index]),
    );
  }

  /// Checks file [FileComplete.fileIndex] in the job's queue, then saves it
  /// outside the queue, so the next file's chunks are written while this
  /// one is put in place. The answer comes once it is saved.
  Future<({Future<FileVerified> answer})> _verify(
    IncomingJob job,
    FileComplete complete,
  ) async {
    final index = complete.fileIndex;
    ({Future<FileVerified> answer}) answer({FailureReason? reason}) => (
      answer: Future.value(_verified(job, index, reason: reason)),
    );

    if (job.cancelled || index >= job.files.length) {
      return answer(reason: .FAILURE_REASON_PROTOCOL);
    }

    if (job.saved[index] != null) {
      return answer();
    }

    if (job.halted) {
      // A file before this one failed and the sender stops at its answer;
      // this one's bytes were let through unwritten.
      return answer(reason: .FAILURE_REASON_CANCELLED);
    }

    if (job.savingOf(index) case final saving?) {
      return (answer: saving);
    }

    if (job.written[index] != job.sizeOf(index)) {
      return answer(reason: .FAILURE_REASON_PROTOCOL);
    }

    await job.closePart();
    final total = job.files.fold(0, (sum, file) => sum + file.size.toInt());
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: switch (job.receivedBytes >= total) {
          true => .verifying,
          false => null,
        },
        bytesDone: job.receivedBytes,
      ),
    );

    try {
      final hash =
          await job.hasher.digest(index, job.written[index]) ??
          await job.parts[index].hash();
      final promised = job.files[index].sha256;
      final matches =
          FileHasher.same(hash, complete.sha256) &&
          (promised.isEmpty || FileHasher.same(hash, promised));
      if (!matches) {
        job.halted = true;
        await job.resetPart(index);
        _set(
          job.id,
          (transfer) => transfer.copyWith(
            status: .failed,
            failure: .checksum,
            failedFile: index,
            bytesDone: job.receivedBytes,
            bytesPerSecond: 0,
          ),
        );
        return answer(reason: .FAILURE_REASON_CHECKSUM);
      }
    } on Object catch (error) {
      return answer(reason: _failStorage(job, index, error));
    }

    return (answer: job.track(index, _save(job, index)));
  }

  Future<FileVerified> _save(IncomingJob job, int index) =>
      job.withSaveSlot(savesAtOnce, () async {
        if (job.cancelled) {
          return _verified(job, index, reason: .FAILURE_REASON_CANCELLED);
        }

        final ReceivedFile saved;
        try {
          if (job.record case final record?) {
            await _secure(job, index, record);
          }

          if (job.cancelled) {
            await job.parts[index].delete();
            return _verified(job, index, reason: .FAILURE_REASON_CANCELLED);
          }

          saved = await job.parts[index].save(
            modified: _modifiedOf(job.files[index]),
          );
        } on Object catch (error) {
          if (job.cancelled) {
            await job.parts[index].delete();
            return _verified(job, index, reason: .FAILURE_REASON_CANCELLED);
          }

          return _verified(job, index, reason: _failStorage(job, index, error));
        }

        job.saved[index] = saved;
        job.record?.add(IncomingNotes.saved(index, saved));
        _set(
          job.id,
          (transfer) => transfer.copyWith(
            savedFiles: job.savedCount,
            files: [
              for (final (fileIndex, file) in transfer.files.indexed)
                switch (fileIndex == index) {
                  true => file.copyWith(
                    name: saved.name,
                    location: saved.location,
                  ),
                  false => file,
                },
            ],
          ),
        );
        if (job.isComplete && !job.cancelled) {
          _finish(job);
        }

        return _verified(job, index);
      });

  /// Makes sure file [index] is really on disk before the notes say it was
  /// saved: a power cut could leave it empty, and it is never sent again.
  Future<void> _secure(
    IncomingJob job,
    int index,
    TransferRecord record,
  ) async {
    final part = job.parts[index];
    await part.sync();
    // Taken away meanwhile, such as by a cancel, it may be there again but
    // empty.
    if (await part.length() != job.sizeOf(index)) {
      throw const FileSystemException('What arrived is no longer there');
    }

    // A part that becomes the saved file itself, with no move, has to be
    // let go of in the notes before it does.
    if (part.isSavedInPlace) {
      await record.require(IncomingNotes.saving(index));
    }
  }

  /// Stops [job] after file [index] couldn't be saved; chunks still in
  /// flight are refused until a retry. When several fail at once, the first
  /// of them is the one it stopped at.
  FailureReason _failStorage(IncomingJob job, int index, Object error) {
    printWarning('Drop could not save a received file: ${error.runtimeType}');
    job.halted = true;
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: .storage,
        failedFile: min(transfer.failedFile ?? index, index),
        bytesPerSecond: 0,
      ),
    );
    return .FAILURE_REASON_STORAGE;
  }

  FileVerified _verified(
    IncomingJob job,
    int index, {
    FailureReason? reason,
  }) => FileVerified(
    transferId: job.id,
    fileIndex: index,
    ok: reason == null,
    reason: reason,
  );

  /// The bytes free here when [transfer] doesn't fit, or null when it does
  /// or the free space can't be told. Files are written where they end up,
  /// so each needs its room once.
  Future<int?> _shortOfSpace(Transfer transfer) async {
    if (transfer.files.isEmpty) {
      return null;
    }

    final int? free;
    try {
      free = await store.freeBytes();
    } on Object catch (error) {
      printDebug('Drop could not read the free space: ${error.runtimeType}');
      return null;
    }

    if (free == null) {
      return null;
    }

    final needed = transfer.totalBytes + spaceMargin;
    return switch (free < needed) {
      true => free,
      false => null,
    };
  }

  Future<TransferAnswer> _ask(Transfer transfer) async {
    final pending = Completer<bool>();
    _answers[transfer.id] = pending;
    registry.put(transfer.copyWith(needsAnswer: true));

    final accepted = await pending.future.timeout(
      answerTimeout,
      onTimeout: () => false,
    );
    final timedOut = _answers.remove(transfer.id) != null;
    if (accepted) {
      return TransferAnswer(transferId: transfer.id, accepted: true);
    }

    if (timedOut) {
      registry.update(
        transfer.id,
        (current) => current.copyWith(
          status: .failed,
          failure: .timedOut,
          needsAnswer: false,
        ),
      );
      return _decline(transfer.id, .DECLINE_REASON_TIMEOUT);
    }

    registry.update(
      transfer.id,
      (current) => switch (current.status) {
        TransferStatus.waiting => current.copyWith(
          status: .cancelled,
          failure: .declined,
          needsAnswer: false,
        ),
        _ => current,
      },
    );
    return _decline(transfer.id, .DECLINE_REASON_DECLINED);
  }

  TransferAnswer _resumeAnswer(IncomingJob job) {
    _relist(job);
    job
      ..halted = false
      ..speed.reset();
    final resume = job.resumeFromHere();
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: .transferring,
        clearFailure: true,
        bytesDone: job.receivedBytes,
        bytesPerSecond: 0,
        files: [
          for (final (index, file) in transfer.files.indexed)
            file.copyWith(
              size: job.sizeOf(index),
              modified: _modifiedOf(job.files[index]),
            ),
        ],
      ),
    );
    return TransferAnswer(
      transferId: job.id,
      accepted: true,
      fileIndex: resume.fileIndex,
      offset: Int64(resume.offset),
      saved: job.savedAfter(resume.fileIndex),
    );
  }

  void _finish(IncomingJob job) {
    if (_jobs.remove(job.id) == null) {
      return;
    }

    job.hasher.dispose();
    _throttles.remove(job.id);
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: .done,
        bytesDone: transfer.totalBytes,
        bytesPerSecond: 0,
      ),
    );
    _noteOver(job, wasCancelled: false);
  }

  /// Notes that [job] is over in place of what was noted about its files,
  /// until the sender knows. A guest's session ends with it, so it never
  /// asks again.
  void _noteOver(IncomingJob job, {required bool wasCancelled}) {
    if (job.listed?.isGuest ?? false) {
      return;
    }

    final id = job.id;
    final over = _over[id] = _Over(job.deviceId, wasCancelled: wasCancelled);
    _ending = _ending.then((_) async {
      await job.record?.flushed;
      if (_over[id] != over) {
        await job.record?.delete();
        return;
      }

      over.record = journal?.start('$_noted$id', over.note);
    });
  }

  Future<void> _forgetOver(String id) async {
    final over = _over.remove(id);
    await _ending;
    await over?.record?.delete();
  }

  /// Lists [job] again when it goes on after someone took it off the list.
  void _relist(IncomingJob job) {
    final listed = job.listed;
    if (listed == null || registry[job.id] != null) {
      return;
    }

    registry.put(listed);
    job.record?.add(TransferEnding.hidden(isHidden: false));
  }

  /// The session dropped. Chunks that already arrived are still written;
  /// the part closes after them.
  void _interrupt(IncomingJob job) {
    unawaited(job.enqueue(job.closePart));
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: .disconnected,
        bytesDone: job.receivedBytes,
        bytesPerSecond: 0,
      ),
    );
  }

  /// Stops after an error on this side and tells the sender why, and at
  /// which file when one did it.
  Future<void> _stop(
    Session session,
    IncomingJob job,
    TransferFailure failure, {
    int? fileIndex,
  }) async {
    job.halted = true;
    await job.closePart();
    _set(
      job.id,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: failure,
        failedFile: fileIndex,
        bytesDone: job.receivedBytes,
        bytesPerSecond: 0,
      ),
    );
    await _sendQuietly(
      session,
      Cancel(
        transferId: job.id,
        reason: FailureCodes.toWire(failure),
        fileIndex: fileIndex,
      ),
    );
  }

  /// Forgets [job] for good and deletes its parts.
  Future<void> _drop(IncomingJob job) => _dropping[job.id] ??= _letGo(job);

  Future<void> _letGo(IncomingJob job) async {
    job.cancelled = true;
    _jobs.remove(job.id);
    _throttles.remove(job.id);
    _leaving.add(job);
    unawaited(job.settled.whenComplete(() => _leaving.remove(job)));
    try {
      await job.enqueue(job.discard);
      await job.record?.delete();
    } finally {
      unawaited(_dropping.remove(job.id));
      job.hasher.dispose();
    }
  }

  IncomingJob? _activeJob(Session session, String id) {
    final job = _jobs[id];
    if (job == null ||
        job.deviceId != session.remoteDeviceId ||
        job.cancelled) {
      return null;
    }

    return job;
  }

  bool _isValidOffer(TransferOffer offer) {
    if (!_validId.hasMatch(offer.transferId)) {
      return false;
    }

    if (offer.files.isEmpty && offer.text.isEmpty) {
      return false;
    }

    if (offer.files.length > _maxFiles) {
      return false;
    }

    return offer.files.every(
      (file) => file.name.trim().isNotEmpty && file.size >= 0,
    );
  }

  DateTime? _modifiedOf(FileInfo file) => switch (file.modifiedMs.toInt()) {
    final millis when millis > 0 => DateTime.fromMillisecondsSinceEpoch(
      millis,
    ),
    _ => null,
  };

  TransferAnswer _decline(String id, DeclineReason reason) =>
      TransferAnswer(transferId: id, reason: reason);

  /// Changes how [id] is listed, and notes why it stopped or that it goes
  /// on.
  void _set(String id, Transfer Function(Transfer current) change) {
    final before = registry[id];
    final after = registry.update(id, change);
    final job = _jobs[id];
    if (before == null || after == null || job == null) {
      return;
    }

    job
      ..listed = after
      ..changedAt = DateTime.now();
    if (before.failure != after.failure ||
        before.failedFile != after.failedFile) {
      job.record?.add(TransferEnding.stopped(after));
    }
  }

  Future<void> _sendQuietly(Session session, Cancel cancel) async {
    try {
      await session.send(featureId, cancel);
    } on Object {
      return;
    }
  }
}

/// A transfer that is over on this side, noted without its files.
class _Over {
  _Over(
    this.deviceId, {
    required this.wasCancelled,
    this.record,
    DateTime? since,
  }) : since = since ?? DateTime.now();

  static _Over? read(SavedRecord saved) => switch (saved.lines.first) {
    {'device': final String deviceId, 'over': final bool wasCancelled} => _Over(
      deviceId,
      wasCancelled: wasCancelled,
      record: saved.record,
      since: saved.changedAt,
    ),
    _ => null,
  };

  final String deviceId;

  /// Cancelled here while the sender was away; otherwise everything
  /// arrived.
  final bool wasCancelled;
  final DateTime since;
  TransferRecord? record;

  Map<String, Object?> get note => {'device': deviceId, 'over': wasCancelled};
}
