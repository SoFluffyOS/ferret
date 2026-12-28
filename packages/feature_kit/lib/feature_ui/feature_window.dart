import 'package:flutter/widgets.dart';

/// A window of a feature's own, in the shape of what it shows, such as a
/// phone's screen. It keeps that shape while it is resized, and remembers
/// its size for each [id].
class FeatureWindow {
  const FeatureWindow({
    required this.id,
    required this.title,
    required this.contentSize,
    required this.builder,
    this.barHeight = 0,
    this.fullScreen = false,
    this.minimumSize = const Size(360, 360),
    this.onClosed,
  });

  /// What the remembered size and place go by, such as a device's id.
  final String id;

  /// What the title bar says, such as "Pixel 9 — Screen".
  final String title;

  /// The picture's size in its own pixels. The window takes its shape, and
  /// is never bigger than this unless the person makes it so.
  ///
  /// For a window opened with [FeatureWindows.openAlongside], which has no
  /// shape to keep: its first size, in points.
  final Size contentSize;

  /// For [FeatureWindows.openAlongside]: the smallest it can be made, in
  /// points.
  final Size minimumSize;

  /// A bar this many logical pixels tall along the window's top edge,
  /// beside the title bar's own buttons, for the feature's controls. The
  /// window adds it above the picture, so the picture keeps its shape and
  /// nothing is drawn over it. Zero for a plain title bar.
  final double barHeight;

  /// The window fills its screen as soon as it opens, as a display does.
  final bool fullScreen;

  /// What fills the window. It sits under the app's theme and strings,
  /// with a navigator of its own.
  final WidgetBuilder builder;

  /// The window closed, however it was: the person, the feature or the
  /// app quitting. Comes once, even when [builder]'s content never showed.
  final VoidCallback? onClosed;
}

/// Opens a [FeatureWindow] where the platform has one to give: one at a
/// time. Listeners hear it open and close.
abstract interface class FeatureWindows implements Listenable {
  /// False where no second window can open: a phone, or a computer whose
  /// windows Ferret doesn't manage yet.
  bool get canOpen;

  /// The [FeatureWindow.id] of the window that is open.
  String? get openId;

  /// Opens [window] in place of the one that is open, or brings it to the
  /// front when it is the one. False when no window could open.
  Future<bool> open(FeatureWindow window);

  /// The picture changed size, such as when a phone was turned: the window
  /// turns with it and keeps its long side.
  Future<void> setContentSize(Size contentSize);

  Future<void> bringToFront();

  /// Asks for files in a panel on the open window, modal for it. Empty
  /// when cancelled; null where it can't, such as with no window open, so
  /// the app's own picker asks instead.
  Future<List<String>?> pickFiles();

  /// Moves the window with the pointer, from a press on its bar: the
  /// feature draws the bar, so it says where the window may be held.
  Future<void> startDrag();

  /// Closes the window. Its content is disposed like after the person
  /// closed it.
  Future<void> close();

  /// Puts the window in full screen, or takes it out.
  Future<void> setFullScreen(bool fullScreen);

  Future<bool> isFullScreen();

  /// Whether [openAlongside] can open a window here: a Mac, Windows or
  /// Linux.
  bool get canOpenAlongside;

  /// Opens [window] next to the others, one per [FeatureWindow.id], such
  /// as one app of a phone each, or brings it to the front when it is
  /// open. It resizes freely; what it shows follows its size. False when
  /// no window could open.
  Future<bool> openAlongside(FeatureWindow window);

  /// Whether the window [id] opened with [openAlongside] is open.
  bool isOpenAlongside(String id);

  Future<void> bringAlongsideToFront(String id);

  /// Moves the window [id] with the pointer, from a press on its bar.
  Future<void> startAlongsideDrag(String id);

  /// Whether [setAlongsideOnTop] works here: not on Wayland, where a
  /// window can't keep itself above the others.
  bool get canKeepOnTop;

  /// Keeps the window [id] above other apps' windows, or lets it go back
  /// among them.
  Future<void> setAlongsideOnTop(String id, {required bool onTop});

  /// Closes the window [id]. Its content is disposed like after the person
  /// closed it.
  Future<void> closeAlongside(String id);

  /// Whether the window [id] fills its screen, however it got there: on a
  /// Mac also from its green button or the View menu. Null for a window
  /// that isn't open. Listeners hear it change.
  bool? isAlongsideFullScreen(String id);

  /// Puts the window [id] in full screen, or takes it out.
  Future<void> setAlongsideFullScreen(String id, {required bool fullScreen});
}
