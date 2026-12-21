import 'package:ferret_mirroring/src/apps/app_display_options.dart';
import 'package:ferret_mirroring/src/apps/phone_app.dart';
import 'package:ferret_mirroring/src/apps/phone_task.dart';
import 'package:ferret_mirroring/src/route/mirror_feed.dart';
import 'package:ferret_mirroring/src/route/mirror_target.dart';

/// A route that can open one of a phone's apps on a display of its own,
/// made for one window on this computer, such as adb with scrcpy's server.
/// The phone's own screen stays free.
abstract interface class AppDisplayRoute {
  /// Whether [target] can, and if not why.
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target);

  /// The apps [target] has a launcher icon for, by name. No icons: those
  /// come from Ferret on the phone, when it is there.
  Future<List<PhoneApp>> apps(MirrorTarget target);

  /// The packages with a launcher icon on [target] now. Cheap, unlike
  /// [apps]: it shows whether an app was installed or removed since.
  Future<Set<String>> launcherPackages(MirrorTarget target);

  /// What is open on [target], on every display.
  Future<List<PhoneTask>> tasks(MirrorTarget target);

  /// Makes the display and puts [AppDisplayOptions.app] on it. The feed's
  /// [FeedAppChanged] events say where the app is. When the feed ends,
  /// the display goes and the app goes back to the phone's own screen.
  Future<MirrorFeed> openApp(MirrorTarget target, AppDisplayOptions options);

  /// Whether [target] is locked now: its apps can't show on a display of
  /// their own until it is unlocked. False when that can't be known.
  Future<bool> isLocked(MirrorTarget target);

  /// Brings [packageName] to the front of [target]'s own screen, as
  /// tapping its icon there does: its task comes back as it was. False
  /// when it couldn't, such as for an app with no launcher icon.
  Future<bool> showOnPhone(MirrorTarget target, String packageName);
}

sealed class AppDisplaySupport {
  const AppDisplaySupport();
}

class AppDisplaySupported extends AppDisplaySupport {
  const AppDisplaySupported();
}

/// Displays of an app's own need Android 10. [sdk] is what the phone has.
class AppDisplayNeedsAndroid10 extends AppDisplaySupport {
  const AppDisplayNeedsAndroid10(this.sdk);

  final int sdk;
}

/// The route can't reach the phone right now.
class AppDisplayUnreachable extends AppDisplaySupport {
  const AppDisplayUnreachable();
}
