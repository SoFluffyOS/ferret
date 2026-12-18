// Flutter's own windows are still experimental: this file and
// engine_windows.dart are the only ones that touch them, so a change in
// a Flutter update stays here.
// ignore_for_file: implementation_imports, invalid_use_of_internal_member

import 'dart:ui';

import 'package:flutter/src/widgets/_window.dart';
import 'package:shell/services/engine_window.dart';

/// An [EngineWindow] on Flutter's own window controller.
class FlutterEngineWindow implements EngineWindow {
  FlutterEngineWindow(this._controller);

  final WindowController _controller;

  @override
  FlutterView get view => _controller.rootView;

  @override
  bool get isOpen => !_controller.isDestroyed;

  @override
  bool get isFullScreen => isOpen && _controller.isFullscreen;

  @override
  Size get size => switch (isOpen) {
    true => _controller.contentSize,
    false => Size.zero,
  };

  @override
  void setSize(Size size) {
    if (!isOpen) {
      return;
    }

    _controller.setSize(size);
  }

  @override
  void setFullScreen(bool fullScreen) {
    if (!isOpen) {
      return;
    }

    _controller.setFullscreen(fullScreen);
  }

  @override
  void activate() {
    if (!isOpen) {
      return;
    }

    if (_controller.isMinimized) {
      _controller.setMinimized(false);
    }

    _controller.activate();
  }

  @override
  void close() {
    if (!isOpen) {
      return;
    }

    _controller.destroy();
  }
}
