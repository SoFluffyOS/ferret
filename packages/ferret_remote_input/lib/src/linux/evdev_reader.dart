import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_remote_input/src/linux/evdev_capture_state.dart';
import 'package:ferret_remote_input/src/linux/evdev_codes.dart';
import 'package:ferret_remote_input/src/linux/evdev_syscalls.dart';
import 'package:ferret_remote_input/src/linux/uinput_device.dart';

/// The keyboards and pointers in `/dev/input`, read and, while capturing,
/// held: `EVIOCGRAB` makes this the only reader of a device, so the
/// desktop no longer sees it. Feeds an [EvdevCaptureState] and does the
/// holds it asks for. Leaves out Ferret's own virtual device, whose input
/// came from another computer.
class EvdevReader {
  EvdevReader(
    this._syscalls,
    this.state, {
    this.directory = '/dev/input',
    List<String> Function(String directory)? list,
  }) : _list = list ?? _eventFiles;

  final EvdevSyscalls _syscalls;
  final EvdevCaptureState state;
  final String directory;
  final List<String> Function(String directory) _list;

  final Map<String, _Open> _open = {};
  int _nextId = 1;

  /// Input devices this process may not read: the person isn't in the
  /// `input` group yet.
  int denied = 0;

  /// Keyboards and pointers it reads.
  int get readable => _open.length;

  /// Opens devices that appeared and forgets those that went.
  void scan() {
    final paths = _list(directory).toSet();
    for (final path in [..._open.keys]) {
      if (!paths.contains(path)) {
        _forget(path);
      }
    }

    denied = 0;
    for (final path in paths) {
      if (_open.containsKey(path) || _skipped.contains(path)) {
        continue;
      }

      _openDevice(path);
    }
  }

  /// Devices that aren't keyboards or pointers, not opened again.
  final Set<String> _skipped = {};

  void _openDevice(String path) {
    final fd = _syscalls.openRead(path);
    if (fd < 0) {
      denied++;
      return;
    }

    final name = _string(_syscalls.ioctlRead(fd, Evdev.nameRequest(256), 256));
    final kind = switch (name) {
      UinputDevice.deviceName => null,
      _ => EvdevKind.of(
        types: _bits(fd, 0, 4),
        keys: _bits(fd, Evdev.keyType, Evdev.keyMax ~/ 8 + 1),
        relative: _bits(fd, Evdev.relType, Evdev.relMax ~/ 8 + 1),
        absolute: _bits(fd, Evdev.absType, Evdev.absMax ~/ 8 + 1),
      ),
    };
    if (kind == null) {
      _syscalls.close(fd);
      _skipped.add(path);
      return;
    }

    final id = _nextId++;
    final relative = _bits(fd, Evdev.relType, Evdev.relMax ~/ 8 + 1);
    final keysDown = _bits(fd, -1, Evdev.keyMax ~/ 8 + 1);
    state.addDevice(
      id,
      kind,
      down: {
        for (var code = 0; code <= Evdev.keyMax; code++)
          if (Evdev.hasBit(keysDown, code)) code,
      },
      hiResWheel: Evdev.hasBit(relative, Evdev.relWheelHiRes),
      touchScale: _touchScale(fd),
    );
    _open[path] = _Open(id, fd);
  }

  /// Touchpad units to pixels: about 4 pixels per millimetre, like a
  /// pointer at its default speed.
  double _touchScale(int fd) {
    final info = _syscalls.ioctlRead(fd, Evdev.absRequest(Evdev.absX), 24);
    if (info == null) {
      return 0.1;
    }

    final resolution = ByteData.sublistView(info).getInt32(20, Endian.host);
    if (resolution <= 0) {
      return 0.1;
    }

    return 4 / resolution;
  }

  /// The capability bits for [type], or the keys down now for -1.
  List<int> _bits(int fd, int type, int length) {
    final request = switch (type) {
      -1 => Evdev.keyStateRequest(length),
      _ => Evdev.bitsRequest(type, length),
    };
    return _syscalls.ioctlRead(fd, request, length) ?? Uint8List(length);
  }

  void _forget(String path) {
    final open = _open.remove(path);
    if (open == null) {
      return;
    }

    state.removeDevice(open.id);
    _syscalls.close(open.fd);
  }

  /// Waits up to [timeoutMs] for input, feeds what came to the state, and
  /// holds or lets go of devices as it says.
  void pump(int timeoutMs) {
    final opened = [..._open.entries];
    if (opened.isEmpty) {
      sleep(Duration(milliseconds: timeoutMs));
      return;
    }

    final ready = _syscalls.poll([
      for (final entry in opened) entry.value.fd,
    ], timeoutMs);
    final eventSize = _syscalls.longSize * 2 + 8;
    for (var index = 0; index < opened.length; index++) {
      final MapEntry(key: path, value: open) = opened[index];
      if (ready[index] < 0) {
        _forget(path);
        continue;
      }

      if (ready[index] == 0) {
        continue;
      }

      final bytes = _syscalls.read(open.fd, eventSize * 64);
      _feed(open.id, bytes, eventSize);
    }

    applyHolds();
  }

  void _feed(int id, Uint8List bytes, int eventSize) {
    final data = ByteData.sublistView(bytes);
    final longSize = _syscalls.longSize;
    for (
      var offset = 0;
      offset + eventSize <= bytes.length;
      offset += eventSize
    ) {
      final seconds = switch (longSize) {
        8 => data.getInt64(offset, Endian.host),
        _ => data.getInt32(offset, Endian.host),
      };
      final micros = switch (longSize) {
        8 => data.getInt64(offset + 8, Endian.host),
        _ => data.getInt32(offset + 4, Endian.host),
      };
      final at = longSize * 2 + offset;
      state.handle(
        id,
        data.getUint16(at, Endian.host),
        data.getUint16(at + 2, Endian.host),
        data.getInt32(at + 4, Endian.host),
        Duration(seconds: seconds, microseconds: micros),
      );
    }
  }

  /// Holds what the state wants held, and only that.
  void applyHolds() {
    final wanted = state.held;
    for (final open in _open.values) {
      final hold = wanted.contains(open.id);
      if (hold == open.grabbed) {
        continue;
      }

      final value = switch (hold) {
        true => 1,
        false => 0,
      };
      if (_syscalls.ioctlValue(open.fd, Evdev.grabRequest, value) >= 0) {
        open.grabbed = hold;
      }
    }
  }

  /// Lets go of every device and closes them.
  void closeAll() {
    state.stop();
    applyHolds();
    for (final path in [..._open.keys]) {
      _forget(path);
    }
  }

  static List<String> _eventFiles(String directory) {
    try {
      return [
        for (final entity in Directory(directory).listSync())
          if (entity.path.split('/').last.startsWith('event')) entity.path,
      ];
    } on FileSystemException {
      return const [];
    }
  }

  static String _string(Uint8List? bytes) {
    if (bytes == null) {
      return '';
    }

    final end = bytes.indexOf(0);
    return String.fromCharCodes(switch (end) {
      -1 => bytes,
      _ => bytes.sublist(0, end),
    });
  }
}

class _Open {
  _Open(this.id, this.fd);

  final int id;
  final int fd;
  bool grabbed = false;
}
