// What Ferret adds on Windows' own window under Flutter's: the shape kept
// while resizing, on top, and the place.
//
//   flutter test integration_test/system_window_test.dart -d windows

import 'dart:ffi' hide Size;
import 'dart:io';
import 'dart:ui';

import 'package:ffi/ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shell/services/win32_system_window.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a window keeps its picture\'s shape as an edge is dragged, '
      'stays on top, and moves back to a place', (tester) async {
    await tester.pump();
    // The app's own window: Flutter's, like every window Ferret opens.
    final handle = using(
      (arena) => _findWindow(
        'FLUTTER_RUNNER_WIN32_WINDOW'.toNativeUtf16(allocator: arena),
        nullptr,
      ),
    );
    expect(handle, isNot(nullptr));
    final window = Win32SystemWindow(handle);
    addTearDown(window.dispose);

    window.keepShape(
      0.5,
      barHeight: 32,
      minimumSize: const Size(240, 240),
    );

    // Windows asks, with the rectangle the pointer makes, as the right
    // edge is dragged 100 pixels out.
    final (:proposed, :expected) = using((arena) {
      final outer = arena<_Rect>();
      final client = arena<_Rect>();
      _getWindowRect(handle, outer);
      _getClientRect(handle, client);
      final frameWidth = (outer.ref.right - outer.ref.left) - client.ref.right;
      final frameHeight =
          (outer.ref.bottom - outer.ref.top) - client.ref.bottom;
      final bar = (32 * _getDpiForWindow(handle) / 96).round();

      final rect = arena<_Rect>();
      rect.ref
        ..left = outer.ref.left
        ..top = outer.ref.top
        ..right = outer.ref.right + 100
        ..bottom = outer.ref.bottom;
      final width = rect.ref.right - rect.ref.left - frameWidth;
      _sendMessage(handle, _wmSizing, _wmszRight, rect.address);

      return (
        proposed: rect.ref.bottom,
        expected: rect.ref.top + (width / 0.5).round() + bar + frameHeight,
      );
    });
    expect(proposed, expected);

    window.setOnTop(true);
    expect(_getWindowLongPtr(handle, _gwlExStyle) & _wsExTopmost, isNonZero);
    window.setOnTop(false);
    expect(_getWindowLongPtr(handle, _gwlExStyle) & _wsExTopmost, 0);

    window.moveTo(const Offset(120, 90));
    expect(window.position, const Offset(120, 90));

    // Let go, the window answers as before.
    window.dispose();
    await tester.pump();
    expect(_isWindow(handle), isNonZero);
  }, skip: !Platform.isWindows);
}

const _wmSizing = 0x0214;
const _wmszRight = 2;
const _gwlExStyle = -20;
const _wsExTopmost = 0x00000008;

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

final _user32 = DynamicLibrary.open('user32.dll');

final _findWindow = _user32
    .lookupFunction<
      Pointer<Void> Function(Pointer<Utf16>, Pointer<Utf16>),
      Pointer<Void> Function(Pointer<Utf16>, Pointer<Utf16>)
    >('FindWindowW');

final _isWindow = _user32
    .lookupFunction<Int32 Function(Pointer<Void>), int Function(Pointer<Void>)>(
      'IsWindow',
    );

final _sendMessage = _user32
    .lookupFunction<
      IntPtr Function(Pointer<Void>, Uint32, UintPtr, IntPtr),
      int Function(Pointer<Void>, int, int, int)
    >('SendMessageW');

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

final _getWindowLongPtr = _user32
    .lookupFunction<
      IntPtr Function(Pointer<Void>, Int32),
      int Function(Pointer<Void>, int)
    >('GetWindowLongPtrW');
