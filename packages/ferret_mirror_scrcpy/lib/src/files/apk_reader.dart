import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/files/binary_manifest.dart';
import 'package:ferret_mirror_scrcpy/src/files/resource_table.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads what an `.apk` on this computer is, from its manifest and, when
/// its name is a resource, its resource table, without unpacking the rest.
/// The phone can't say an app's name over adb, so this is the only way to
/// show "Installing Notes…" rather than a file name.
abstract final class ApkReader {
  static const String _manifest = 'AndroidManifest.xml';
  static const String _resources = 'resources.arsc';

  /// The most a manifest or a resource table may hold before the app is
  /// taken for one this can't read.
  static const int _manifestLimit = 4 * 1024 * 1024;
  static const int _resourcesLimit = 64 * 1024 * 1024;

  /// What the app at [path] is, or null when it isn't one this can read.
  /// It is read on an isolate of its own, so a big app never holds up the
  /// window.
  static Future<AppPackage?> read(String path) async {
    try {
      return await Isolate.run(() => readNow(path));
    } on Object catch (error) {
      printWarning('Could not read an app file', error.runtimeType);
      return null;
    }
  }

  /// [read], on this isolate.
  static AppPackage? readNow(String path) {
    final input = InputFileStream(path);
    try {
      final archive = ZipDecoder().decodeStream(input);
      final manifest = _bytesOf(archive.findFile(_manifest), _manifestLimit);
      if (manifest == null) {
        return null;
      }

      // Most Flutter apps name themselves in the manifest; others point
      // at a string resource, and only those need the resource table.
      final plain = BinaryManifest.read(manifest);
      if (plain == null || plain.label != null) {
        return plain;
      }

      final table = _bytesOf(archive.findFile(_resources), _resourcesLimit);
      if (table == null) {
        return plain;
      }

      return _withResources(manifest, table) ?? plain;
    } finally {
      input.closeSync();
    }
  }

  static Uint8List? _bytesOf(ArchiveFile? file, int limit) {
    if (file == null || file.size > limit) {
      return null;
    }

    return file.readBytes();
  }

  /// The app as its manifest says, with its name from [table]. Null when
  /// the table is damaged: what the manifest says still stands.
  static AppPackage? _withResources(Uint8List manifest, Uint8List table) {
    try {
      return BinaryManifest.read(
        manifest,
        resources: ResourceTable.read(table),
      );
    } on Object catch (error) {
      printWarning('Could not read an app\'s resources', error.runtimeType);
      return null;
    }
  }
}
