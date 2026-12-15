/// A control for a display made for a window, which follows that window's
/// size: the app on it lays itself out again for the new room.
abstract interface class DisplayResizing {
  /// The window now shows [width] by [height] pixels of the display.
  void resizeDisplay(int width, int height);
}
