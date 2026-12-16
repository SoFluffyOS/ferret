import 'dart:io';

import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb.dart';
import 'package:ferret_mirror_scrcpy/src/files/apk_reader.dart';
import 'package:ferret_mirror_scrcpy/src/files/download_name.dart';
import 'package:ferret_mirror_scrcpy/src/files/pm_output.dart';
import 'package:ferret_mirror_scrcpy/src/files/shell_quote.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:path/path.dart' as p;

/// Files and apps put on the device [serial] over adb: files into its
/// Download folder, apps copied to a temporary folder first, so the copy
/// can be followed and cancelled, then installed by its package manager.
class AdbDeviceFiles implements DeviceFiles {
  AdbDeviceFiles({
    required Future<AdbBridge?> Function() adb,
    required this.serial,
    DateTime Function()? clock,
  }) : _adb = adb,
       _clock = clock ?? DateTime.now;

  /// The folder every Android has for downloads, as the shell sees it.
  static const String downloads = '/sdcard/Download';

  /// Where apps wait to be installed: the shell may write there, and the
  /// package manager may read.
  static const String staging = '/data/local/tmp';

  /// Replace what is there, allow test builds, for the person using the
  /// device now (not a work profile). Permissions are left to ask.
  static const List<String> installOptions = ['-r', '-t', '--user', 'current'];

  static const String _downgrade = '-d';
  static const String _moved = 'FERRET_MOVED';
  static const String _failed = 'FERRET_FAILED';
  static const String _pending = 'FERRET_PENDING';
  static const String _taken = 'FERRET_TAKEN';
  static const int _publishAttempts = 20;

  /// What `am start` and `monkey` say when they open nothing: a line that
  /// starts with an error or an exception, never a name inside the
  /// `Starting: Intent { … }` line of one that worked.
  static final RegExp _refused = RegExp(
    r'^(?:Error|\S*Exception\b)|No activities found|monkey aborted',
    multiLine: true,
  );

  /// How long an install may take, such as a big app on a slow phone, or
  /// one that waits for its owner to answer a question.
  static const Duration installTimeout = Duration(minutes: 10);
  static const String _launcher = 'android.intent.category.LAUNCHER';

  final String serial;
  final Future<AdbBridge?> Function() _adb;
  final DateTime Function() _clock;

  @override
  Future<AppPackage?> readApp(String path) => ApkReader.read(path);

  @override
  Future<String> copyToDownloads(
    String path, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    final adb = await _bridge();
    final stamp = _clock().millisecondsSinceEpoch;
    final partial = '$downloads/.ferret-$stamp.part';

    // Under a name nobody uses first, then moved into place without
    // replacing anything, so a file that turns up meanwhile is kept.
    // Whatever stops it, the hidden copy goes too.
    try {
      await adb.push(
        serial,
        File(path),
        partial,
        onProgress: onProgress,
        isCancelled: isCancelled,
      );
      final name = await _publish(adb, partial, p.basename(path));
      await _scan(adb, '$downloads/$name');
      return name;
    } on _OutcomeUnknown catch (unknown) {
      throw unknown.cause;
    } on Object {
      await _remove(adb, [partial]);
      rethrow;
    }
  }

  /// Moves [partial] to the first free name like [wanted] in Downloads.
  /// The name is claimed first with an empty file the shell creates only
  /// when nothing, not even a folder, is there (`set -C`), then the copy
  /// takes the claim's place. A name someone took meanwhile is left as it
  /// is, and the next number is tried.
  Future<String> _publish(
    AdbBridge adb,
    String partial,
    String wanted,
  ) async {
    final taken = await _namesInDownloads(adb);
    for (var attempt = 0; attempt < _publishAttempts; attempt++) {
      final name = DownloadName.free(wanted, taken);
      final answer = await _claimAndMove(
        adb,
        partial,
        '$downloads/$name',
        claim: 'ferret-claim-${p.basename(partial)}-$attempt',
      );
      if (answer.contains(_moved)) {
        return name;
      }

      if (!answer.contains(_taken)) {
        throw AdbException('Publishing gave no answer: ${_categoryOf(answer)}');
      }

      taken.add(name);
    }

    throw const AdbException('No free name in Downloads');
  }

  /// The claim and the move in one go. When the answer is lost on the
  /// way back, the device is asked where the copy is now, so a copy that
  /// arrived is never sent again under another name.
  ///
  /// The claim holds [claim], so only a file with exactly that in it is
  /// ever taken back: never one someone else put there meanwhile.
  Future<String> _claimAndMove(
    AdbBridge adb,
    String partial,
    String target, {
    required String claim,
  }) async {
    final from = ShellQuote.quote(partial);
    final to = ShellQuote.quote(target);
    final ours = '[ "\$(cat $to 2>/dev/null)" = ${ShellQuote.quote(claim)} ]';
    try {
      return await _run(
        adb,
        'if (set -C; printf %s ${ShellQuote.quote(claim)} > $to) '
        '2>/dev/null; then '
        'if mv -f $from $to; then echo $_moved; '
        'else if $ours; then rm -f $to; fi; echo $_failed; fi; '
        'else echo $_taken; fi',
      );
    } on AdbException catch (lost) {
      final String where;
      try {
        // Still waiting to move: Ferret's claim goes, so nothing is left
        // under the name.
        where = await _run(
          adb,
          'if [ -e $from ]; then '
          'if $ours; then rm -f $to; fi; '
          'echo $_pending; '
          'elif [ -f $to ]; then echo $_moved; fi',
        );
      } on Object {
        throw _OutcomeUnknown(lost);
      }

      if (where.contains(_moved)) {
        return _moved;
      }

      rethrow;
    }
  }

  /// Every name in Downloads, as it is: only the carriage returns adb's
  /// terminal adds are taken off, so names with spaces stay whole.
  Future<Set<String>> _namesInDownloads(AdbBridge adb) async {
    // Through a pipe, not the terminal adb's server gives `shell:`, where
    // ls would escape names in other languages.
    final listing = await _run(
      adb,
      'ls -1a ${ShellQuote.quote(downloads)} | cat',
    );
    return {
      for (final line in listing.split('\n'))
        if (line.replaceAll('\r', '') case final name when name.isNotEmpty)
          name,
    };
  }

  /// The serial the phone itself keeps, not the address adb reaches it
  /// by, which a Wireless debugging address shares with whoever has it
  /// next.
  @override
  Future<String?> identity() async {
    final adb = await _bridge();
    final serial = (await _run(adb, 'getprop ro.serialno')).trim();
    return switch (serial) {
      '' => null,
      _ => serial,
    };
  }

  @override
  Future<bool> isInstalled(String packageName) async {
    final adb = await _bridge();
    final output = await _run(
      adb,
      'pm path --user current ${ShellQuote.quote(packageName)}',
    );
    return output.contains('package:');
  }

  @override
  Future<InstallResult> install(
    List<String> apks, {
    bool allowDowngrade = false,
    CopyProgress? onProgress,
    bool Function()? isCancelled,
    void Function()? onInstalling,
  }) async {
    if (apks.isEmpty) {
      return const InstallResult.failed(.other, code: 'NO_FILES');
    }

    final adb = await _bridge();
    final files = [for (final apk in apks) File(apk)];
    final sizes = [for (final file in files) await file.length()];
    final total = sizes.fold(0, (sum, size) => sum + size);
    final stamp = _clock().millisecondsSinceEpoch;
    final staged = [
      for (var index = 0; index < files.length; index++)
        '$staging/ferret-$stamp-$index.apk',
    ];
    final options = [...installOptions, if (allowDowngrade) _downgrade];

    try {
      var before = 0;
      for (var index = 0; index < files.length; index++) {
        final done = before;
        await _push(
          adb,
          files[index],
          staged[index],
          onProgress: (sent, _) => onProgress?.call(done + sent, total),
          isCancelled: isCancelled,
        );
        before += sizes[index];
      }
      if (isCancelled?.call() ?? false) {
        throw const CopyCancelled();
      }

      onInstalling?.call();
      if (staged case [final only]) {
        final output = await _run(
          adb,
          'pm install ${options.join(' ')} ${ShellQuote.quote(only)}',
          timeout: installTimeout,
        );
        return PmOutput.resultOf(output);
      }

      return await _installSplits(adb, staged, sizes, options, total);
    } finally {
      await _remove(adb, staged);
    }
  }

  @override
  Future<bool> canOpen(String packageName) async {
    final adb = await _bridge();
    return await _launcherOf(adb, packageName) != null;
  }

  @override
  Future<void> open(String packageName) async {
    final adb = await _bridge();
    final activity = await _launcherOf(adb, packageName);
    final answer = switch (activity) {
      final activity? => await _run(
        adb,
        'am start -n ${ShellQuote.quote(activity)}',
      ),
      null => await _run(
        adb,
        'monkey -p ${ShellQuote.quote(packageName)} -c $_launcher 1',
      ),
    };
    // No answer at all doesn't say it opened.
    if (answer.trim().isEmpty || _refused.hasMatch(answer)) {
      throw const AdbException('The device didn\'t open the app');
    }
  }

  /// One session for a base and its splits, so they go in together or
  /// not at all. A session that isn't committed is let go, whatever
  /// stopped it.
  Future<InstallResult> _installSplits(
    AdbBridge adb,
    List<String> staged,
    List<int> sizes,
    List<String> options,
    int total,
  ) async {
    final created = await _run(
      adb,
      'pm install-create ${options.join(' ')} -S $total',
    );
    final session = PmOutput.sessionOf(created);
    if (session == null) {
      return PmOutput.failureOf(created, fallback: 'INSTALL_CREATE_FAILED');
    }

    var committed = false;
    try {
      for (var index = 0; index < staged.length; index++) {
        final written = await _run(
          adb,
          'pm install-write -S ${sizes[index]} $session split$index.apk '
          '${ShellQuote.quote(staged[index])}',
          timeout: installTimeout,
        );
        if (!PmOutput.wrote(written)) {
          return PmOutput.failureOf(written, fallback: 'INSTALL_WRITE_FAILED');
        }
      }

      final result = PmOutput.resultOf(
        await _run(
          adb,
          'pm install-commit $session',
          timeout: installTimeout,
        ),
      );
      committed = result.succeeded;
      return result;
    } finally {
      if (!committed) {
        await _abandon(adb, session);
      }
    }
  }

  Future<void> _abandon(AdbBridge adb, int session) async {
    try {
      await _run(adb, 'pm install-abandon $session');
    } on Object catch (error) {
      printWarning('Couldn\'t let an install session go', error.runtimeType);
    }
  }

  /// The activity the launcher opens for [packageName], such as
  /// `com.example/.MainActivity`.
  Future<String?> _launcherOf(AdbBridge adb, String packageName) async {
    final output = await _run(
      adb,
      'cmd package resolve-activity --brief '
      '-a android.intent.action.MAIN -c $_launcher '
      '${ShellQuote.quote(packageName)}',
    );
    final last = output.trim().split('\n').last.trim();
    if (!last.startsWith('$packageName/')) {
      return null;
    }

    return last;
  }

  Future<void> _push(
    AdbBridge adb,
    File file,
    String devicePath, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    try {
      await adb.push(
        serial,
        file,
        devicePath,
        onProgress: onProgress,
        isCancelled: isCancelled,
      );
    } on CopyCancelled {
      await _remove(adb, [devicePath]);
      rethrow;
    }
  }

  /// Tells the device's media store about the file, so it shows in Files
  /// and Gallery at once.
  Future<void> _scan(AdbBridge adb, String devicePath) async {
    final uri = Uri.file(devicePath).toString();
    try {
      await _run(
        adb,
        'am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE '
        '-d ${ShellQuote.quote(uri)}',
      );
    } on AdbException catch (error) {
      printWarning(
        'The device didn\'t look at a copied file',
        error.runtimeType,
      );
    }
  }

  Future<void> _remove(AdbBridge adb, List<String> devicePaths) async {
    final quoted = devicePaths.map(ShellQuote.quote).join(' ');
    try {
      await _run(adb, 'rm -f $quoted');
    } on AdbException catch (error) {
      printWarning('Couldn\'t clear a copy on the device', error.runtimeType);
    }
  }

  /// Runs [command] in the device's shell, with what it says on either
  /// stream, whatever it exits with: the package manager says how it went
  /// in words.
  Future<String> _run(AdbBridge adb, String command, {Duration? timeout}) =>
      adb.shell(serial, ['$command 2>&1 || true'], timeout: timeout);

  /// What went wrong, without what the device printed, which may name a
  /// file.
  static String _categoryOf(String answer) => switch (answer.trim()) {
    '' => 'nothing',
    _ => 'unexpected output',
  };

  Future<AdbBridge> _bridge() async {
    final adb = await _adb();
    if (adb == null) {
      throw const AdbException('adb is not here any more');
    }

    return adb;
  }
}

/// The copy may or may not be in Downloads: the device stopped answering
/// right as it was moved there, and then couldn't say. Nothing is cleaned
/// up, since that could be the copy itself.
class _OutcomeUnknown implements Exception {
  const _OutcomeUnknown(this.cause);

  final Object cause;
}
