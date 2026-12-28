import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:math';

import 'package:core/core.dart';
import 'package:crypto/crypto.dart';
import 'package:drop/models/models.dart';
import 'package:drop/services/digest_sink.dart';
import 'package:drop/services/failure_codes.dart';
import 'package:drop/services/incoming_notes.dart';
import 'package:drop/services/outgoing_file.dart';
import 'package:drop/services/outgoing_job.dart';
import 'package:drop/services/outgoing_notes.dart';
import 'package:drop/services/progress_throttle.dart';
import 'package:drop/services/send_sources.dart';
import 'package:drop/services/transfer_ids.dart';
import 'package:drop/services/transfer_journal.dart';
import 'package:drop/services/transfer_registry.dart';
import 'package:engine/engine.dart';
import 'package:fixnum/fixnum.dart';
import 'package:protocol/drop.dart';
import 'package:protocol/protocol.dart' show Envelope;

/// Sends files and text over Ferret sessions: offers, streams chunks with
/// backpressure, waits for the receiver to verify each file, and resumes.
class DropSender {
  DropSender({
    required this.featureId,
    required this.registry,
    required this.sessionFor,
    required this.deviceName,
    this.chunkSize = defaultChunkSize,
    this.ackEvery = defaultAckEvery,
    this.offerTimeout = const Duration(minutes: 2),
    this.ackTimeout = const Duration(seconds: 60),
    this.resumeGrace = const Duration(seconds: 3),
    this.sources = const SendSources(),
    this.journal,
  });

  static const defaultChunkSize = 256 * 1024;

  /// Every this many chunks one is sent as a request, and the next window
  /// waits for its answer, so at most two windows are in flight.
  static const defaultAckEvery = 8;

  /// Files that may wait on the receiver's check and save at once, while
  /// the next ones go.
  static const checksInFlight = 16;

  /// The flag a receiver's drop `FeatureSupport` carries when it can build
  /// a sent folder's tree. Older receivers would flatten it.
  static const foldersFlag = 'folders';
  static const _noted = 'out-';

  final String featureId;
  final TransferRegistry registry;
  final Session? Function(String deviceId) sessionFor;
  final String Function(String deviceId) deviceName;
  final int chunkSize;
  final int ackEvery;
  final Duration offerTimeout;
  final Duration ackTimeout;

  /// How long a device that came back gets to ask to resume on its own
  /// before this side offers again. An offer also resumes, but the
  /// receiver knows best where it stopped.
  final Duration resumeGrace;

  /// Opens the files to send, on disk or shared by another app.
  final SendSources sources;

  /// Where transfers are noted to go on after a restart; without it they
  /// end with this run.
  final TransferJournal? journal;

  final Map<String, OutgoingJob> _jobs = {};

  /// Takes up what was being sent before Ferret restarted. Each one waits
  /// for its device, or for a retry when something had gone wrong.
  Future<void> restore() async {
    final restored = <Transfer>[];
    for (final saved in await journal?.load(_noted) ?? const <SavedRecord>[]) {
      try {
        if (await _restore(saved) case final transfer?) {
          restored.add(transfer);
        }
      } on Object catch (error) {
        printWarning('Drop could not take up a transfer: ${error.runtimeType}');
        await saved.record.delete();
      }
    }

    registry.restore(restored);
  }

  Future<Transfer?> _restore(SavedRecord saved) async {
    final notes = OutgoingNotes.read(saved.lines);
    if (notes == null) {
      await saved.record.delete();
      return null;
    }

    final job =
        OutgoingJob(
            id: saved.id,
            deviceId: notes.deviceId,
            files: notes.files,
            temporary: notes.isTemporary,
          )
          ..record = saved.record
          // Whether the receiver heard of the last change isn't noted.
          ..owesOffer = true
          ..sentBytes = notes.sentBytes
          ..arrived.addAll([
            for (var index = 0; index < notes.arrivedFiles; index++) index,
          ]);
    if (saved.isExpired) {
      await _forget(job);
      return null;
    }

    final ending = notes.ending;
    final transfer = Transfer(
      id: job.id,
      direction: .outgoing,
      deviceId: job.deviceId,
      deviceName: deviceName(job.deviceId),
      files: _listed(job),
      status: .failed,
      failure: ending.failure ?? .disconnected,
      failedFile: ending.failedFile,
      savedFiles: job.arrived.length,
      bytesDone: job.sentBytes,
      startedAt: notes.startedAt,
      skipped: notes.skipped,
    );
    _jobs[job.id] = job
      ..listed = transfer
      ..changedAt = saved.changedAt;
    return switch (ending.isHidden) {
      true => null,
      false => transfer,
    };
  }

  /// Lets go of what stopped longer than [TransferJournal.keptFor] ago,
  /// with the copies made for it and its line in the list.
  Future<void> sweep({DateTime? now}) async {
    final oldest = (now ?? DateTime.now()).subtract(TransferJournal.keptFor);
    for (final job in [..._jobs.values]) {
      if (job.isRunning || job.changedAt.isAfter(oldest)) {
        continue;
      }

      await _forget(job);
      registry.remove(job.id);
    }
  }

  /// Someone took [id] off the list, or brought it back. Hidden, it can
  /// still go on until its notes expire, and is listed again when it does.
  void setHidden(String id, {required bool isHidden}) =>
      _jobs[id]?.record?.add(TransferEnding.hidden(isHidden: isHidden));

  /// Lets go of every transfer that [matches]. One under way is cancelled,
  /// but for one to a guest, which was never noted and ends by itself.
  Future<void> forgetWhere(bool Function(String deviceId) matches) async {
    for (final job in [..._jobs.values]) {
      final isGuest = job.listed?.isGuest ?? false;
      if (!matches(job.deviceId) || (job.isRunning && isGuest)) {
        continue;
      }

      if (job.isRunning) {
        job.cancelled = true;
        _set(job, (transfer) => transfer.copyWith(status: .cancelled));
      }

      await _forget(job);
    }
  }

  /// Ferret quits: what was sent is noted first.
  Future<void> dispose() async {
    for (final job in [..._jobs.values]) {
      await job.record?.flushed;
    }
  }

  /// Offers [files] to [deviceId] and sends them once accepted. [skipped]
  /// counts what a sent folder held but can't travel, such as links.
  /// With [failure], nothing is offered: the transfer ends at once with
  /// it, as when a device that isn't paired couldn't be reached.
  Transfer sendFiles(
    String deviceId,
    List<OutgoingFile> files, {
    bool temporary = false,
    int skipped = 0,
    TransferFailure? failure,
  }) => _start(
    OutgoingJob(
      id: TransferIds.next(),
      deviceId: deviceId,
      files: files,
      temporary: temporary,
    ),
    skipped: skipped,
    failure: failure,
  );

  Transfer sendText(
    String deviceId,
    String text, {
    TransferFailure? failure,
  }) => _start(
    OutgoingJob(
      id: TransferIds.next(),
      deviceId: deviceId,
      files: const [],
      text: text,
    ),
    failure: failure,
  );

  bool owns(String id) => _jobs.containsKey(id);

  /// Offers the transfer again. The receiver answers where to continue.
  Future<void> retry(String id) async {
    final job = _jobs[id];
    if (job == null) {
      return;
    }

    await job.stopped;
    if (!_jobs.containsKey(id)) {
      return;
    }

    job.cancelled = false;
    _run(job, offer: true, again: true);
  }

  Future<void> cancel(String id) async {
    final job = _jobs[id];
    if (job == null) {
      return;
    }

    job.cancelled = true;
    _set(job, (transfer) => transfer.copyWith(status: .cancelled));
    await _forget(job);

    final session = sessionFor(job.deviceId);
    if (session == null) {
      return;
    }

    await _sendQuietly(
      session,
      Cancel(transferId: id, reason: .FAILURE_REASON_CANCELLED),
    );
  }

  /// Whether [job] waits for its device, also when it was taken off the
  /// list.
  bool _isPaused(OutgoingJob job) =>
      (registry[job.id] ?? job.listed)?.isPaused ?? false;

  /// [session]'s device is back: every send to it that paused because the
  /// link dropped, or that started while it was away, goes on by itself.
  void onSessionOpened(Session session) {
    final paused = [
      for (final job in _jobs.values)
        if (job.deviceId == session.remoteDeviceId &&
            !job.cancelled &&
            _isPaused(job))
          job,
    ];
    if (paused.isEmpty) {
      return;
    }

    unawaited(
      Future<void>.delayed(resumeGrace, () async {
        for (final job in paused) {
          if (job.cancelled || !_isPaused(job) || !_jobs.containsKey(job.id)) {
            continue;
          }

          await retry(job.id);
        }
      }),
    );
  }

  /// The receiver came back after a dropped session and asks to continue.
  Future<void> onResumeRequest(Session session, ResumeRequest request) async {
    final job = _jobs[request.transferId];
    if (job == null || job.deviceId != session.remoteDeviceId) {
      await _sendQuietly(
        session,
        Cancel(
          transferId: request.transferId,
          reason: .FAILURE_REASON_UNKNOWN_TRANSFER,
        ),
      );
      return;
    }

    // One that either side cancelled is forgotten by now. One the receiver
    // stopped because something went wrong there goes on when it asks.
    await job.stopped;
    if (!_jobs.containsKey(job.id)) {
      return;
    }

    job.cancelled = false;
    _run(
      job,
      offer: false,
      again: true,
      fileIndex: request.fileIndex,
      offset: request.offset.toInt(),
      saved: {...request.saved},
    );
  }

  /// The receiver stopped the transfer.
  Future<void> onCancel(Session session, Cancel cancel) async {
    final job = _jobs[cancel.transferId];
    if (job == null || job.deviceId != session.remoteDeviceId) {
      return;
    }

    job.cancelled = true;
    if (cancel.reason == .FAILURE_REASON_CANCELLED) {
      _set(
        job,
        (transfer) =>
            transfer.copyWith(status: .cancelled, failure: .cancelledByPeer),
      );
      await _forget(job);
      return;
    }

    _set(
      job,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: FailureCodes.fromWire(cancel.reason),
        failedFile: switch (cancel.hasFileIndex()) {
          true => cancel.fileIndex,
          false => null,
        },
        savedFiles: job.arrived.length,
        bytesDone: job.sentBytes,
        bytesPerSecond: 0,
      ),
    );
  }

  Transfer _start(
    OutgoingJob job, {
    int skipped = 0,
    TransferFailure? failure,
  }) {
    _jobs[job.id] = job;
    final transfer = Transfer(
      id: job.id,
      direction: .outgoing,
      deviceId: job.deviceId,
      deviceName: deviceName(job.deviceId),
      files: _listed(job),
      text: job.text,
      status: switch (failure) {
        null => TransferStatus.waiting,
        _ => TransferStatus.failed,
      },
      failure: failure,
      startedAt: DateTime.now(),
      skipped: skipped,
      guestCode: sessionFor(job.deviceId)?.guestCode,
    );
    registry.put(transfer);
    job.listed = transfer;
    if (failure != null) {
      unawaited(_forget(job));
      return transfer;
    }

    _run(job, offer: true);
    return transfer;
  }

  static List<TransferFile> _listed(OutgoingJob job) => [
    for (final file in job.files)
      TransferFile(
        name: file.name,
        size: file.size,
        mime: file.mime,
        location: file.path,
        folder: file.folder,
        modified: file.modified,
      ),
  ];

  /// Lists [job] again when it goes on after someone took it off the list.
  void _relist(OutgoingJob job) {
    final listed = job.listed;
    if (listed == null || registry[job.id] != null) {
      return;
    }

    registry.put(listed);
    job.record?.add(TransferEnding.hidden(isHidden: false));
  }

  /// Notes [job] once the receiver said yes. Text is never noted, and a
  /// guest's session ends with its transfer.
  void _note(Session session, OutgoingJob job) {
    final transfer = registry[job.id];
    if (transfer == null ||
        job.record != null ||
        job.text != null ||
        session.isGuest) {
      return;
    }

    job.record = journal?.start(
      '$_noted${job.id}',
      OutgoingNotes.first(
        deviceId: job.deviceId,
        files: job.files,
        startedAt: transfer.startedAt,
        isTemporary: job.temporary,
        skipped: transfer.skipped,
      ),
    );
  }

  /// Sends [job], after asking with [offer]. With [again] it was sent in
  /// part before, so its files may have changed since.
  void _run(
    OutgoingJob job, {
    required bool offer,
    bool again = false,
    int fileIndex = 0,
    int offset = 0,
    Set<int> saved = const {},
  }) {
    if (job.isRunning) {
      return;
    }

    job.markRunning();
    unawaited(
      _send(
        job,
        offer: offer,
        again: again,
        fileIndex: fileIndex,
        offset: offset,
        saved: saved,
      ).whenComplete(job.markStopped),
    );
  }

  Future<void> _send(
    OutgoingJob job, {
    required bool offer,
    required bool again,
    required int fileIndex,
    required int offset,
    required Set<int> saved,
  }) async {
    _relist(job);
    final session = sessionFor(job.deviceId);
    if (session == null) {
      _fail(job, .notConnected);
      return;
    }

    if (!session.supports(featureId)) {
      _fail(job, .unsupported);
      return;
    }

    final takesFolders =
        session.remoteFeature(featureId)?.flags.contains(foldersFlag) ?? false;
    if (job.hasFolders && !takesFolders) {
      _fail(job, .foldersUnsupported);
      return;
    }

    try {
      var start = (fileIndex: fileIndex, offset: offset, saved: saved);
      if (offer) {
        start = await _ask(session, job);
      }

      // Only now is it known which files are still to be sent. The receiver
      // has to hear about those that changed before it takes them, which
      // only an offer says.
      if (again) {
        await _refreshSources(job, from: start.fileIndex, but: start.saved);
        if (job.owesOffer) {
          start = await _ask(session, job);
        }
      }

      if (job.cancelled) {
        return;
      }

      if (!_validStart(job, start.fileIndex, start.offset)) {
        await _sendQuietly(
          session,
          Cancel(transferId: job.id, reason: .FAILURE_REASON_PROTOCOL),
        );
        _fail(job, .protocol);
        return;
      }

      _note(session, job);
      job.speed.reset();
      job.sentBytes = job.bytesBefore(start.fileIndex) + start.offset;
      job.arrived
        ..clear()
        ..addAll([
          for (var index = 0; index < start.fileIndex; index++) index,
          ...start.saved,
        ]);
      _set(
        job,
        (transfer) => transfer.copyWith(
          status: .transferring,
          clearFailure: true,
          savedFiles: job.arrived.length,
          bytesDone: job.sentBytes,
          bytesPerSecond: 0,
        ),
      );

      final checks = _Checks();
      final throttle = ProgressThrottle();
      for (var index = start.fileIndex; index < job.files.length; index++) {
        if (index > start.fileIndex && start.saved.contains(index)) {
          continue;
        }

        job.sendingIndex = index;
        final from = switch (index == start.fileIndex) {
          true => start.offset,
          false => 0,
        };
        await _sendFile(session, job, index, from, checks, throttle);
        if (job.cancelled) {
          return;
        }
      }

      if (checks.isNotEmpty) {
        _set(
          job,
          (transfer) => transfer.copyWith(
            status: .verifying,
            savedFiles: job.arrived.length,
            bytesDone: transfer.totalBytes,
          ),
        );
      }

      await _settle(session, job, checks, keep: 0);

      // Everything arrived. The receiver forgets it once it hears so, and
      // would take a second copy if this side asked again after a crash.
      if (await job.record?.delete() ?? true) {
        await _whileOpen(
          session,
          session.send(featureId, TransferComplete(transferId: job.id)),
        );
      }

      _set(
        job,
        (transfer) => transfer.copyWith(
          status: .done,
          bytesDone: transfer.totalBytes,
          bytesPerSecond: 0,
        ),
      );
      await _forget(job);
    } on _Stop {
      return;
    } on _SourceChanged {
      await _stopAtSource(session, job);
    } on FileSystemException catch (error) {
      printWarning('Drop could not read a file to send', error.osError);
      await _stopAtSource(session, job);
    } on TimeoutException {
      _fail(
        job,
        switch (registry[job.id]?.status) {
          TransferStatus.waiting => .timedOut,
          _ => .disconnected,
        },
      );
    } on SessionClosedException {
      _fail(job, .disconnected);
    } on StateError {
      _fail(job, .disconnected);
    } on IOException {
      // The socket gave up on a link that died without a word.
      _fail(job, .disconnected);
    } on RemoteErrorException catch (error) {
      _fail(
        job,
        switch (error.code) {
          .ERROR_CODE_UNSUPPORTED => .unsupported,
          .ERROR_CODE_CANCELLED => .cancelledByPeer,
          _ => .protocol,
        },
      );
    }
  }

  /// The file being sent changed or can't be read.
  Future<void> _stopAtSource(Session session, OutgoingJob job) async {
    await _sendQuietly(
      session,
      Cancel(
        transferId: job.id,
        reason: .FAILURE_REASON_SOURCE_CHANGED,
        fileIndex: job.sendingIndex,
      ),
    );
    _fail(job, .sourceChanged, fileIndex: job.sendingIndex);
  }

  /// Offers [job] and returns where the receiver wants it to start. Ends
  /// with [_Stop] when it isn't to be sent.
  Future<({int fileIndex, int offset, Set<int> saved})> _ask(
    Session session,
    OutgoingJob job,
  ) async {
    _set(
      job,
      (transfer) => transfer.copyWith(status: .waiting, clearFailure: true),
    );
    final answer = await _whileOpen(
      session,
      session.call(
        featureId,
        _offerOf(job),
        TransferAnswer.new,
        timeout: offerTimeout,
      ),
    );
    if (job.cancelled) {
      await _stopAccepted(session, job, answer);
      throw const _Stop();
    }

    if (!answer.accepted) {
      _declined(job, answer);
      throw const _Stop();
    }

    job.owesOffer = false;

    return (
      fileIndex: answer.fileIndex,
      offset: answer.offset.toInt(),
      saved: {...answer.saved},
    );
  }

  /// Describes the files still to be sent again, [from] the first one [but]
  /// for those the receiver has saved. One that is missing keeps what was
  /// known of it, and stops the transfer when its turn comes.
  Future<void> _refreshSources(
    OutgoingJob job, {
    required int from,
    required Set<int> but,
  }) async {
    final changed = <int, OutgoingFile>{};
    for (var index = from; index < job.files.length; index++) {
      if (index > from && but.contains(index)) {
        continue;
      }

      final file = job.files[index];
      final now = await sources.describe(file.path);
      if (now == null || now.isSameAs(file)) {
        continue;
      }

      changed[index] = file.changedTo(now);
    }

    if (job.cancelled) {
      throw const _Stop();
    }

    if (changed.isEmpty) {
      return;
    }

    changed.forEach((index, file) => job.files[index] = file);
    job.owesOffer = true;
    job.record?.add(OutgoingNotes.changed(job.files));
    _set(
      job,
      (transfer) => transfer.copyWith(
        files: [
          for (final (index, file) in transfer.files.indexed)
            file.copyWith(
              size: job.files[index].size,
              location: job.files[index].path,
              modified: job.files[index].modified,
            ),
        ],
      ),
    );
  }

  /// Sends file [index] from byte [from], then says it is complete without
  /// waiting for the receiver to check and save it: up to [checksInFlight]
  /// files wait on that at once ([checks]), so many small files don't each
  /// cost a round trip and a save.
  Future<void> _sendFile(
    Session session,
    OutgoingJob job,
    int index,
    int from,
    _Checks checks,
    ProgressThrottle throttle,
  ) async {
    final file = job.files[index];
    final input = await sources.open(file.path);
    final digest = DigestSink();
    final hash = sha256.startChunkedConversion(digest);
    final base = job.bytesBefore(index);

    try {
      final length = await input.length();
      if (length != null && length != file.size) {
        throw const _SourceChanged();
      }

      // A resume reads the part already sent again, for the hash: shared
      // content can't seek, and the hash needs those bytes anyway.
      var position = 0;
      while (position < from) {
        final bytes = await input.read(min(chunkSize, from - position));
        if (bytes.isEmpty) {
          throw const _SourceChanged();
        }

        hash.add(bytes);
        position += bytes.length;
      }

      Future<Envelope>? pendingAck;
      var sent = 0;
      while (position < file.size) {
        if (job.cancelled) {
          throw const _Stop();
        }

        if (checks.anyFailed) {
          await _settle(session, job, checks, keep: 0);
        }

        final bytes = await input.read(min(chunkSize, file.size - position));
        if (bytes.isEmpty) {
          throw const _SourceChanged();
        }

        hash.add(bytes);
        final chunk = Chunk(
          transferId: job.id,
          fileIndex: index,
          offset: Int64(position),
          data: bytes,
        );
        sent++;
        final window = await _sendChunk(
          session,
          chunk,
          wantsAck: sent % ackEvery == 0,
          previousAck: pendingAck,
        );
        pendingAck = window.ack;

        position += bytes.length;
        job.sentBytes = base + position;
        job.speed.add(base + position);
        if (throttle.shouldEmit) {
          _progress(job, base + position);
        }
      }

      await _whileOpen(session, pendingAck ?? Future.value());
      hash.close();
    } finally {
      await input.close();
    }

    if (job.cancelled) {
      throw const _Stop();
    }

    await _settle(session, job, checks, keep: checksInFlight - 1);
    final waiting = checks.bytes + file.size;
    final verified = session.call(
      featureId,
      FileComplete(
        transferId: job.id,
        fileIndex: index,
        sha256: digest.value.bytes,
      ),
      FileVerified.new,
      timeout: _verifyTimeout(waiting),
    );
    checks.add(file.size, verified);
    unawaited(
      verified.then((answer) => _checked(job, answer), onError: (Object _) {}),
    );
  }

  /// Counts a file that arrived. Answers still come in after the transfer
  /// stopped at another file, and those files count as well; while it runs
  /// the count goes along with the progress.
  void _checked(OutgoingJob job, FileVerified answer) {
    if (!answer.ok) {
      return;
    }

    job.arrived.add(answer.fileIndex);
    if (registry[job.id]?.status == .failed) {
      _set(
        job,
        (transfer) => transfer.copyWith(savedFiles: job.arrived.length),
      );
    }
  }

  /// Waits, oldest first, until at most [keep] files wait on their check.
  /// A file that didn't check out stops the transfer with its reason.
  Future<void> _settle(
    Session session,
    OutgoingJob job,
    _Checks checks, {
    required int keep,
  }) async {
    while (checks.length > keep) {
      final verified = await _whileOpen(session, checks.takeOldest());
      if (job.cancelled) {
        throw const _Stop();
      }

      if (!verified.ok) {
        _fail(
          job,
          FailureCodes.fromWire(verified.reason),
          fileIndex: verified.fileIndex,
        );
        throw const _Stop();
      }
    }
  }

  /// Sends [chunk]. A chunk that [wantsAck] goes as a request, but only
  /// after the previous one was answered, so at most two windows are in
  /// flight. Returns the acknowledgement to wait for next.
  Future<({Future<Envelope>? ack})> _sendChunk(
    Session session,
    Chunk chunk, {
    required bool wantsAck,
    required Future<Envelope>? previousAck,
  }) async {
    if (!wantsAck) {
      await _whileOpen(session, session.send(featureId, chunk));
      return (ack: previousAck);
    }

    await _whileOpen(session, previousAck ?? Future.value());
    final ack = session.request(featureId, chunk, timeout: ackTimeout)
      ..ignore();
    return (ack: ack);
  }

  /// [work], or [SessionClosedException] as soon as [session] closes. A
  /// write into a link that died without a word, such as Wi-Fi switched
  /// off, can hang until the socket gives up minutes later; the transfer
  /// should read as paused at once instead.
  Future<T> _whileOpen<T>(Session session, Future<T> work) {
    if (session.isClosed) {
      work.ignore();
      return Future.error(const SessionClosedException());
    }

    return Future.any([
      work,
      session.closed.then<T>((_) => throw const SessionClosedException()),
    ]);
  }

  TransferOffer _offerOf(OutgoingJob job) => TransferOffer(
    transferId: job.id,
    files: [
      for (final file in job.files)
        FileInfo(
          name: file.name,
          size: Int64(file.size),
          mime: file.mime,
          folder: file.folder,
          modifiedMs: switch (file.modified) {
            final modified? => Int64(modified.millisecondsSinceEpoch),
            null => null,
          },
        ),
    ],
    text: job.text,
    chunkSize: chunkSize,
  );

  bool _validStart(OutgoingJob job, int fileIndex, int offset) {
    if (fileIndex < 0 || fileIndex > job.files.length || offset < 0) {
      return false;
    }

    if (fileIndex == job.files.length) {
      return offset == 0;
    }

    return offset <= job.files[fileIndex].size;
  }

  /// The receiver may read a resumed file again to hash it, and saves the
  /// files queued before this one first, so more bytes get longer.
  Duration _verifyTimeout(int size) =>
      ackTimeout + Duration(seconds: size ~/ (20 * 1024 * 1024));

  void _progress(OutgoingJob job, int bytesDone) {
    _set(
      job,
      (transfer) => transfer.copyWith(
        savedFiles: job.arrived.length,
        bytesDone: bytesDone,
        bytesPerSecond: job.speed.bytesPerSecond,
      ),
    );
    if (job.noteThrottle.shouldEmit) {
      _noteProgress(job);
    }
  }

  void _noteProgress(OutgoingJob job) => job.record?.add(
    OutgoingNotes.progress(bytes: job.sentBytes, files: job.arrived.length),
  );

  /// The yes to an offer cancelled meanwhile. The Cancel sent then may have
  /// come before the receiver knew the transfer, so it hears it again
  /// rather than waiting for files that never come.
  Future<void> _stopAccepted(
    Session session,
    OutgoingJob job,
    TransferAnswer answer,
  ) async {
    if (!answer.accepted) {
      return;
    }

    await _sendQuietly(
      session,
      Cancel(transferId: job.id, reason: .FAILURE_REASON_CANCELLED),
    );
  }

  /// The receiver said no. A storage answer that carries its free bytes
  /// means the files don't fit there; older receivers never send them.
  void _declined(OutgoingJob job, TransferAnswer answer) {
    final free = answer.offset.toInt();
    if (answer.reason != .DECLINE_REASON_STORAGE || free <= 0) {
      _fail(job, FailureCodes.fromDecline(answer.reason));
      return;
    }

    if (!(registry[job.id]?.status.isActive ?? false)) {
      return;
    }

    _set(
      job,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: .outOfSpace,
        freeBytes: free,
        bytesPerSecond: 0,
      ),
    );
  }

  void _fail(OutgoingJob job, TransferFailure failure, {int? fileIndex}) {
    final current = registry[job.id];
    if (current == null || !current.status.isActive) {
      return;
    }

    _set(
      job,
      (transfer) => transfer.copyWith(
        status: .failed,
        failure: failure,
        failedFile: fileIndex,
        savedFiles: job.arrived.length,
        bytesDone: job.sentBytes,
        bytesPerSecond: 0,
      ),
    );
  }

  /// Changes how [job] is listed, and notes why it stopped or that it goes
  /// on.
  void _set(OutgoingJob job, Transfer Function(Transfer current) change) {
    final before = registry[job.id];
    final after = registry.update(job.id, change);
    if (before == null || after == null) {
      return;
    }

    job
      ..listed = after
      ..changedAt = DateTime.now();
    final isStopped = after.status == .failed;
    if (before.failure != after.failure ||
        before.failedFile != after.failedFile ||
        (isStopped && before.savedFiles != after.savedFiles)) {
      job.record?.add(TransferEnding.stopped(after));
      _noteProgress(job);
    }
  }

  Future<void> _forget(OutgoingJob job) async {
    _jobs.remove(job.id);
    await job.record?.delete();
    if (!job.temporary) {
      return;
    }

    for (final file in job.files) {
      await sources.discard(file.path);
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

/// Files sent whose check and save the receiver hasn't answered yet,
/// oldest first.
class _Checks {
  final Queue<({int size, Future<FileVerified> verified})> _waiting = Queue();

  /// Set as soon as any answer says a file didn't check out, so the send
  /// stops without waiting for its turn.
  bool anyFailed = false;

  int get length => _waiting.length;

  bool get isNotEmpty => _waiting.isNotEmpty;

  /// Bytes of the files still waiting.
  int get bytes => _waiting.fold(0, (sum, check) => sum + check.size);

  void add(int size, Future<FileVerified> verified) {
    verified.then(
      (answer) => anyFailed = anyFailed || !answer.ok,
      onError: (Object _) => anyFailed = true,
    );
    _waiting.add((size: size, verified: verified));
  }

  Future<FileVerified> takeOldest() => _waiting.removeFirst().verified;
}

class _Stop implements Exception {
  const _Stop();
}

class _SourceChanged implements Exception {
  const _SourceChanged();
}
