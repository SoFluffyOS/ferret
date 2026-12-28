// Flutter's own windows are still experimental: this file and
// flutter_engine_window.dart are the only ones that touch them, so a
// change in a Flutter update stays here.
// ignore_for_file: implementation_imports, invalid_use_of_internal_member

import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter/src/foundation/_features.dart';
import 'package:flutter/src/widgets/_window.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/engine_window.dart';
import 'package:shell/services/flutter_engine_window.dart';
import 'package:shell/services/gtk_system_window.dart';
import 'package:shell/services/linux_graphics.dart';

/// More windows on Windows and Linux, opened by Flutter itself, where the
/// Mac has its menubar plugin's.
class EngineWindows {
  EngineWindows._();

  /// For a test's own windows, which override [open].
  @visibleForTesting
  EngineWindows.test();

  /// Turns Flutter's own windows on, after the binding started. Null on
  /// other platforms, or where this engine can't open them.
  static EngineWindows? start() {
    if (!Platform.isWindows && !Platform.isLinux) {
      return null;
    }

    try {
      isWindowingEnabled = true;
      WidgetsBinding.instance.windowingOwner = createDefaultWindowingOwner();
      return EngineWindows._();
    } on Object catch (error) {
      isWindowingEnabled = false;
      printWarning('Flutter can\'t open more windows here', error);
      return null;
    }
  }

  /// Whether a window can stay above other apps' windows here.
  bool get canKeepOnTop => !Platform.isLinux || !GtkSystemWindow.isOnWayland();

  /// Opens a window titled [title] of [size], never smaller than
  /// [minimumSize]. [onClosing] comes when the person closes it, while it
  /// is still there; [onClosed] comes once when it closes, however it
  /// does. Null when it couldn't open.
  EngineWindow? open({
    required String title,
    required Size size,
    required Size minimumSize,
    required VoidCallback onClosed,
    VoidCallback? onClosing,
  }) {
    try {
      final controller = WindowController(
        size: size,
        constraints: BoxConstraints(
          minWidth: minimumSize.width,
          minHeight: minimumSize.height,
        ),
        title: title,
        delegate: _Closing(onClosed, onClosing),
      );
      if (Platform.isLinux) {
        LinuxGraphics.release();
      }

      return FlutterEngineWindow(controller, minimumSize: minimumSize);
    } on Object catch (error) {
      printWarning('Opening a window failed', error);
      return null;
    }
  }
}

class _Closing with WindowControllerDelegate {
  _Closing(this._onClosed, this._onClosing);

  final VoidCallback _onClosed;
  final VoidCallback? _onClosing;

  @override
  void onWindowCloseRequested(WindowController controller) {
    _onClosing?.call();
    super.onWindowCloseRequested(controller);
  }

  @override
  void onWindowDestroyed() {
    super.onWindowDestroyed();
    _onClosed();
  }
}
