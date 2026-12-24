import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:mirroring/models/models.dart';
import 'package:path/path.dart' as p;

/// Sends files to the paired device [deviceId] with Drop.
typedef SendWithDrop = Future<FilesSend?> Function(
  List<String> paths,
  String deviceId,
);

/// Files and apps dropped on a device's screen, or picked with Send file:
/// over adb, apps install and other files go to its Downloads, one after
/// another in the order they came; over Ferret's own connection they all
/// go with Drop. What happens shows in one line over the picture.
///
/// Everything belongs to the stage it was dropped on, from the moment it
/// is dropped or picked: it goes to that stage's device, its lines show
/// only there, and closing that stage lets go of what still waits.
class StageDropsViewModel extends ChangeNotifier implements DropReceiver {
  StageDropsViewModel({
    required DropWay Function() way,
    required DeviceFiles? Function() files,
    required String? Function() deviceId,
    required String? Function() stageId,
    Future<List<String>> Function()? pickFiles,
    bool Function(String path)? isFolder,
    Future<int> Function(String path)? sizeOf,
    Future<String> Function(String path)? stampOf,
    this.noticeTime = const Duration(seconds: 10),
    this.slowAfter = const Duration(seconds: 5),
  }) : _way = way,
       _files = files,
       _deviceId = deviceId,
       _stageId = stageId,
       _pickFiles = pickFiles ?? _openFiles,
       _isFolder = isFolder ?? FileSystemEntity.isDirectorySync,
       _sizeOf = sizeOf ?? _fileSize,
       _stampOf = stampOf ?? _fileStamp;

  /// How long a line that is done stays.
  final Duration noticeTime;

  /// How long an install takes before the device is likely asking its
  /// owner something.
  final Duration slowAfter;

  final DropWay Function() _way;
  final DeviceFiles? Function() _files;
  final String? Function() _deviceId;
  final String? Function() _stageId;
  final Future<List<String>> Function() _pickFiles;
  final bool Function(String path) _isFolder;
  final Future<int> Function(String path) _sizeOf;
  final Future<String> Function(String path) _stampOf;

  /// Sends with Drop over Ferret's own connection. The app sets it once
  /// it runs; without it, only adb takes drops.
  SendWithDrop? sendWithDrop;

  /// Asks for files in a panel on the stage's own window, modal for it.
  /// Null back, or none set, and the app's picker asks instead.
  Future<List<String>?> Function()? pickInWindow;

  final Queue<(DropJob, _Row)> _queue = Queue();
  (DropJob, _Row)? _current;
  _Row? _row;
  bool _running = false;
  bool _cancelling = false;
  bool _hovering = false;
  bool _disposed = false;
  bool _locked = false;

  /// Each stage's generation: closing a stage starts a new one, so what was
  /// dropped on it before, still on its way in, is let go.
  final Map<String, int> _generations = {};

  /// Drops come in one at a time, in the order they were made, however
  /// long reading their apps takes.
  Future<bool>? _admitting;

  /// Which send with Drop is the latest: an answer for an older one, or
  /// one that comes after this is gone, is let go.
  int _sendRun = 0;
  StreamSubscription<FilesSendProgress>? _sending;
  String? _sendStage;

  /// The apps that didn't install and are still to deal with, and those
  /// still to show after Show.
  List<AppFailed> _lastFailures = const [];
  final Queue<AppFailed> _reviewing = Queue();

  FilesNotice? _notice;
  String? _noticeStage;

  /// Lines that are done, waiting behind one about a failure, so neither
  /// hides the other.
  final Queue<(FilesNotice, String)> _waiting = Queue();
  int? _shownPercent;
  Timer? _noticeTimer;
  Timer? _slowTimer;

  DropWay get way => _way();

  /// Something is dragged over the screen, and it would take it.
  bool get hovering => _hovering && way.takesDrops;

  /// The line about what was dropped, or null.
  FilesNotice? get notice => _notice;

  /// The line for the stage [stageId], or null when the line there is is
  /// another stage's.
  FilesNotice? noticeFor(String stageId) => switch (_noticeStage == stageId) {
    true => _notice,
    false => null,
  };

  /// Something is being copied or installed right now.
  bool get isBusy => _running;

  @override
  void hover({required bool over}) {
    if (_hovering == over) {
      return;
    }

    _hovering = over;
    _notify();
  }

  @override
  Future<bool> takeFiles(List<String> paths) async {
    _hovering = false;
    _notify();
    final ticket = _ticket();
    if (paths.isEmpty || ticket == null) {
      return false;
    }

    return _take(paths, ticket);
  }

  /// Text has nowhere to go on a screen.
  @override
  Future<bool> takeText(String text, {required bool isLink}) async => false;

  /// Asks for files, then sends them as if they were dropped on the stage
  /// that asked: when another stage took its place meanwhile, they go
  /// nowhere.
  Future<void> pickAndSend() async {
    final ticket = _ticket();
    if (!way.takesDrops || ticket == null) {
      return;
    }

    final List<String> paths;
    try {
      paths = await pickInWindow?.call() ?? await _pickFiles();
    } on Object catch (error) {
      printWarning('Picking files to send failed', error.runtimeType);
      return;
    }

    if (paths.isEmpty || !_holds(ticket)) {
      return;
    }

    await _take(paths, ticket);
  }

  /// Stops the copy going now. An install that already started goes on.
  void cancelCopy() {
    _cancelling = true;
  }

  /// Installs [failed] again on the device it failed on, asking Android to
  /// let the older version replace the newer one. Only the same files, as
  /// they were then, go: a build that changed since needs its own yes.
  void installAnyway(AppFailed failed) {
    final files = failed.files;
    final stageId = failed.stageId;
    if (files == null || stageId == null) {
      return;
    }

    _lastFailures = [
      for (final other in _lastFailures)
        if (!identical(other, failed)) other,
    ];
    _reviewing.remove(failed);
    // Its own line makes way for how the try again goes.
    if (identical(_notice, failed)) {
      _clear();
    }

    final row = _rowFor(stageId)..retry = true;
    row.apps++;
    _queue.addFirst((
      InstallJob(
        failed.apks,
        files: files,
        stageId: stageId,
        generation: _generations[stageId] ?? 0,
        device: failed.device,
        allowDowngrade: true,
        expected: failed.fingerprint,
      ),
      row,
    ));
    unawaited(_runQueue());
  }

  /// Opens the app just installed, on the device it went to. The line
  /// stays until it opened, so Open can be pressed again.
  Future<void> openApp(AppInstalled installed) async {
    final packageName = installed.packageName;
    final files = installed.files;
    final device = installed.device;
    final ticket = _ticket();
    if (packageName == null ||
        files == null ||
        device == null ||
        ticket == null) {
      return;
    }

    try {
      // Another phone at the address by now opens nothing.
      if (await files.identity() != device) {
        throw StateError('Another device');
      }

      // Nor does a Ferret locked, or a stage closed, while it was asked.
      if (!_holds(ticket)) {
        return;
      }

      await files.open(packageName);
    } on Object catch (error) {
      printWarning('Opening an installed app failed', error.runtimeType);
      // Still its line: it stays its full time, so Open can be tried again.
      if (identical(_notice, installed)) {
        _show(installed, stageId: _noticeStage);
      }

      return;
    }

    // Opened: its line goes, also one waiting behind another line.
    _waiting.removeWhere((waiting) => identical(waiting.$1, installed));
    if (identical(_notice, installed)) {
      dismiss();
    }
  }

  /// What the device said about [failed], in its own words.
  void showDetails(AppFailed failed) {
    _show(
      FailureDetails(app: failed.app, code: failed.code ?? '—'),
      stageId: failed.stageId ?? _noticeStage,
    );
  }

  /// Goes through the apps that didn't install, one at a time: closing
  /// one shows the next.
  void showFailures() {
    _reviewing
      ..clear()
      ..addAll(_lastFailures);
    _showNext();
  }

  /// Closes the line. While going through failures, or with lines waiting
  /// behind it, the next one shows.
  void dismiss() => _showNext();

  /// The stage [stageId] closed: what was dropped on it and still waits,
  /// or is still on its way in, is let go, the copy going to it stops, and
  /// its lines go. Another stage's lines stay.
  void leave(String stageId) {
    _generations[stageId] = (_generations[stageId] ?? 0) + 1;
    _queue.removeWhere((queued) => queued.$1.stageId == stageId);
    if (_current case (final job, final row) when job.stageId == stageId) {
      _cancelling = true;
      row.left = true;
    }

    if (_row?.stageId == stageId) {
      _row?.left = true;
      _row = null;
    }

    // Only the send this stage started: another stage's goes on.
    if (_sendStage == stageId) {
      _sendRun++;
      unawaited(_sending?.cancel());
      _sending = null;
      _sendStage = null;
    }

    _hovering = false;
    _waiting.removeWhere((waiting) => waiting.$2 == stageId);
    if (_noticeStage == stageId) {
      _reviewing.clear();
      _clear();
    }
  }

  /// Ferret locked behind its PIN, or unlocked. Locked, nothing new goes
  /// to a phone: drops still on their way in, and those waiting their
  /// turn, are let go. One already copying or installing ends.
  void setLocked(bool locked) {
    _locked = locked;
    if (!locked) {
      return;
    }

    for (final stageId in {..._generations.keys, ?_stageId()}) {
      _generations[stageId] = (_generations[stageId] ?? 0) + 1;
    }
    _queue.clear();
    _row?.left = true;
    _row = null;
    // A line about something going on would stay up for good: it goes.
    if (_notice case FilesCopying() || AppCopying() || AppInstalling()) {
      _clear();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelling = true;
    _queue.clear();
    _sendRun++;
    _noticeTimer?.cancel();
    _slowTimer?.cancel();
    unawaited(_sending?.cancel());
    super.dispose();
  }

  /// The stage on screen now, as a ticket a drop keeps until it goes.
  (String, int)? _ticket() {
    final stageId = _stageId();
    if (stageId == null || _locked) {
      return null;
    }

    return (stageId, _generations[stageId] ?? 0);
  }

  /// Whether the stage [ticket] was taken on is still the one on screen,
  /// and wasn't closed since.
  bool _holds((String, int) ticket) =>
      !_disposed &&
      !_locked &&
      _stageId() == ticket.$1 &&
      (_generations[ticket.$1] ?? 0) == ticket.$2;

  Future<bool> _take(List<String> paths, (String, int) ticket) async {
    final way = this.way;
    return switch (way) {
      .adb => _enqueue(paths, ticket),
      .ferretAndroid || .ferret => _sendWithDrop(
        paths,
        ticket,
        android: way == .ferretAndroid,
      ),
      .none => false,
    };
  }

  /// Takes [paths] for the device on stage now, behind any drop still
  /// coming in: they go there, whatever shows by the time their turn
  /// comes.
  Future<bool> _enqueue(List<String> paths, (String, int) ticket) {
    final files = _files();
    if (files == null) {
      return Future.value(false);
    }

    final before = _admitting;
    // Which phone it is, asked now: the address may be another phone's by
    // the time an earlier drop is done.
    final device = _safely(files.identity, null);
    final admitted = () async {
      if (before != null) {
        await before;
      }

      try {
        return await _admit(paths, files, ticket, device);
      } on Object catch (error) {
        printWarning('Taking dropped files failed', error.runtimeType);
        return false;
      }
    }();
    _admitting = admitted;
    return admitted;
  }

  Future<bool> _admit(
    List<String> paths,
    DeviceFiles files,
    (String, int) ticket,
    Future<String?> identity,
  ) async {
    // It may have waited behind an earlier drop while its stage closed.
    if (!_holds(ticket)) {
      return false;
    }

    final stageId = ticket.$1;
    final dropped = DroppedFiles.of(paths, isFolder: _isFolder);
    final onlyFolders =
        dropped.apks.isEmpty &&
        dropped.bundles.isEmpty &&
        dropped.files.isEmpty;
    if (onlyFolders) {
      _showOn(stageId, const FoldersSkipped());
      return true;
    }

    // A phone that won't say which it is gets nothing: another may answer
    // at its address later.
    final device = await identity;
    if (device == null) {
      if (_holds(ticket)) {
        _showOn(
          stageId,
          FilesFailed(name: p.basename(paths.first), count: paths.length),
        );
      }

      return true;
    }

    final read = [
      for (final apk in dropped.apks)
        (apk, await _safely(() => files.readApp(apk), null)),
    ];
    // Reading apps takes a while: the stage may have closed meanwhile.
    if (!_holds(ticket)) {
      return false;
    }

    final row = _rowFor(stageId);
    for (final apks in DroppedFiles.appsOf(read)) {
      _queue.add((
        InstallJob(
          apks,
          files: files,
          stageId: stageId,
          generation: ticket.$2,
          device: device,
        ),
        row,
      ));
      row.apps++;
    }
    for (final bundle in dropped.bundles) {
      _queue.add((
        CopyJob(
          [bundle],
          files: files,
          stageId: stageId,
          generation: ticket.$2,
          device: device,
          bundle: true,
        ),
        row,
      ));
    }
    if (dropped.files.isNotEmpty) {
      _queue.add((
        CopyJob(
          dropped.files,
          files: files,
          stageId: stageId,
          generation: ticket.$2,
          device: device,
        ),
        row,
      ));
    }

    unawaited(_runQueue());
    return true;
  }

  /// The row of drops going on for [stageId], or a new one.
  _Row _rowFor(String stageId) {
    final row = _row;
    if (row != null && row.stageId == stageId && !row.left) {
      return row;
    }

    final created = _Row(stageId);
    _row = created;
    return created;
  }

  Future<void> _runQueue() async {
    if (_running) {
      return;
    }

    _running = true;
    try {
      while (_queue.isNotEmpty && !_disposed) {
        final queued = _queue.removeFirst();
        _current = queued;
        final (job, row) = queued;
        // Each job ends on its own: one that fails leaves the rest to go.
        try {
          switch (job) {
            case InstallJob():
              await _install(job, row);
            case CopyJob():
              await _copy(job);
          }
        } on Object catch (error) {
          printWarning('A dropped file couldn\'t go', error.runtimeType);
          _showFor(job, FilesFailed(name: _nameOfJob(job), count: 1));
        }
      }
    } finally {
      _current = null;
      _running = false;
      _endRow();
    }
  }

  /// Several apps in a row end with how many went in. The failures still
  /// to deal with are kept: a try again adds to them rather than
  /// forgetting the others.
  void _endRow() {
    final row = _row;
    _row = null;
    if (row == null || row.left || _disposed) {
      return;
    }

    _lastFailures = switch (row.retry) {
      true => [..._lastFailures, ...row.failed],
      false => List.of(row.failed),
    };
    final ended = row.installed + row.failed.length;
    if (row.apps <= 1 || ended == 0) {
      return;
    }

    // Show brings the failures back: they don't wait as well, nor do the
    // row's own lines about apps that went in.
    _waiting.removeWhere(
      (waiting) =>
          (waiting.$1 is AppFailed || waiting.$1 is AppInstalled) &&
          waiting.$2 == row.stageId,
    );
    _show(
      AppsInstalled(installed: row.installed, failed: row.failed.length),
      stageId: row.stageId,
    );
  }

  Future<void> _install(InstallJob job, _Row row) async {
    final files = job.files;
    row.index++;
    final index = row.index;
    final total = row.apps;
    // Set before anything is awaited, so a cancel meanwhile holds.
    _cancelling = false;
    // The base, as its manifest says, comes first: its name is the app's.
    final base = job.apks.first;
    final app = await _safely(() => files.readApp(base), null);
    final name = app?.label ?? p.basenameWithoutExtension(base);
    final fingerprint = AppFingerprint(
      app: app,
      stamps: [for (final apk in job.apks) await _stampOf(apk)],
    );
    if (job.expected case final expected?
        when !expected.matches(
          fingerprint,
        )) {
      _fail(
        job,
        row,
        AppFailed(
          app: name,
          failure: .other,
          code: 'FILE_CHANGED',
          apks: job.apks,
          files: files,
          stageId: job.stageId,
          device: job.device,
          fingerprint: fingerprint,
        ),
      );
      return;
    }

    final packageName = app?.packageName;
    final updated = switch (packageName) {
      final packageName? => await _safely(
        () => files.isInstalled(packageName),
        false,
      ),
      null => false,
    };

    _showFor(
      job,
      AppCopying(app: name, fraction: 0, index: index, total: total),
    );
    switch (await _mayWrite(job)) {
      case .write:
        break;
      case .quiet:
        return;
      case .refused:
        _fail(
          job,
          row,
          AppFailed(
            app: name,
            // Ferret didn't ask Android: there is nothing it said.
            failure: .other,
            apks: job.apks,
            files: files,
            stageId: job.stageId,
            device: job.device,
            fingerprint: fingerprint,
            retried: job.allowDowngrade,
          ),
        );
        return;
    }

    try {
      final result = await files.install(
        job.apks,
        allowDowngrade: job.allowDowngrade,
        onProgress: (sent, size) => _progressFor(
          job,
          AppCopying(
            app: name,
            fraction: _fraction(sent, size),
            index: index,
            total: total,
          ),
        ),
        isCancelled: () => _cancelling,
        onInstalling: () => _installing(job, name, index, total),
      );
      _slowTimer?.cancel();
      if (result.succeeded) {
        row.installed++;
        final canOpen = switch (packageName) {
          final packageName? => await _safely(
            () => files.canOpen(packageName),
            false,
          ),
          null => false,
        };
        _showFor(
          job,
          AppInstalled(
            app: name,
            packageName: packageName,
            files: files,
            device: job.device,
            updated: updated,
            canOpen: canOpen,
          ),
        );
        return;
      }

      _fail(
        job,
        row,
        AppFailed(
          app: name,
          failure: result.failure ?? .other,
          code: result.code,
          apks: job.apks,
          files: files,
          stageId: job.stageId,
          device: job.device,
          fingerprint: fingerprint,
          retried: job.allowDowngrade,
        ),
      );
    } on CopyCancelled {
      _slowTimer?.cancel();
      _clearFor(job);
    } on Object catch (error) {
      _slowTimer?.cancel();
      printWarning('Installing an app over adb failed', error.runtimeType);
      _fail(
        job,
        row,
        AppFailed(
          app: name,
          failure: .other,
          code: '$error',
          apks: job.apks,
          files: files,
          stageId: job.stageId,
          device: job.device,
          fingerprint: fingerprint,
          retried: job.allowDowngrade,
        ),
      );
    }
  }

  void _fail(DropJob job, _Row row, AppFailed failed) {
    row.failed.add(failed);
    _showFor(job, failed);
  }

  void _installing(DropJob job, String app, int index, int total) {
    _showFor(job, AppInstalling(app: app, index: index, total: total));
    _slowTimer?.cancel();
    _slowTimer = Timer(slowAfter, () {
      if (_notice
          case AppInstalling(
            app: final shown,
            index: final shownIndex,
          )
          when shown == app && shownIndex == index) {
        _showFor(
          job,
          AppInstalling(app: app, index: index, total: total, slow: true),
        );
      }
    });
  }

  /// Copies each file on its own: one that fails, such as one gone since
  /// the drop, leaves the rest to go, and the line says both. A cancel
  /// stops them all.
  Future<void> _copy(CopyJob job) async {
    final files = job.files;
    final first = p.basename(job.paths.first);
    final count = job.paths.length;
    final saved = <String>[];
    final failed = <String>[];
    final sizes = <String, int>{};
    // Set before anything is awaited, so a stop while sizing holds.
    _cancelling = false;
    for (final path in job.paths) {
      try {
        sizes[path] = await _sizeOf(path);
      } on Object catch (error) {
        printWarning('A dropped file can\'t be read', error.runtimeType);
        failed.add(p.basename(path));
      }
    }
    final total = sizes.values.fold(0, (sum, size) => sum + size);

    _showFor(job, FilesCopying(name: first, count: count, fraction: 0));
    var before = 0;
    final waiting = sizes.keys.toList();
    for (final MapEntry(key: path, value: size) in sizes.entries) {
      final done = before;
      final may = await _mayWrite(job);
      if (may == .quiet) {
        return;
      }

      if (may == .refused) {
        // Another phone now: this file and the rest stay here, what went
        // already is still said.
        failed.addAll([
          for (final left in waiting.skip(waiting.indexOf(path)))
            p.basename(left),
        ]);
        break;
      }

      try {
        saved.add(
          await files.copyToDownloads(
            path,
            onProgress: (sent, _) => _progressFor(
              job,
              FilesCopying(
                name: first,
                count: count,
                fraction: _fraction(done + sent, total),
              ),
            ),
            isCancelled: () => _cancelling,
          ),
        );
      } on CopyCancelled {
        _clearFor(job);
        return;
      } on Object catch (error) {
        printWarning('Copying a file over adb failed', error.runtimeType);
        failed.add(p.basename(path));
      }
      before += size;
    }

    final copied = switch ((job.bundle, saved)) {
      (true, [final name]) => BundleCopied(
        name: name,
        extension: p.extension(name).replaceFirst('.', ''),
      ),
      (_, [final name, ...]) => FilesCopied(name: name, count: saved.length),
      _ => null,
    };
    if (failed.isEmpty) {
      if (copied != null) {
        _showFor(job, copied);
      }

      return;
    }

    _showFor(job, FilesFailed(name: failed.first, count: failed.length));
    if (copied != null && job.stageId == _noticeStage) {
      _waiting.addFirst((copied, job.stageId));
    }
  }

  Future<bool> _sendWithDrop(
    List<String> paths,
    (String, int) ticket, {
    required bool android,
  }) async {
    final send = sendWithDrop;
    final deviceId = _deviceId();
    if (send == null || deviceId == null) {
      return false;
    }

    final stageId = ticket.$1;
    final apks = [
      for (final path in paths)
        if (p.extension(path).toLowerCase() == '.apk') p.basename(path),
    ];
    final name = switch (apks) {
      [final apk, ...] => apk,
      _ => p.basename(paths.first),
    };
    final count = paths.length;
    _show(
      FilesCopying(name: name, count: count, fraction: 0, overAdb: false),
      stageId: stageId,
    );

    // Locked since it was dropped: nothing goes out.
    if (!_holds(ticket)) {
      return false;
    }

    final run = ++_sendRun;
    unawaited(_sending?.cancel());
    _sending = null;
    _sendStage = stageId;
    final FilesSend? sending;
    try {
      sending = await send(paths, deviceId);
    } on Object catch (error) {
      printWarning('Sending with Drop failed', error.runtimeType);
      if (run == _sendRun && !_disposed) {
        _show(
          FilesFailed(name: name, count: count),
          stageId: stageId,
        );
      }

      return true;
    }

    if (run != _sendRun || _disposed) {
      // Another send, or leaving, came meanwhile: this one is let go.
      unawaited(sending?.progress.listen(null).cancel());
      return true;
    }

    if (sending == null) {
      _show(
        FilesFailed(name: name, count: count),
        stageId: stageId,
      );
      return true;
    }

    void failed(Object error) {
      printWarning('Sending with Drop failed', error.runtimeType);
      _show(
        FilesFailed(name: name, count: count),
        stageId: stageId,
      );
    }

    _sending = sending.progress.listen(
      (event) => switch (event) {
        FilesSending(:final fraction) => _progress(
          FilesCopying(
            name: name,
            count: count,
            fraction: fraction,
            overAdb: false,
          ),
          stageId: stageId,
        ),
        FilesSent(:final names) => _sent(
          names ?? [for (final path in paths) p.basename(path)],
          stageId: stageId,
          android: android,
        ),
        FilesSendFailed() => _show(
          FilesFailed(name: name, count: count),
          stageId: stageId,
        ),
        FilesSendCancelled() => _sendCancelled(stageId),
      },
      onError: failed,
    );
    return true;
  }

  /// Stopped in Activity: its line goes, and what waited behind it shows.
  void _sendCancelled(String stageId) {
    if (_noticeStage != stageId || _notice is! FilesCopying) {
      return;
    }

    _showNext();
  }

  /// Says what arrived, as Drop says it: on an Android, an app among it
  /// wasn't installed, which gets a line of its own after.
  void _sent(
    List<String> names, {
    required String stageId,
    required bool android,
  }) {
    final apk = names
        .where((name) => p.extension(name).toLowerCase() == '.apk')
        .firstOrNull;
    final sent = switch (names) {
      [final only] => FilesSentWithDrop(
        name: only,
        count: 1,
        app: android && apk != null,
      ),
      _ => FilesSentWithDrop(
        name: names.firstOrNull ?? '',
        count: names.length,
      ),
    };
    _show(sent, stageId: stageId);
    if ((android, apk, names.length > 1) case (true, final apk?, true)) {
      _waiting.add((
        FilesSentWithDrop(name: apk, count: 1, app: true),
        stageId,
      ));
    }
  }

  /// The next failure while going through them, else the next line that
  /// waited, else nothing.
  void _showNext() {
    if (_reviewing.isNotEmpty) {
      final next = _reviewing.removeFirst();
      _show(next, stageId: next.stageId ?? _noticeStage);
      return;
    }

    if (_waiting.isNotEmpty) {
      final (next, stageId) = _waiting.removeFirst();
      _show(next, stageId: stageId);
      return;
    }

    _clear();
  }

  /// [notice] from [job], said only while the stage it was dropped on is
  /// the one shown. A line that is done waits behind a failure showing
  /// for the same stage rather than hiding it; a summary with Show may
  /// take its place, since Show brings the failures back.
  void _showFor(DropJob job, FilesNotice notice) {
    if (!_speaksFor(job)) {
      return;
    }

    _showOn(job.stageId, notice);
  }

  /// [notice] for [stageId], with a held line kept: one that is done
  /// waits behind it, anything else parks it until after.
  void _showOn(String stageId, FilesNotice notice) {
    final heldShows = _isHeld(_notice) && _noticeStage == stageId;
    if (heldShows && notice is AppsInstalled) {
      _show(notice, stageId: stageId);
      return;
    }

    if (heldShows && notice is! AppFailed && _isDone(notice)) {
      _waiting.add((notice, stageId));
      return;
    }

    // Something going on, with its Cancel, or another failure, comes
    // first: the held line waits and comes back after.
    if (heldShows) {
      _parkHeld();
    }

    _show(notice, stageId: stageId);
  }

  void _clearFor(DropJob job) {
    if (job.stageId != _noticeStage || !_speaksFor(job)) {
      return;
    }

    _showNext();
  }

  /// Whether [job] may write to its device now, right before it does: not
  /// locked, its stage still the one on screen, and the device still the
  /// one it was dropped on. When the device is another, the line says the
  /// files couldn't go; otherwise the line goes quietly.
  Future<_May> _mayWrite(DropJob job) async {
    if (_disposed || _locked || !_speaksFor(job)) {
      _clearFor(job);
      return .quiet;
    }

    final expected = job.device;
    final now = await _safely(job.files.identity, null);
    if (_disposed || _locked || !_speaksFor(job)) {
      _clearFor(job);
      return .quiet;
    }

    if (expected == null || now != expected) {
      printWarning('A dropped file\'s device changed');
      return .refused;
    }

    return .write;
  }

  /// Whether [job]'s stage is the one on screen, opened the same time it
  /// was dropped there.
  bool _speaksFor(DropJob job) =>
      job.stageId == _stageId() &&
      job.generation == (_generations[job.stageId] ?? 0);

  /// The held line on show goes to the front of the line of waiting ones.
  void _parkHeld() {
    final notice = _notice;
    final stageId = _noticeStage;
    if (notice == null || stageId == null) {
      return;
    }

    _waiting.addFirst((notice, stageId));
    _notice = null;
    _shownPercent = null;
  }

  void _progressFor(DropJob job, FilesNotice notice) {
    if (!_speaksFor(job)) {
      return;
    }

    if (_isHeld(_notice)) {
      _parkHeld();
    }

    _progress(notice, stageId: job.stageId);
  }

  /// A line about progress, said again only when its whole percent moved.
  void _progress(FilesNotice notice, {required String stageId}) {
    final percent = _percentOf(notice);
    if (percent != null && percent == _shownPercent) {
      return;
    }

    _show(notice, stageId: stageId);
  }

  void _show(FilesNotice notice, {required String? stageId}) {
    if (_disposed) {
      return;
    }

    _noticeTimer?.cancel();
    _noticeTimer = null;
    _notice = notice;
    _noticeStage = stageId;
    _shownPercent = _percentOf(notice);
    if (!notice.stays) {
      _noticeTimer = Timer(noticeTime, _showNext);
    }

    _notify();
  }

  void _clear() {
    _noticeTimer?.cancel();
    _noticeTimer = null;
    if (_notice == null) {
      return;
    }

    _notice = null;
    _noticeStage = null;
    _shownPercent = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  static int? _percentOf(FilesNotice notice) => switch (notice) {
    FilesCopying(:final fraction) ||
    AppCopying(:final fraction) => (fraction * 100).floor(),
    _ => null,
  };

  /// A line that something after it mustn't hide: a failure, with what to
  /// do about it, or an app that went in, with Open.
  static bool _isHeld(FilesNotice? notice) => switch (notice) {
    AppFailed() || FailureDetails() => true,
    AppInstalled(canOpen: true) => true,
    _ => false,
  };

  /// A line that says how something ended, rather than how it is going.
  static bool _isDone(FilesNotice notice) => switch (notice) {
    FilesCopying() || AppCopying() || AppInstalling() => false,
    _ => true,
  };

  static double _fraction(int sent, int total) => switch (total) {
    <= 0 => 1,
    _ => (sent / total).clamp(0, 1),
  };

  static String _nameOfJob(DropJob job) => switch (job) {
    InstallJob(:final apks) => p.basename(apks.first),
    CopyJob(:final paths) => p.basename(paths.first),
  };

  static Future<T> _safely<T>(Future<T> Function() ask, T fallback) async {
    try {
      return await ask();
    } on Object catch (error) {
      printWarning('Asking the device about an app failed', error.runtimeType);
      return fallback;
    }
  }

  static Future<int> _fileSize(String path) => File(path).length();

  static Future<String> _fileStamp(String path) async {
    final stat = await FileStat.stat(path);
    return '${stat.size}:${stat.modified.microsecondsSinceEpoch}';
  }

  static Future<List<String>> _openFiles() async {
    final files = await openFiles();
    return [for (final file in files) file.path];
  }
}

/// What [StageDropsViewModel._mayWrite] found, right before a write.
enum _May {
  write,

  /// Locked, or its stage closed: nothing more is said.
  quiet,

  /// The device isn't the one it was dropped on, or won't say.
  refused,
}

/// The apps of one row of drops on one stage: how many, which one is
/// going, and how they went. A row belongs to its stage, so a late answer
/// never counts toward the next one.
class _Row {
  _Row(this.stageId);

  final String stageId;
  int apps = 0;
  int index = 0;
  int installed = 0;
  final List<AppFailed> failed = [];

  /// Started by Try anyway: its failures join the ones still there.
  bool retry = false;

  /// Its stage closed: what it still does is said nowhere.
  bool left = false;
}
