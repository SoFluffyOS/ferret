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
    Future<List<String>> Function()? pickFiles,
    bool Function(String path)? isFolder,
    Future<int> Function(String path)? sizeOf,
    this.noticeTime = const Duration(seconds: 10),
    this.slowAfter = const Duration(seconds: 5),
  }) : _way = way,
       _files = files,
       _deviceId = deviceId,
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
  final Future<List<String>> Function() _pickFiles;
  final bool Function(String path) _isFolder;
  final Future<int> Function(String path) _sizeOf;

  /// Sends with Drop over Ferret's own connection. The app sets it once
  /// it runs; without it, only adb takes drops.
  SendWithDrop? sendWithDrop;

  final Queue<DropJob> _queue = Queue();
  bool _running = false;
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
      .adb => _enqueue(paths),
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

  /// Installs [failed] again, letting the older version replace the newer
  /// one on the device.
  void installAnyway(AppFailed failed) {
    _failedInRow.remove(failed);
    _lastFailures = [
      for (final other in _lastFailures)
        if (!identical(other, failed)) other,
    ];
    _reviewing.remove(failed);
    _appsInRow++;
    _queue.addFirst(InstallJob(failed.apks, allowDowngrade: true));
    unawaited(_runQueue());
  }

  /// Opens the app just installed.
  Future<void> openApp(String packageName) async {
    dismiss();
    try {
      await _files()?.open(packageName);
    } on Object catch (error) {
      printWarning('Opening an installed app failed', error);
    }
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
    _noticeTimer?.cancel();
    _slowTimer?.cancel();
    unawaited(_sending?.cancel());
    super.dispose();
  }

  bool _enqueue(List<String> paths) {
    final dropped = DroppedFiles.of(paths, isFolder: _isFolder);
    final onlyFolders =
        dropped.apps.isEmpty &&
        dropped.bundles.isEmpty &&
        dropped.files.isEmpty;
    if (onlyFolders) {
      _show(const FoldersSkipped());
      return true;
    }

    for (final apks in dropped.apps) {
      _queue.add(InstallJob(apks));
      _appsInRow++;
    }
    for (final bundle in dropped.bundles) {
      _queue.add(CopyJob([bundle], bundle: true));
    }
    if (dropped.files.isNotEmpty) {
      _queue.add(CopyJob(dropped.files));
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
        final files = _files();
        if (files == null) {
          _queue.clear();
          _show(FilesFailed(name: _nameOfJob(job), count: 1));
          break;
        }

        switch (job) {
          case InstallJob():
            await _install(files, job);
          case CopyJob():
            await _copy(files, job);
        }
      }
    } finally {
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

  Future<void> _install(DeviceFiles files, InstallJob job) async {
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
    _show(AppCopying(app: name, fraction: 0, index: index, total: total));
    try {
      final result = await files.install(
        job.apks,
        allowDowngrade: job.allowDowngrade,
        onProgress: (sent, size) => _progress(
          AppCopying(
            app: name,
            fraction: _fraction(sent, size),
            index: index,
            total: total,
          ),
        ),
        isCancelled: () => _cancelling,
        onInstalling: () => _installing(name, index, total),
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
        _show(
          AppInstalled(
            app: name,
            packageName: packageName,
            updated: updated,
            canOpen: canOpen,
          ),
        );
        return;
      }

      _fail(
        AppFailed(
          app: name,
          failure: result.failure ?? .other,
          code: result.code,
          apks: job.apks,
          retried: job.allowDowngrade,
        ),
      );
    } on CopyCancelled {
      _slowTimer?.cancel();
      _clear();
    } on Object catch (error) {
      _slowTimer?.cancel();
      printWarning('Installing an app over adb failed', error);
      _fail(
        AppFailed(
          app: name,
          failure: .other,
          code: '$error',
          apks: job.apks,
          retried: job.allowDowngrade,
        ),
      );
    }
  }

  void _fail(AppFailed failed) {
    _failedInRow.add(failed);
    _show(failed);
  }

  void _installing(String app, int index, int total) {
    _show(AppInstalling(app: app, index: index, total: total));
    _slowTimer?.cancel();
    _slowTimer = Timer(slowAfter, () {
      if (_notice
          case AppInstalling(
            app: final shown,
            index: final shownIndex,
          )
          when shown == app && shownIndex == index) {
        _show(AppInstalling(app: app, index: index, total: total, slow: true));
      }
    });
  }

  Future<void> _copy(DeviceFiles files, CopyJob job) async {
    final first = p.basename(job.paths.first);
    final count = job.paths.length;
    final sizes = [for (final path in job.paths) await _sizeOf(path)];
    final total = sizes.fold(0, (sum, size) => sum + size);
    final saved = <String>[];

    _cancelling = false;
    _show(FilesCopying(name: first, count: count, fraction: 0));
    try {
      var before = 0;
      for (final (index, path) in job.paths.indexed) {
        final done = before;
        saved.add(
          await files.copyToDownloads(
            path,
            onProgress: (sent, _) => _progress(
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
        _show(
          BundleCopied(
            name: saved.single,
            extension: p.extension(saved.single).replaceFirst('.', ''),
          ),
        );
        return;
      }

      _show(FilesCopied(name: saved.first, count: saved.length));
    } on CopyCancelled {
      _clear();
    } on Object catch (error) {
      printWarning('Copying files over adb failed', error);
      _show(FilesFailed(name: first, count: count));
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

    final progress = await send(paths, deviceId);
    if (progress == null) {
      _show(FilesFailed(name: name, count: count));
      return true;
    }

    await _sending?.cancel();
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
