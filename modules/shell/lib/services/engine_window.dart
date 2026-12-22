import 'dart:ui';

import 'package:flutter/foundation.dart';

/// One window Flutter opened for Ferret on Windows or Linux, with the
/// view its content is drawn in.
abstract interface class EngineWindow {
  /// Where the window's content is drawn.
  FlutterView get view;

  bool get isOpen;

  /// The system's own handle on the window: its HWND on Windows, its GtkWindow on Linux, null
  /// elsewhere and once it closed.
  int? get handle;

  /// False while the window is minimized.
  ValueListenable<bool> get shown;
  bool get isFullScreen;

  /// The size of the window's content, in points.
  Size get size;

  /// Gives the window's content [size], in points.
  void setSize(Size size);

  /// Fills the screen the window is on, or gives the window its size back.
  void setFullScreen(bool fullScreen);

  /// Brings the window to the front, restored when it was minimized.
  void activate();

  /// Keeps the content's shape, [ratio] width over height, below a bar
  /// [barHeight] points tall, as the person resizes the window.
  void keepShape(double ratio, {required double barHeight});

  /// Keeps the window above other apps' windows, or lets it go back
  /// among them.
  void setOnTop(bool onTop);

  /// Where the window is, in the system's own units; null where it can't
  /// be known.
  Offset? get position;

  /// Puts the window back at a [position] it had.
  void moveTo(Offset position);

  /// Closes the window: its owner hears it as when the person closed it.
  void close();
}
