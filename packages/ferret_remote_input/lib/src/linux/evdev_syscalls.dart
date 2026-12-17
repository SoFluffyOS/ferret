import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

/// The libc calls reading `/dev/input` needs, behind an interface so tests
/// can stand in for the devices.
abstract interface class EvdevSyscalls {
  /// Opens [path] for reading without blocking; returns the fd, or -1.
  int openRead(String path);

  /// `ioctl(fd, request, value)`; returns -1 on failure.
  int ioctlValue(int fd, int request, int value);

  /// `ioctl(fd, request, buffer)` for a request that fills [length] bytes;
  /// null on failure.
  Uint8List? ioctlRead(int fd, int request, int length);

  /// Reads what is waiting, up to [length] bytes; empty when nothing is.
  Uint8List read(int fd, int length);

  /// Waits up to [timeoutMs] for any of [fds]; returns, per fd, whether it
  /// is readable (1), gone (-1) or neither (0).
  List<int> poll(List<int> fds, int timeoutMs);

  void close(int fd);

  /// The size of a C `long`, which sets the size of `struct input_event`.
  int get longSize;
}

typedef _OpenC = Int Function(Pointer<Utf8>, Int, VarArgs<(Int,)>);
typedef _OpenDart = int Function(Pointer<Utf8>, int, int);
typedef _IoctlValueC = Int Function(Int, UnsignedLong, VarArgs<(Long,)>);
typedef _IoctlValueDart = int Function(int, int, int);
typedef _IoctlPointerC = Int Function(
  Int,
  UnsignedLong,
  VarArgs<(Pointer<Uint8>,)>,
);
typedef _IoctlPointerDart = int Function(int, int, Pointer<Uint8>);
typedef _ReadC = IntPtr Function(Int, Pointer<Uint8>, Size);
typedef _ReadDart = int Function(int, Pointer<Uint8>, int);
typedef _PollC = Int Function(Pointer<Uint8>, UnsignedLong, Int);
typedef _PollDart = int Function(Pointer<Uint8>, int, int);
typedef _CloseC = Int Function(Int);
typedef _CloseDart = int Function(int);

/// [EvdevSyscalls] through libc with `dart:ffi`. Linux only.
class FfiEvdevSyscalls implements EvdevSyscalls {
  static const _readOnly = 0x0;
  static const _nonBlocking = 0x800;
  static const _closeOnExec = 0x80000;
  static const _pollIn = 0x001;
  static const _pollGone = 0x008 | 0x010 | 0x020;

  late final DynamicLibrary _libc = DynamicLibrary.process();
  late final _OpenDart _open = _libc.lookupFunction<_OpenC, _OpenDart>('open');
  late final _IoctlValueDart _ioctlValue = _libc
      .lookupFunction<_IoctlValueC, _IoctlValueDart>('ioctl');
  late final _IoctlPointerDart _ioctlPointer = _libc
      .lookupFunction<_IoctlPointerC, _IoctlPointerDart>('ioctl');
  late final _ReadDart _read = _libc.lookupFunction<_ReadC, _ReadDart>(
    'read',
  );
  late final _PollDart _poll = _libc.lookupFunction<_PollC, _PollDart>(
    'poll',
  );
  late final _CloseDart _close = _libc.lookupFunction<_CloseC, _CloseDart>(
    'close',
  );

  @override
  int get longSize => sizeOf<Long>();

  @override
  int openRead(String path) => using(
    (arena) => _open(
      path.toNativeUtf8(allocator: arena),
      _readOnly | _nonBlocking | _closeOnExec,
      0,
    ),
  );

  @override
  int ioctlValue(int fd, int request, int value) =>
      _ioctlValue(fd, request, value);

  @override
  Uint8List? ioctlRead(int fd, int request, int length) => using((arena) {
    final pointer = arena<Uint8>(length);
    pointer.asTypedList(length).fillRange(0, length, 0);
    if (_ioctlPointer(fd, request, pointer) < 0) {
      return null;
    }

    return Uint8List.fromList(pointer.asTypedList(length));
  });

  @override
  Uint8List read(int fd, int length) => using((arena) {
    final pointer = arena<Uint8>(length);
    final count = _read(fd, pointer, length);
    if (count <= 0) {
      return Uint8List(0);
    }

    return Uint8List.fromList(pointer.asTypedList(count));
  });

  @override
  List<int> poll(List<int> fds, int timeoutMs) => using((arena) {
    // struct pollfd { int fd; short events; short revents; }
    final size = fds.length * 8;
    final pointer = arena<Uint8>(size);
    final view = ByteData.view(pointer.asTypedList(size).buffer);
    for (var index = 0; index < fds.length; index++) {
      view
        ..setInt32(index * 8, fds[index], Endian.host)
        ..setInt16(index * 8 + 4, _pollIn, Endian.host)
        ..setInt16(index * 8 + 6, 0, Endian.host);
    }

    _poll(pointer, fds.length, timeoutMs);
    return [
      for (var index = 0; index < fds.length; index++)
        switch (view.getInt16(index * 8 + 6, Endian.host)) {
          final events when events & _pollGone != 0 => -1,
          final events when events & _pollIn != 0 => 1,
          _ => 0,
        },
    ];
  });

  @override
  void close(int fd) => _close(fd);
}
