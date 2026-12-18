import 'dart:ui';

/// What Flutter's own windows can't do yet, done on the system's window
/// under one: Windows' or GTK's.
abstract interface class SystemWindow {
  /// Keeps the window's content in the shape [ratio], width over height,
  /// below a bar [barHeight] points tall, while the person resizes it.
  /// Never smaller than [minimumSize], in points.
  void keepShape(
    double ratio, {
    required double barHeight,
    required Size minimumSize,
  });

  /// Keeps the window above other apps' windows, or lets it go back among
  /// them.
  void setOnTop(bool onTop);

  /// Where the window is on the screen, in the system's own units; null
  /// where the system doesn't say, such as on Wayland.
  Offset? get position;

  /// Moves the window to [position], as [position] gave it, unless no
  /// screen is there anymore.
  void moveTo(Offset position);

  /// Lets go of the window, before it is gone.
  void dispose();
}
