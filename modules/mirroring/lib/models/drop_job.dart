/// Something dropped on a device's screen, waiting its turn to go there
/// over adb.
sealed class DropJob {
  const DropJob();
}

/// One app to install, from one file or a base and its splits.
final class InstallJob extends DropJob {
  const InstallJob(this.apks, {this.allowDowngrade = false});

  final List<String> apks;

  /// An older version may replace the one on the device.
  final bool allowDowngrade;
}

/// Files to copy into the device's Downloads, said done together.
final class CopyJob extends DropJob {
  const CopyJob(this.paths, {this.bundle = false});

  final List<String> paths;

  /// An app bundle Ferret can't install yet, so it is copied instead.
  final bool bundle;
}
