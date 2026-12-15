import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Something dropped on a device's screen, waiting its turn to go there
/// over adb. It keeps the device it was dropped on, whatever shows later.
sealed class DropJob {
  const DropJob({required this.files, required this.stageId});

  /// The device it goes to.
  final DeviceFiles files;

  /// The stage it was dropped on: closing it lets go of what still waits.
  final String stageId;
}

/// One app to install, from one file or a base and its splits.
final class InstallJob extends DropJob {
  const InstallJob(
    this.apks, {
    required super.files,
    required super.stageId,
    this.allowDowngrade = false,
  });

  final List<String> apks;

  /// An older version may replace the one on the device.
  final bool allowDowngrade;
}

/// Files to copy into the device's Downloads, said done together.
final class CopyJob extends DropJob {
  const CopyJob(
    this.paths, {
    required super.files,
    required super.stageId,
    this.bundle = false,
  });

  final List<String> paths;

  /// An app bundle Ferret can't install yet, so it is copied instead.
  final bool bundle;
}
