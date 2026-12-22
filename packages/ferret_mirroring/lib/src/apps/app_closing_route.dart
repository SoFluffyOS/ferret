import 'package:ferret_mirroring/src/apps/phone_task.dart';
import 'package:ferret_mirroring/src/route/mirror_target.dart';

/// A route that can close a phone's apps, as the phone's own Recents and
/// its app info do, such as adb with the shell's rights.
abstract interface class AppClosingRoute {
  /// Closes every task of [packageName] on [target], as swiping it away
  /// from Recents does: its services and what it plays may go on. A task
  /// that shares its root, such as half of a split screen, is left alone.
  /// False when nothing was closed.
  Future<bool> closeApp(MirrorTarget target, String packageName);

  /// Closes [task] alone, as [closeApp] does.
  Future<bool> closeTask(MirrorTarget target, PhoneTask task);

  /// Stops everything of [packageName] on [target], services and all, as
  /// Force stop in its app info does. False when it couldn't.
  Future<bool> forceStop(MirrorTarget target, String packageName);
}
