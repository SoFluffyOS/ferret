import 'package:ferret_mirroring/src/stream/mirror_codec.dart';

/// What goes on a display of its own: an app to open, or a task that is
/// already open on the phone's screen and moves over.
sealed class AppToShow {
  const AppToShow(this.packageName);

  final String packageName;
}

/// Opens [packageName] on the new display. When it is already open on the
/// phone, it moves over with what it was doing.
class OpenApp extends AppToShow {
  const OpenApp(super.packageName);
}

/// Moves the root task [rootTaskId] over, such as one web app among
/// several of a browser's tasks. Only for a task that moves alone
/// ([PhoneTask.movesAlone]).
class MoveTask extends AppToShow {
  const MoveTask(this.rootTaskId, super.packageName);

  final int rootTaskId;
}

/// How a route makes a display of its own on a phone for one app, sized
/// for the window that shows it.
class AppDisplayOptions {
  const AppDisplayOptions({
    required this.app,
    required this.width,
    required this.height,
    required this.dpi,
    required this.codecs,
    this.maxFps = 60,
    this.bitrate = 0,
  });

  final AppToShow app;

  /// The window's size in its own pixels: the display starts that size and
  /// follows the window from there.
  final int width;
  final int height;

  /// How big the app draws itself: 160 lays out one Android dp per pixel.
  final int dpi;

  /// What this computer can decode, best first.
  final List<MirrorCodec> codecs;
  final int maxFps;

  /// Bits per second, 0 for the route's default.
  final int bitrate;
}
