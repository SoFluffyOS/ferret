import 'dart:ui';

/// One window Flutter opened for Ferret on Windows or Linux, with the
/// view its content is drawn in.
abstract interface class EngineWindow {
  /// Where the window's content is drawn.
  FlutterView get view;

  bool get isOpen;
  bool get isFullScreen;

  /// The size of the window's content, in points.
  Size get size;

  /// Gives the window's content [size], in points.
  void setSize(Size size);

  /// Fills the screen the window is on, or gives the window its size back.
  void setFullScreen(bool fullScreen);

  /// Brings the window to the front, restored when it was minimized.
  void activate();

  /// Closes the window: its owner hears it as when the person closed it.
  void close();
}
