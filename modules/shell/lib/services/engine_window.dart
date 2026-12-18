// Flutter's own windows are still experimental: this file and
// engine_windows.dart are the only ones that touch them, so a change in
// a Flutter update stays here.
// ignore_for_file: implementation_imports, invalid_use_of_internal_member

import 'dart:ui';

import 'package:flutter/src/widgets/_window.dart';

/// One window Flutter opened for Ferret on Windows or Linux, with the
/// view its content is drawn in.
class EngineWindow {
  EngineWindow(this._controller);

  final WindowController _controller;

  /// Where the window's content is drawn.
  FlutterView get view => _controller.rootView;

  bool get isOpen => !_controller.isDestroyed;

  bool get isFullScreen => isOpen && _controller.isFullscreen;

  /// Fills the screen the window is on, or gives the window its size back.
  void setFullScreen(bool fullScreen) {
    if (!isOpen) {
      return;
    }

    _controller.setFullscreen(fullScreen);
  }

  /// Brings the window to the front, restored when it was minimized.
  void activate() {
    if (!isOpen) {
      return;
    }

    if (_controller.isMinimized) {
      _controller.setMinimized(false);
    }

    _controller.activate();
  }

  /// Closes the window: its owner hears it as when the person closed it.
  void close() {
    if (!isOpen) {
      return;
    }

    _controller.destroy();
  }
}
