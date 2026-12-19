import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Where Ferret Desktop's launcher for one phone stands.
sealed class DesktopLauncherState {
  const DesktopLauncherState();
}

/// Asking the phone for its apps.
class DesktopLoading extends DesktopLauncherState {
  const DesktopLoading();
}

/// The phone's apps, ready to open.
class DesktopReady extends DesktopLauncherState {
  const DesktopReady({required this.apps, this.onPhone = const []});

  /// Every launcher app, by name.
  final List<PhoneApp> apps;

  /// The apps open on the phone's own screen right now, most recent
  /// first: these move over rather than opening again.
  final List<({PhoneApp app, PhoneTask task})> onPhone;
}

/// No cable reaches the phone: Desktop needs one, with USB debugging.
class DesktopNeedsCable extends DesktopLauncherState {
  const DesktopNeedsCable();
}

/// The phone runs an Android older than 10.
class DesktopNeedsAndroid10 extends DesktopLauncherState {
  const DesktopNeedsAndroid10(this.sdk);

  final int sdk;

  /// The Android version people know, from its API level. One older
  /// than any here is said as its API level, never as a version.
  String get androidVersion => switch (sdk) {
    28 => '9',
    27 => '8.1',
    26 => '8',
    25 => '7.1',
    24 => '7',
    23 => '6',
    22 => '5.1',
    21 => '5',
    20 => '4.4W',
    19 => '4.4',
    18 => '4.3',
    17 => '4.2',
    16 => '4.1',
    _ => 'API $sdk',
  };
}

/// This computer has no H.264 decoder for the apps' pictures. On Linux,
/// [package] brings one; on Windows, the Media Feature Pack.
class DesktopNeedsDecoder extends DesktopLauncherState {
  const DesktopNeedsDecoder({this.package});

  final String? package;
}

/// Looking at the phone failed, such as adb going away midway. The
/// launcher can try again.
class DesktopUnreachable extends DesktopLauncherState {
  const DesktopUnreachable();
}

/// The phone answered with no apps, such as while it is locked.
class DesktopNoApps extends DesktopLauncherState {
  const DesktopNoApps();
}
