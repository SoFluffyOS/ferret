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
typedef SendWithDrop = Future<Stream<FilesSendProgress>?> Function(
  List<String> paths,
  String deviceId,
);

/// Files and apps dropped on a device's screen, or picked with Send file:
/// over adb, apps install and other files go to its Downloads, one after
/// another in the order they came; over Ferret's own connection they all
/// go with Drop. What happens shows in one line over the picture.
class StageDropsViewModel extends ChangeNotifier implements DropReceiver {
  StageDropsViewModel({
    required DropWay Function() way,
    required DeviceFiles? Function() files,
    required String? Function() deviceId,
    required String? Function() stageId,
    Future<List<String>> Function()? pickFiles,
    bool Function(String path)? isFolder,
    Future<int> Function(String path)? sizeOf,
    this.noticeTime = const Duration(seconds: 10),
    this.slowAfter = const Duration(seconds: 5),
  }) : _way = way,
       _files = files,
       _deviceId = deviceId,
       _stageId = stageId,
       _pickFiles = pickFiles ?? _openFiles,
       _isFolder = isFolder ?? FileSystemEntity.isDirectorySync,
       _sizeOf = sizeOf ?? _fileSize;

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

  /// Sends with Drop over Ferret's own connection. The app sets it once
  /// it runs; without it, only adb takes drops.
  SendWithDrop? sendWithDrop;

  final Queue<DropJob> _queue = Queue();
  DropJob? _current;
  bool _running = false;

  /// Which send with Drop is the latest: an answer for an older one, or
  /// one that comes after this is gone, is let go.
  int _sendRun = 0;
  bool _cancelling = false;
  bool _hovering = false;
  bool _disposed = false;

  /// The apps of the row going now: how many, which one is going, and how
  /// they went.
  int _appsInRow = 0;
  int _appIndex = 0;
  int _installedInRow = 0;
  final List<AppFailed> _failedInRow = [];

  /// The failures of the last row, and those still to show after Show.
  List<AppFailed> _lastFailures = const [];
  final Queue<AppFailed> _reviewing = Queue();

  FilesNotice? _notice;
  int? _shownPercent;
  Timer? _noticeTimer;
  Timer? _slowTimer;
  StreamSubscription<FilesSendProgress>? _sending;

  DropWay get way => _way();

  /// Something is dragged over the screen, and it would take it.
  bool get hovering => _hovering && way.takesDrops;

  /// The line about what was dropped, or null.
  FilesNotice? get notice => _notice;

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
    if (paths.isEmpty) {
      return false;
    }

    final way = this.way;
    return switch (way) {
      .adb => await _enqueue(paths),
      .ferretAndroid || .ferret => _sendWithDrop(
        paths,
        android: way == .ferretAndroid,
      ),
      .none => false,
    };
  }

  /// Text has nowhere to go on a screen.
  @override
  Future<bool> takeText(String text, {required bool isLink}) async => false;

  /// Asks for files, then sends them as if they were dropped: the way
  /// without a mouse.
  Future<void> pickAndSend() async {
    if (!way.takesDrops) {
      return;
    }

    final paths = await _pickFiles();
    await takeFiles(paths);
  }

  /// Stops the copy going now. An install that already started goes on.
  void cancelCopy() {
    _cancelling = true;
  }

  /// Installs [failed] again on the device it failed on, asking Android to
  /// let the older version replace the newer one.
  void installAnyway(AppFailed failed) {
    final files = failed.files;
    final stageId = failed.stageId;
    if (files == null || stageId == null) {
      return;
    }

    _failedInRow.remove(failed);
    _lastFailures = [
      for (final other in _lastFailures)
        if (!identical(other, failed)) other,
    ];
    _reviewing.remove(failed);
    _appsInRow++;
    _queue.addFirst(
      InstallJob(
        failed.apks,
        files: files,
        stageId: stageId,
        allowDowngrade: true,
      ),
    );
    unawaited(_runQueue());
  }

  /// Opens the app just installed, on the device it went to.
  Future<void> openApp(AppInstalled installed) async {
    dismiss();
    final packageName = installed.packageName;
    final files = installed.files;
    if (packageName == null || files == null) {
      return;
    }

    try {
      await files.open(packageName);
    } on Object catch (error) {
      printWarning('Opening an installed app failed', error.runtimeType);
    }
  }

  /// The stage [stageId] closed: what was dropped on it and still waits
  /// is let go, the copy going to it stops, and its line goes.
  void leave(String stageId) {
    _queue.removeWhere((job) => job.stageId == stageId);
    if (_current?.stageId == stageId) {
      _cancelling = true;
      _appsInRow = 0;
      _installedInRow = 0;
      _failedInRow.clear();
    }

    _sendRun++;
    unawaited(_sending?.cancel());
    _sending = null;
    _hovering = false;
    _clear();
  }

  /// What the device said about [failed], in its own words.
  void showDetails(AppFailed failed) {
    _show(FailureDetails(app: failed.app, code: failed.code ?? '—'));
  }

  /// Goes through the apps of the last row that didn't install, one at a
  /// time: closing one shows the next.
  void showFailures() {
    _reviewing
      ..clear()
      ..addAll(_lastFailures);
    _showNextFailure();
  }

  /// Closes the line. While going through failures, the next one shows.
  void dismiss() {
    if (_reviewing.isNotEmpty) {
      _showNextFailure();
      return;
    }

    _clear();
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

  /// Takes [paths] for the device on stage now: they go there, whatever
  /// shows by the time their turn comes.
  Future<bool> _enqueue(List<String> paths) async {
    final files = _files();
    final stageId = _stageId();
    if (files == null || stageId == null) {
      return false;
    }

    final dropped = DroppedFiles.of(paths, isFolder: _isFolder);
    final onlyFolders =
        dropped.apks.isEmpty &&
        dropped.bundles.isEmpty &&
        dropped.files.isEmpty;
    if (onlyFolders) {
      _show(const FoldersSkipped());
      return true;
    }

    final read = [
      for (final apk in dropped.apks)
        (apk, await _safely(() => files.readApp(apk), null)),
    ];
    for (final apks in DroppedFiles.appsOf(read)) {
      _queue.add(InstallJob(apks, files: files, stageId: stageId));
      _appsInRow++;
    }
    for (final bundle in dropped.bundles) {
      _queue.add(
        CopyJob([bundle], files: files, stageId: stageId, bundle: true),
      );
    }
    if (dropped.files.isNotEmpty) {
      _queue.add(CopyJob(dropped.files, files: files, stageId: stageId));
    }

    unawaited(_runQueue());
    return true;
  }

  Future<void> _runQueue() async {
    if (_running) {
      return;
    }

    _running = true;
    try {
      while (_queue.isNotEmpty && !_disposed) {
        final job = _queue.removeFirst();
        _current = job;
        // Each job ends on its own: one that fails leaves the rest to go.
        try {
          switch (job) {
            case InstallJob():
              await _install(job);
            case CopyJob():
              await _copy(job);
          }
        } on Object catch (error) {
          printWarning('A dropped file couldn\'t go', error.runtimeType);
          _show(FilesFailed(name: _nameOfJob(job), count: 1));
        }
      }
    } finally {
      _current = null;
      _running = false;
      _endRow();
    }
  }

  /// Several apps in a row end with how many went in.
  void _endRow() {
    final failed = _failedInRow.length;
    final several = _appsInRow > 1;
    final installed = _installedInRow;
    _lastFailures = List.of(_failedInRow);
    _appsInRow = 0;
    _appIndex = 0;
    _installedInRow = 0;
    _failedInRow.clear();
    if (!several || _disposed || installed + failed == 0) {
      return;
    }

    _show(AppsInstalled(installed: installed, failed: failed));
  }

  Future<void> _install(InstallJob job) async {
    final files = job.files;
    _appIndex++;
    final index = _appIndex;
    final total = _appsInRow;
    final base = job.apks.firstWhere(
      (apk) => p.basename(apk).toLowerCase() == 'base.apk',
      orElse: () => job.apks.first,
    );
    final app = await _safely(() => files.readApp(base), null);
    final name = app?.label ?? p.basenameWithoutExtension(base);
    final packageName = app?.packageName;
    final updated = switch (packageName) {
      final packageName? => await _safely(
        () => files.isInstalled(packageName),
        false,
      ),
      null => false,
    };

    _cancelling = false;
    _showFor(
      job,
      AppCopying(app: name, fraction: 0, index: index, total: total),
    );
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
        _installedInRow++;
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
            updated: updated,
            canOpen: canOpen,
          ),
        );
        return;
      }

      _fail(
        job,
        AppFailed(
          app: name,
          failure: result.failure ?? .other,
          code: result.code,
          apks: job.apks,
          files: files,
          stageId: job.stageId,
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
        AppFailed(
          app: name,
          failure: .other,
          code: '$error',
          apks: job.apks,
          files: files,
          stageId: job.stageId,
          retried: job.allowDowngrade,
        ),
      );
    }
  }

  void _fail(DropJob job, AppFailed failed) {
    _failedInRow.add(failed);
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

  Future<void> _copy(CopyJob job) async {
    final files = job.files;
    final first = p.basename(job.paths.first);
    final count = job.paths.length;
    final saved = <String>[];

    _cancelling = false;
    _showFor(job, FilesCopying(name: first, count: count, fraction: 0));
    try {
      // Measured here, so a file gone since the drop fails this job only.
      final sizes = [for (final path in job.paths) await _sizeOf(path)];
      final total = sizes.fold(0, (sum, size) => sum + size);
      var before = 0;
      for (final (index, path) in job.paths.indexed) {
        final done = before;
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
        before += sizes[index];
      }

      if (job.bundle) {
        _showFor(
          job,
          BundleCopied(
            name: saved.single,
            extension: p.extension(saved.single).replaceFirst('.', ''),
          ),
        );
        return;
      }

      _showFor(job, FilesCopied(name: saved.first, count: saved.length));
    } on CopyCancelled {
      _clearFor(job);
    } on Object catch (error) {
      printWarning('Copying files over adb failed', error.runtimeType);
      _showFor(job, FilesFailed(name: first, count: count));
    }
  }

  Future<bool> _sendWithDrop(
    List<String> paths, {
    required bool android,
  }) async {
    final send = sendWithDrop;
    final deviceId = _deviceId();
    if (send == null || deviceId == null) {
      return false;
    }

    final name = p.basename(paths.first);
    final count = paths.length;
    final hasApp = paths.any(_isApp);
    _show(
      FilesCopying(name: name, count: count, fraction: 0, overAdb: false),
    );

    final run = ++_sendRun;
    unawaited(_sending?.cancel());
    _sending = null;
    final progress = await send(paths, deviceId);
    if (run != _sendRun || _disposed) {
      // Another send, or leaving, came meanwhile: this one is let go.
      unawaited(progress?.listen(null).cancel());
      return true;
    }

    if (progress == null) {
      _show(FilesFailed(name: name, count: count));
      return true;
    }

    _sending = progress.listen(
      (event) => switch (event) {
        FilesSending(:final fraction) => _progress(
          FilesCopying(
            name: name,
            count: count,
            fraction: fraction,
            overAdb: false,
          ),
        ),
        FilesSent() => _show(
          FilesSentWithDrop(
            name: name,
            count: count,
            android: android,
            app: android && hasApp,
          ),
        ),
        FilesSendFailed() => _show(FilesFailed(name: name, count: count)),
      },
      onError: (Object error) {
        printWarning('Sending with Drop failed', error.runtimeType);
        _show(FilesFailed(name: name, count: count));
      },
    );
    return true;
  }

  void _showNextFailure() {
    if (_reviewing.isEmpty) {
      _clear();
      return;
    }

    _show(_reviewing.removeFirst());
  }

  /// [notice] from [job], said only while the stage it was dropped on is
  /// the one shown.
  void _showFor(DropJob job, FilesNotice notice) {
    if (job.stageId != _stageId()) {
      return;
    }

    _show(notice);
  }

  void _clearFor(DropJob job) {
    if (job.stageId != _stageId()) {
      return;
    }

    _clear();
  }

  void _progressFor(DropJob job, FilesNotice notice) {
    if (job.stageId != _stageId()) {
      return;
    }

    _progress(notice);
  }

  /// A line about progress, said again only when its whole percent moved.
  void _progress(FilesNotice notice) {
    final percent = switch (notice) {
      FilesCopying(:final fraction) ||
      AppCopying(:final fraction) => (fraction * 100).floor(),
      _ => null,
    };
    if (percent != null && percent == _shownPercent) {
      return;
    }

    _show(notice);
  }

  void _show(FilesNotice notice) {
    if (_disposed) {
      return;
    }

    _noticeTimer?.cancel();
    _noticeTimer = null;
    _notice = notice;
    _shownPercent = switch (notice) {
      FilesCopying(:final fraction) ||
      AppCopying(:final fraction) => (fraction * 100).floor(),
      _ => null,
    };
    if (!notice.stays) {
      _noticeTimer = Timer(noticeTime, _clear);
    }

    _notify();
  }

  void _clear() {
    _noticeTimer?.cancel();
    _noticeTimer = null;
    _reviewing.clear();
    if (_notice == null) {
      return;
    }

    _notice = null;
    _shownPercent = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  static double _fraction(int sent, int total) => switch (total) {
    <= 0 => 1,
    _ => (sent / total).clamp(0, 1),
  };

  static bool _isApp(String path) {
    final extension = p.extension(path).toLowerCase();
    return extension == '.apk' ||
        DroppedFiles.bundleExtensions.contains(extension);
  }

  static String _nameOfJob(DropJob job) => switch (job) {
    InstallJob(:final apks) => p.basename(apks.first),
    CopyJob(:final paths) => p.basename(paths.first),
  };

  static Future<T> _safely<T>(Future<T> Function() ask, T fallback) async {
    try {
      return await ask();
    } on Object catch (error) {
      printWarning('Asking the device about an app failed', error);
      return fallback;
    }
  }

  static Future<int> _fileSize(String path) => File(path).length();

  static Future<List<String>> _openFiles() async {
    final files = await openFiles();
    return [for (final file in files) file.path];
  }
}
