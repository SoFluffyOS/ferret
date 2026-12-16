import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/models/drop_job.dart';

/// The line over a device's screen about what was dropped on it: how far
/// it got, and how it ended. Names are as people see them: a file's name,
/// or an app's own name.
sealed class FilesNotice {
  const FilesNotice();

  /// Stays until something replaces it, rather than going after a while.
  bool get stays => false;
}

/// Files on their way to the device: [name] when there is one, else
/// [count] of them. [fraction] goes from 0 to 1.
final class FilesCopying extends FilesNotice {
  const FilesCopying({
    required this.name,
    required this.count,
    required this.fraction,
    this.overAdb = true,
  });

  final String name;
  final int count;
  final double fraction;

  /// Copied over adb, where it can be cancelled; otherwise sent with
  /// Drop.
  final bool overAdb;

  @override
  bool get stays => true;
}

/// An app copied to the device before it is installed. It can be
/// cancelled until it is there.
final class AppCopying extends FilesNotice {
  const AppCopying({
    required this.app,
    required this.fraction,
    required this.index,
    required this.total,
  });

  final String app;
  final double fraction;

  /// Which app this is of [total] in a row, from 1.
  final int index;
  final int total;

  @override
  bool get stays => true;
}

/// The device's package manager is installing [app]. After a while
/// ([slow]), the device may be asking its owner.
final class AppInstalling extends FilesNotice {
  const AppInstalling({
    required this.app,
    required this.index,
    required this.total,
    this.slow = false,
  });

  final String app;
  final int index;
  final int total;
  final bool slow;

  @override
  bool get stays => true;
}

/// [app] is on the device: new, or an [updated] one. [packageName] opens
/// it when [canOpen].
final class AppInstalled extends FilesNotice {
  const AppInstalled({
    required this.app,
    required this.packageName,
    this.files,
    this.device,
    this.updated = false,
    this.canOpen = false,
  });

  final String app;

  /// The device it is on, which Open opens it on.
  final DeviceFiles? files;

  /// What that device said it is when the app went in: Open goes only to
  /// the same one.
  final String? device;
  final String? packageName;
  final bool updated;
  final bool canOpen;
}

/// Several apps in a row: [installed] went in, [failed] didn't.
final class AppsInstalled extends FilesNotice {
  const AppsInstalled({required this.installed, required this.failed});

  final int installed;
  final int failed;
}

/// The device didn't install [app], for [failure]. [code] is what it
/// said. [retried] once an older version was asked for anyway.
final class AppFailed extends FilesNotice {
  const AppFailed({
    required this.app,
    required this.failure,
    required this.apks,
    this.files,
    this.stageId,
    this.device,
    this.fingerprint,
    this.code,
    this.retried = false,
  });

  /// The files as they were when it failed, which a try again holds to.
  final AppFingerprint? fingerprint;

  final String app;

  /// The device it didn't install on, and the stage it was dropped on,
  /// which trying again goes to.
  final DeviceFiles? files;
  final String? stageId;

  /// What that device said it is, which a try again holds to.
  final String? device;
  final InstallFailure failure;

  /// The app's files, to try again with.
  final List<String> apks;
  final String? code;
  final bool retried;

  @override
  bool get stays => true;
}

/// What the device said when [app] didn't install.
final class FailureDetails extends FilesNotice {
  const FailureDetails({required this.app, required this.code});

  final String app;
  final String code;

  @override
  bool get stays => true;
}

/// Files are in the device's Downloads: [name] when there is one, else
/// [count] of them.
final class FilesCopied extends FilesNotice {
  const FilesCopied({required this.name, required this.count});

  final String name;
  final int count;
}

/// An app bundle Ferret can't install yet went to Downloads instead.
final class BundleCopied extends FilesNotice {
  const BundleCopied({required this.name, required this.extension});

  final String name;

  /// Without its dot, such as `xapk`.
  final String extension;
}

/// Only folders were dropped, and folders can't go yet.
final class FoldersSkipped extends FilesNotice {
  const FoldersSkipped();
}

/// [name] couldn't be copied or sent.
final class FilesFailed extends FilesNotice {
  const FilesFailed({required this.name, required this.count});

  final String name;
  final int count;
}

/// Files went with Drop and arrived: [name] when there is one, else
/// [count] of them, as Drop said. [app] is an `.apk` among them, which an
/// Android didn't install; [name] is then that app's file.
final class FilesSentWithDrop extends FilesNotice {
  const FilesSentWithDrop({
    required this.name,
    required this.count,
    this.app = false,
  });

  final String name;
  final int count;
  final bool app;

  @override
  bool get stays => app;
}
