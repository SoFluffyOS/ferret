import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/files/binary_manifest.dart';
import 'package:ferret_mirror_scrcpy/src/files/resource_table.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads what an `.apk` on this computer is, from its manifest and its
/// resources, without unpacking the rest.
abstract final class ApkReader {
  static const String _manifest = 'AndroidManifest.xml';
  static const String _resources = 'resources.arsc';

  /// What the app at [path] is, or null when it isn't one this can read.
  static Future<AppPackage?> read(String path) async {
    final input = InputFileStream(path);
    try {
      final archive = ZipDecoder().decodeStream(input);
      final manifest = archive.findFile(_manifest)?.readBytes();
      if (manifest == null) {
        return null;
      }

      final table = archive.findFile(_resources)?.readBytes();
      final resources = switch (table) {
        final table? => _tableOf(table),
        null => null,
      };

      return BinaryManifest.read(manifest, resources: resources);
    } on Object catch (error) {
      printWarning('Could not read an app file', error);
      return null;
    } finally {
      await input.close();
    }
  }

  static ResourceTable? _tableOf(Uint8List bytes) {
    try {
      return ResourceTable.read(bytes);
    } on Object catch (error) {
      printWarning('Could not read an app\'s resources', error);
      return null;
    }
  }
}
