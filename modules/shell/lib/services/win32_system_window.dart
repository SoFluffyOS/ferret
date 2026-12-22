import 'dart:async';
import 'dart:ffi' hide Size;
import 'dart:ui';

import 'package:ffi/ffi.dart';
import 'package:shell/services/system_window.dart';

/// A [SystemWindow] on a Windows window handle. It keeps the window's
/// shape by adjusting the rectangle Windows proposes while the person
/// drags an edge (`WM_SIZING`), through a window subclass. Flutter runs
/// Windows' messages on the thread Dart runs on, so the subclass is a
/// Dart callback.
class Win32SystemWindow implements SystemWindow {
  Win32SystemWindow(this._handle);

  final Pointer<Void> _handle;

  NativeCallable<_SubclassProcNative>? _subclass;
  double? _ratio;
  double _barHeight = 0;
  bool _disposed = false;

  /// One id for Ferret's subclass of a window.
  static const _subclassId = 0x46455252;

  static const _wmSizing = 0x0214;
  static const _wmNcDestroy = 0x0082;

  static const _wmszLeft = 1;
  static const _wmszRight = 2;
  static const _wmszTop = 3;
  static const _wmszTopLeft = 4;
  static const _wmszTopRight = 5;
  static const _wmszBottom = 6;

  static const _hwndTopmost = -1;
  static const _hwndNoTopmost = -2;
  static const _swpNoSize = 0x0001;
  static const _swpNoMove = 0x0002;
  static const _swpNoZOrder = 0x0004;
  static const _swpNoActivate = 0x0010;
  static const _monitorDefaultToNull = 0;

  @override
  void keepShape(
    double ratio, {
    required double barHeight,
    required Size minimumSize,
  }) {
    if (_disposed || !ratio.isFinite || ratio <= 0) {
      return;
    }

    _ratio = ratio;
    _barHeight = barHeight;
    if (_subclass != null) {
      return;
    }

    final subclass = NativeCallable<_SubclassProcNative>.isolateLocal(
      _proc,
      exceptionalReturn: 0,
    );
    if (_setWindowSubclass(_handle, subclass.nativeFunction, _subclassId, 0) ==
        0) {
      subclass.close();
      return;
    }

    _subclass = subclass;
  }

  @override
  void setOnTop(bool onTop) {
    if (_disposed) {
      return;
    }

    _setWindowPos(
      _handle,
      switch (onTop) {
        true => _hwndTopmost,
        false => _hwndNoTopmost,
      },
      0,
      0,
      0,
      0,
      _swpNoMove | _swpNoSize | _swpNoActivate,
    );
  }

  @override
  Offset? get position {
    if (_disposed) {
      return null;
    }

    return using((arena) {
      final rect = arena<_Rect>();
      if (_getWindowRect(_handle, rect) == 0) {
        return null;
      }

      return Offset(rect.ref.left.toDouble(), rect.ref.top.toDouble());
    });
  }

  @override
  void moveTo(Offset position) {
    if (_disposed) {
      return;
    }

    final x = position.dx.round();
    final y = position.dy.round();
    // A screen unplugged since: the window stays where Windows put it.
    if (_monitorFromPoint(_point(x + 32, y + 16), _monitorDefaultToNull) == 0) {
      return;
    }

    _setWindowPos(
      _handle,
      0,
      x,
      y,
      0,
      0,
      _swpNoSize | _swpNoZOrder | _swpNoActivate,
    );
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }

    _disposed = true;
    _letGo();
  }

  void _letGo() {
    final subclass = _subclass;
    if (subclass == null) {
      return;
    }

    _subclass = null;
    _removeWindowSubclass(_handle, subclass.nativeFunction, _subclassId);
    // Not while Windows may still be in the callback that asked for it.
    scheduleMicrotask(subclass.close);
  }

  int _proc(
    Pointer<Void> window,
    int message,
    int wParam,
    int lParam,
    int id,
    int data,
  ) {
    if (message == _wmSizing && _shape(wParam, lParam)) {
      return 1;
    }

    final result = _defSubclassProc(window, message, wParam, lParam);
    if (message == _wmNcDestroy) {
      _letGo();
    }

    return result;
  }

  /// Turns the rectangle at [lParam], which the edge [edge] is dragging,
  /// into the content's shape below its bar.
  bool _shape(int edge, int lParam) {
    final ratio = _ratio;
    if (ratio == null || lParam == 0) {
      return false;
    }

    return using((arena) {
      final window = arena<_Rect>();
      final client = arena<_Rect>();
      if (_getWindowRect(_handle, window) == 0 ||
          _getClientRect(_handle, client) == 0) {
        return false;
      }

      // The frame and title bar around the client area, which keep their
      // size.
      final frameWidth =
          (window.ref.right - window.ref.left) - client.ref.right;
      final frameHeight =
          (window.ref.bottom - window.ref.top) - client.ref.bottom;
      final scale = _getDpiForWindow(_handle) / 96;
      final bar = (_barHeight * scale).round();

      final rect = Pointer<_Rect>.fromAddress(lParam).ref;
      final width = rect.right - rect.left - frameWidth;
      final height = rect.bottom - rect.top - frameHeight - bar;
      if (width <= 0 || height <= 0) {
        return false;
      }

      switch (edge) {
        case _wmszTop || _wmszBottom:
          rect.right = rect.left + (height * ratio).round() + frameWidth;
        case _wmszTopLeft || _wmszTopRight:
          rect.top =
              rect.bottom - ((width / ratio).round() + bar + frameHeight);
        case _wmszLeft || _wmszRight:
          rect.bottom = rect.top + (width / ratio).round() + bar + frameHeight;
        default:
          // The bottom corners: the width leads.
          rect.bottom = rect.top + (width / ratio).round() + bar + frameHeight;
      }

      return true;
    });
  }

  /// A Windows `POINT`, packed in one 64-bit value as `MonitorFromPoint`
  /// takes it by value.
  static int _point(int x, int y) => (y << 32) | (x & 0xffffffff);
}

final class _Rect extends Struct {
  @Int32()
  external int left;

  @Int32()
  external int top;

  @Int32()
  external int right;

  @Int32()
  external int bottom;
}

typedef _SubclassProcNative = IntPtr Function(
  Pointer<Void> window,
  Uint32 message,
  UintPtr wParam,
  IntPtr lParam,
  UintPtr id,
  UintPtr data,
);

final _user32 = DynamicLibrary.open('user32.dll');
final _comctl32 = DynamicLibrary.open('comctl32.dll');

final _setWindowSubclass = _comctl32
    .lookupFunction<
      Int32 Function(
        Pointer<Void>,
        Pointer<NativeFunction<_SubclassProcNative>>,
        UintPtr,
        UintPtr,
      ),
      int Function(
        Pointer<Void>,
        Pointer<NativeFunction<_SubclassProcNative>>,
        int,
        int,
      )
    >('SetWindowSubclass');

final _removeWindowSubclass = _comctl32
    .lookupFunction<
      Int32 Function(
        Pointer<Void>,
        Pointer<NativeFunction<_SubclassProcNative>>,
        UintPtr,
      ),
      int Function(
        Pointer<Void>,
        Pointer<NativeFunction<_SubclassProcNative>>,
        int,
      )
    >('RemoveWindowSubclass');

final _defSubclassProc = _comctl32
    .lookupFunction<
      IntPtr Function(Pointer<Void>, Uint32, UintPtr, IntPtr),
      int Function(Pointer<Void>, int, int, int)
    >('DefSubclassProc');

final _setWindowPos = _user32
    .lookupFunction<
      Int32 Function(Pointer<Void>, IntPtr, Int32, Int32, Int32, Int32, Uint32),
      int Function(Pointer<Void>, int, int, int, int, int, int)
    >('SetWindowPos');

final _getWindowRect = _user32
    .lookupFunction<
      Int32 Function(Pointer<Void>, Pointer<_Rect>),
      int Function(Pointer<Void>, Pointer<_Rect>)
    >('GetWindowRect');

final _getClientRect = _user32
    .lookupFunction<
      Int32 Function(Pointer<Void>, Pointer<_Rect>),
      int Function(Pointer<Void>, Pointer<_Rect>)
    >('GetClientRect');

final _getDpiForWindow = _user32
    .lookupFunction<
      Uint32 Function(Pointer<Void>),
      int Function(Pointer<Void>)
    >(
      'GetDpiForWindow',
    );

final _monitorFromPoint = _user32
    .lookupFunction<IntPtr Function(Int64, Uint32), int Function(int, int)>(
      'MonitorFromPoint',
    );
