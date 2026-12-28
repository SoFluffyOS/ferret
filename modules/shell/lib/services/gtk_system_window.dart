import 'dart:ffi' hide Size;
import 'dart:io';
import 'dart:ui';

import 'package:ffi/ffi.dart';
import 'package:shell/services/system_window.dart';

/// A [SystemWindow] on a GTK window. Its shape is a hint to the window
/// manager, which X11's follow; Wayland's compositors mostly don't, and
/// don't say where a window is either.
class GtkSystemWindow implements SystemWindow {
  GtkSystemWindow(this._window);

  final Pointer<Void> _window;
  bool _disposed = false;

  static const _hintMinSize = 1 << 1;
  static const _hintBaseSize = 1 << 3;
  static const _hintAspect = 1 << 4;

  /// Whether GTK draws on Wayland here, where windows have no place to
  /// read or set, and can't stay above the others. [environment] defaults
  /// to this process's; tests pass their own.
  static bool isOnWayland({Map<String, String>? environment}) {
    final variables = environment ?? Platform.environment;
    final backend = variables['GDK_BACKEND'] ?? '';
    if (backend.startsWith('x11')) {
      return false;
    }

    return (variables['WAYLAND_DISPLAY'] ?? '').isNotEmpty;
  }

  @override
  void keepShape(
    double ratio, {
    required double barHeight,
    required Size minimumSize,
  }) {
    if (_disposed || !ratio.isFinite || ratio <= 0) {
      return;
    }

    using((arena) {
      final geometry = arena<_GdkGeometry>();
      geometry.ref
        ..minWidth = minimumSize.width.round()
        ..minHeight = minimumSize.height.round()
        // The aspect holds for what is left past the base: the picture,
        // under its bar.
        ..baseWidth = 0
        ..baseHeight = barHeight.round()
        ..minAspect = ratio
        ..maxAspect = ratio;
      _setGeometryHints(
        _window,
        nullptr,
        geometry,
        _hintMinSize | _hintBaseSize | _hintAspect,
      );
    });
  }

  @override
  void setOnTop(bool onTop) {
    if (_disposed) {
      return;
    }

    _setKeepAbove(
      _window,
      switch (onTop) {
        true => 1,
        false => 0,
      },
    );
  }

  @override
  Offset? get position {
    if (_disposed || isOnWayland()) {
      return null;
    }

    return using((arena) {
      final x = arena<Int32>();
      final y = arena<Int32>();
      _getPosition(_window, x, y);
      return Offset(x.value.toDouble(), y.value.toDouble());
    });
  }

  @override
  void moveTo(Offset position) {
    if (_disposed || isOnWayland()) {
      return;
    }

    _move(_window, position.dx.round(), position.dy.round());
  }

  @override
  void dispose() => _disposed = true;
}

/// GTK 3's `GdkGeometry`.
final class _GdkGeometry extends Struct {
  @Int32()
  external int minWidth;

  @Int32()
  external int minHeight;

  @Int32()
  external int maxWidth;

  @Int32()
  external int maxHeight;

  @Int32()
  external int baseWidth;

  @Int32()
  external int baseHeight;

  @Int32()
  external int widthInc;

  @Int32()
  external int heightInc;

  @Double()
  external double minAspect;

  @Double()
  external double maxAspect;

  @Int32()
  external int winGravity;
}

final _process = DynamicLibrary.process();

final _setGeometryHints = _process
    .lookupFunction<
      Void Function(Pointer<Void>, Pointer<Void>, Pointer<_GdkGeometry>, Int32),
      void Function(Pointer<Void>, Pointer<Void>, Pointer<_GdkGeometry>, int)
    >('gtk_window_set_geometry_hints');

final _setKeepAbove = _process
    .lookupFunction<
      Void Function(Pointer<Void>, Int32),
      void Function(Pointer<Void>, int)
    >('gtk_window_set_keep_above');

final _getPosition = _process
    .lookupFunction<
      Void Function(Pointer<Void>, Pointer<Int32>, Pointer<Int32>),
      void Function(Pointer<Void>, Pointer<Int32>, Pointer<Int32>)
    >('gtk_window_get_position');

final _move = _process
    .lookupFunction<
      Void Function(Pointer<Void>, Int32, Int32),
      void Function(Pointer<Void>, int, int)
    >('gtk_window_move');
