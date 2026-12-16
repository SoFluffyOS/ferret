import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';

/// Something dropped on a device's screen, waiting its turn to go there
/// over adb. It keeps the device it was dropped on, whatever shows later.
sealed class DropJob {
  const DropJob({
    required this.files,
    required this.stageId,
    this.generation = 0,
    this.device,
  });

  /// The device it goes to.
  final DeviceFiles files;

  /// The stage it was dropped on: closing it lets go of what still waits.
  final String stageId;

  /// Which time that stage was open: a stage closed and opened again is a
  /// new one, which hears nothing of this.
  final int generation;

  /// What the device said it is when this was dropped. Before each write
  /// it has to say the same, or the write doesn't go.
  final String? device;
}

/// One app to install, from one file or a base and its splits.
final class InstallJob extends DropJob {
  const InstallJob(
    this.apks, {
    required super.files,
    required super.stageId,
    super.generation,
    super.device,
    this.allowDowngrade = false,
    this.expected,
  });

  final List<String> apks;

  /// For a try again: the files as they were when they failed. Files that
  /// changed since aren't installed, since the person said yes to those.
  final AppFingerprint? expected;

  /// An older version may replace the one on the device.
  final bool allowDowngrade;
}

/// Files to copy into the device's Downloads, said done together.
final class CopyJob extends DropJob {
  const CopyJob(
    this.paths, {
    required super.files,
    required super.stageId,
    super.generation,
    super.device,
    this.bundle = false,
  });

  final List<String> paths;

  /// An app bundle Ferret can't install yet, so it is copied instead.
  final bool bundle;
}

/// An app's files as they were: what they said they are, and each file's
/// size and time.
class AppFingerprint {
  const AppFingerprint({required this.app, required this.stamps});

  final AppPackage? app;
  final List<String> stamps;

  /// Whether [other] is the same build in the same files.
  bool matches(AppFingerprint other) =>
      app?.packageName == other.app?.packageName &&
      app?.versionCode == other.app?.versionCode &&
      app?.version == other.app?.version &&
      listEquals(stamps, other.stamps);
}
