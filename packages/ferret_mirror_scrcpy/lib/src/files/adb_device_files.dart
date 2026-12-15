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

    // Through a pipe, not the terminal adb's server gives `shell:`, where
    // ls would escape names in other languages.
    final listing = await _run(
      adb,
      'ls -1a ${ShellQuote.quote(downloads)} | cat',
    );
    final taken = listing.split('\n').map((line) => line.trim()).toSet();
    final name = DownloadName.free(p.basename(path), taken);
    final devicePath = '$downloads/$name';

    await _push(
      adb,
      File(path),
      devicePath,
      onProgress: onProgress,
      isCancelled: isCancelled,
    );
    await _scan(adb, devicePath);
    return name;
  }

  @override
  Future<bool> isInstalled(String packageName) async {
    final adb = await _bridge();
    final output = await _run(adb, 'pm path ${ShellQuote.quote(packageName)}');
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
      onInstalling?.call();

      if (staged case [final only]) {
        final output = await _run(
          adb,
          'pm install ${options.join(' ')} ${ShellQuote.quote(only)}',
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
    if (activity == null) {
      await _run(
        adb,
        'monkey -p ${ShellQuote.quote(packageName)} -c $_launcher 1',
      );
      return;
    }

    await _run(adb, 'am start -n ${ShellQuote.quote(activity)}');
  }

  /// One session for a base and its splits, so they go in together or
  /// not at all.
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
      return PmOutput.resultOf(created);
    }

    for (var index = 0; index < staged.length; index++) {
      final written = await _run(
        adb,
        'pm install-write -S ${sizes[index]} $session split$index.apk '
        '${ShellQuote.quote(staged[index])}',
      );
      if (!written.contains('Success')) {
        await _run(adb, 'pm install-abandon $session');
        return PmOutput.resultOf(written);
      }
    }

    return PmOutput.resultOf(await _run(adb, 'pm install-commit $session'));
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
      printWarning('The device didn\'t look at a copied file', error);
    }
  }

  Future<void> _remove(AdbBridge adb, List<String> devicePaths) async {
    final quoted = devicePaths.map(ShellQuote.quote).join(' ');
    try {
      await _run(adb, 'rm -f $quoted');
    } on AdbException catch (error) {
      printWarning('Couldn\'t clear a copy on the device', error);
    }
  }

  /// Runs [command] in the device's shell, with what it says on either
  /// stream, whatever it exits with: the package manager says how it went
  /// in words.
  Future<String> _run(AdbBridge adb, String command) =>
      adb.shell(serial, ['$command 2>&1 || true']);

  Future<AdbBridge> _bridge() async {
    final adb = await _adb();
    if (adb == null) {
      throw const AdbException('adb is not here any more');
    }

    return adb;
  }
}
