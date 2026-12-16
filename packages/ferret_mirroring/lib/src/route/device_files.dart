import 'package:ferret_mirroring/src/route/mirror_route.dart';
import 'package:ferret_mirroring/src/route/mirror_target.dart';

/// A [MirrorRoute] that can also put files on the devices it shows, such
/// as adb: into the device's Downloads, or apps installed.
abstract interface class DeviceFilesRoute implements MirrorRoute {
  /// What can be put on [target], or null when this route can't reach it
  /// for that.
  DeviceFiles? filesFor(MirrorTarget target);
}

/// How far a copy is: [sent] of [total] bytes.
typedef CopyProgress = void Function(int sent, int total);

/// Files and apps put on one device. Every copy reports its bytes as it
/// goes and stops between chunks once [isCancelled] says so, throwing a
/// [CopyCancelled].
abstract interface class DeviceFiles {
  /// What the app at [path] on this computer is, read from the file.
  /// Null when it isn't an app this can read.
  Future<AppPackage?> readApp(String path);

  /// Copies the file at [path] into the device's Downloads. A file that is
  /// there already is kept: the copy takes the next free name, such as
  /// `photo (1).jpg`. Returns the name it got there.
  Future<String> copyToDownloads(
    String path, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  });

  /// What the device says it is, such as its own serial number, so a
  /// write queued for it can check it still reaches the same one: an
  /// address can lead to another device later. Null when it can't say.
  Future<String?> identity();

  /// Whether an app called [packageName] is on the device.
  Future<bool> isInstalled(String packageName);

  /// Copies [apks] to the device, then installs them as one app: one
  /// file, or a base and its splits. [onInstalling] is called once the
  /// copy is done, from when it can't be cancelled any more.
  /// [allowDowngrade] lets an older version replace a newer one.
  Future<InstallResult> install(
    List<String> apks, {
    bool allowDowngrade = false,
    CopyProgress? onProgress,
    bool Function()? isCancelled,
    void Function()? onInstalling,
  });

  /// Whether [packageName] has something to open from the launcher.
  Future<bool> canOpen(String packageName);

  /// Opens [packageName] the way its launcher icon does.
  Future<void> open(String packageName);
}

/// An app, as its file says.
class AppPackage {
  const AppPackage({
    required this.packageName,
    this.label,
    this.version,
    this.versionCode,
    this.split,
  });

  /// Its id, such as `com.example.notes`.
  final String packageName;

  /// The name people see, in the device's default language. Null when
  /// the file doesn't say it plainly.
  final String? label;

  /// The version people see, such as `2.1.0`.
  final String? version;

  /// The version Android goes by: a build's own number.
  final int? versionCode;

  /// Which part of an app in several files this one is, such as
  /// `config.arm64_v8a`. Null for an app's base, or an app in one file.
  final String? split;
}

/// How an install went. [failure] is null when it worked.
class InstallResult {
  const InstallResult.installed() : failure = null, code = null;

  const InstallResult.failed(InstallFailure this.failure, {this.code});

  final InstallFailure? failure;

  /// What the device said, such as `INSTALL_FAILED_INSUFFICIENT_STORAGE`.
  final String? code;

  bool get succeeded => failure == null;
}

/// Why the device didn't install an app, in the cases people can do
/// something about.
enum InstallFailure {
  /// The device has a newer version.
  versionDowngrade,

  /// The app on the device was signed by someone else.
  updateIncompatible,
  insufficientStorage,

  /// The app is built for another processor.
  noMatchingAbis,

  /// The app needs a newer Android.
  olderSdk,

  /// The device doesn't take installs from a computer, such as a Xiaomi
  /// with "Install via USB" off, or a work profile.
  userRestricted,

  /// Anything else: [InstallResult.code] says what.
  other;

  /// The failure an `INSTALL_FAILED_*` or `INSTALL_PARSE_FAILED_*` code
  /// stands for.
  static InstallFailure ofCode(String code) => switch (code) {
    'INSTALL_FAILED_VERSION_DOWNGRADE' => versionDowngrade,
    'INSTALL_FAILED_UPDATE_INCOMPATIBLE' ||
    'INSTALL_FAILED_SHARED_USER_INCOMPATIBLE' => updateIncompatible,
    'INSTALL_FAILED_INSUFFICIENT_STORAGE' => insufficientStorage,
    'INSTALL_FAILED_NO_MATCHING_ABIS' ||
    'INSTALL_FAILED_CPU_ABI_INCOMPATIBLE' => noMatchingAbis,
    'INSTALL_FAILED_OLDER_SDK' => olderSdk,
    'INSTALL_FAILED_USER_RESTRICTED' => userRestricted,
    _ => other,
  };
}

/// A copy stopped because it was cancelled.
class CopyCancelled implements Exception {
  const CopyCancelled();

  @override
  String toString() => 'CopyCancelled';
}
