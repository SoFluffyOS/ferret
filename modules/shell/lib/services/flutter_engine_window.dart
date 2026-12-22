// Flutter's own windows are still experimental: this file and
// engine_windows.dart are the only ones that touch them, so a change in
// a Flutter update stays here.
// ignore_for_file: implementation_imports, invalid_use_of_internal_member

import 'dart:ui';

import 'package:flutter/foundation.dart';

import 'package:flutter/src/widgets/_window.dart';
import 'package:flutter/src/widgets/_window_linux.dart';
import 'package:flutter/src/widgets/_window_win32.dart';
import 'package:shell/services/engine_window.dart';
import 'package:shell/services/gtk_system_window.dart';
import 'package:shell/services/system_window.dart';
import 'package:shell/services/win32_system_window.dart';

/// An [EngineWindow] on Flutter's own window controller.
class FlutterEngineWindow implements EngineWindow {
  FlutterEngineWindow(this._controller, {required this.minimumSize});

  final WindowController _controller;

  /// The smallest the window may be, which a shape kept must allow.
  final Size minimumSize;

  /// The system's window under Flutter's, for what Flutter can't do.
  late final SystemWindow? _system = switch (_controller) {
    final BaseWindowControllerWin32 windows => Win32SystemWindow(
      windows.windowHandle,
    ),
    final BaseWindowControllerLinux linux => GtkSystemWindow(
      linux.windowHandle,
    ),
    _ => null,
  };

  @override
  FlutterView get view => _controller.rootView;

  @override
  bool get isOpen => !_controller.isDestroyed;

  @override
  int? get handle => switch (_controller) {
    final BaseWindowControllerWin32 windows when isOpen =>
      windows.windowHandle.address,
    final BaseWindowControllerLinux linux when isOpen =>
      linux.windowHandle.address,
    _ => null,
  };

  @override
  late final ValueListenable<bool> shown = _watchShown();

  ValueNotifier<bool> _watchShown() {
    final shown = ValueNotifier(isOpen && !_controller.isMinimized);
    _controller.addListener(() {
      if (isOpen) {
        shown.value = !_controller.isMinimized;
      }
    });

    return shown;
  }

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
  void keepShape(double ratio, {required double barHeight}) {
    if (!isOpen) {
      return;
    }

    _system?.keepShape(
      ratio,
      barHeight: barHeight,
      minimumSize: minimumSize,
    );
  }

  @override
  void setOnTop(bool onTop) {
    if (!isOpen) {
      return;
    }

    _system?.setOnTop(onTop);
  }

  @override
  Offset? get position => switch (isOpen) {
    true => _system?.position,
    false => null,
  };

  @override
  void moveTo(Offset position) {
    if (!isOpen) {
      return;
    }

    _system?.moveTo(position);
  }

  @override
  void close() {
    if (!isOpen) {
      return;
    }

    _system?.dispose();
    _controller.destroy();
  }
}
