import 'dart:typed_data';

import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';

/// A pretend `/dev/input`: devices by path, with their name, capabilities
/// and what they have to read.
class _Devices implements EvdevSyscalls {
  final Map<String, _Fake> byPath = {};
  final Map<int, _Fake> byFd = {};
  final Set<String> denied = {};
  final List<(int, int)> grabs = [];
  int _nextFd = 10;

  @override
  int get longSize => 8;

  @override
  int openRead(String path) {
    final device = byPath[path];
    if (device == null || denied.contains(path)) {
      return -1;
    }

    final fd = _nextFd++;
    byFd[fd] = device;
    return fd;
  }

  @override
  Uint8List? ioctlRead(int fd, int request, int length) {
    final device = byFd[fd];
    if (device == null) {
      return null;
    }

    final bytes = Uint8List(length);
    if (request == Evdev.nameRequest(length)) {
      bytes.setAll(0, device.name.codeUnits);
      return bytes;
    }

    final bits = switch (request) {
      _ when request == Evdev.bitsRequest(0, length) => device.types,
      _ when request == Evdev.bitsRequest(Evdev.keyType, length) => device.keys,
      _ when request == Evdev.bitsRequest(Evdev.relType, length) =>
        device.relative,
      _ when request == Evdev.bitsRequest(Evdev.absType, length) =>
        device.absolute,
      _ when request == Evdev.keyStateRequest(length) => device.down,
      _ => const <int>[],
    };
    for (final bit in bits) {
      bytes[bit ~/ 8] |= 1 << (bit % 8);
    }

    return bytes;
  }

  @override
  int ioctlValue(int fd, int request, int value) {
    grabs.add((fd, value));
    return 0;
  }

  @override
  List<int> poll(List<int> fds, int timeoutMs) => [
    for (final fd in fds)
      switch (byFd[fd]) {
        null => -1,
        final device when device.gone => -1,
        final device when device.waiting.isNotEmpty => 1,
        _ => 0,
      },
  ];

  @override
  Uint8List read(int fd, int length) {
    final device = byFd[fd];
    if (device == null) {
      return Uint8List(0);
    }

    final bytes = BytesBuilder();
    for (final (type, code, value) in device.waiting) {
      final event = ByteData(24)
        ..setUint16(16, type, Endian.host)
        ..setUint16(18, code, Endian.host)
        ..setInt32(20, value, Endian.host);
      bytes.add(event.buffer.asUint8List());
    }

    device.waiting.clear();
    return bytes.toBytes();
  }

  @override
  void close(int fd) => byFd.remove(fd);
}

class _Fake {
  _Fake(
    this.name, {
    this.types = const [],
    this.keys = const [],
    this.relative = const [],
  });

  final String name;
  final List<int> types;
  final List<int> keys;
  final List<int> relative;
  final List<int> absolute = const [];
  List<int> down = const [];
  final List<(int, int, int)> waiting = [];
  bool gone = false;
}

_Fake _keyboard() => _Fake(
  'AT Translated Set 2 keyboard',
  types: const [Evdev.keyType],
  keys: const [Evdev.keyA, Evdev.keyEnter, Evdev.keyLeftCtrl],
);

_Fake _mouse() => _Fake(
  'Logitech mouse',
  types: const [Evdev.keyType, Evdev.relType],
  keys: const [Evdev.btnLeft],
  relative: const [Evdev.relX, Evdev.relY, Evdev.relWheel],
);

void main() {
  late _Devices devices;
  late EvdevCaptureState state;
  late EvdevReader reader;

  setUp(() {
    devices = _Devices()
      ..byPath['/dev/input/event0'] = _keyboard()
      ..byPath['/dev/input/event1'] = _mouse()
      ..byPath['/dev/input/event2'] = _Fake(
        'Power Button',
        types: const [Evdev.keyType],
        keys: const [116],
      )
      ..byPath['/dev/input/event3'] = _Fake(
        UinputDevice.deviceName,
        types: const [Evdev.keyType],
        keys: const [Evdev.keyA, Evdev.keyEnter],
      );
    state = EvdevCaptureState();
    reader = EvdevReader(
      devices,
      state,
      list: (_) => devices.byPath.keys.toList(),
    );
  });

  test('reads keyboards and pointers, not other devices nor its own', () {
    reader.scan();

    expect(reader.readable, 2);
    expect(devices.byFd.values.map((device) => device.name), [
      'AT Translated Set 2 keyboard',
      'Logitech mouse',
    ]);
  });

  test('counts the devices it may not read', () {
    devices.denied.addAll(['/dev/input/event0', '/dev/input/event1']);
    reader.scan();

    expect(reader.readable, 0);
    expect(reader.denied, 2);
  });

  test('holds the devices while capturing, and only then', () {
    reader.scan();
    state.start();
    reader.applyHolds();
    expect(devices.grabs.map((grab) => grab.$2), [1, 1]);

    state.stop();
    reader.applyHolds();
    expect(devices.grabs.map((grab) => grab.$2), [1, 1, 0, 0]);
  });

  test('a keyboard with keys down when the capture starts waits for them '
      'to come up', () {
    devices.byPath['/dev/input/event0']?.down = [Evdev.keyLeftCtrl];
    reader.scan();
    state.start();
    reader.applyHolds();
    expect(devices.grabs, hasLength(1));

    devices.byPath['/dev/input/event0']?.waiting.addAll([
      (Evdev.keyType, Evdev.keyLeftCtrl, 0),
      (Evdev.synType, Evdev.synReport, 0),
    ]);
    reader.pump(0);
    expect(devices.grabs, hasLength(2));
  });

  test('reads what a held device sends', () {
    reader.scan();
    state.start();
    devices.byPath['/dev/input/event1']?.waiting.addAll([
      (Evdev.relType, Evdev.relX, 7),
      (Evdev.relType, Evdev.relY, -3),
      (Evdev.synType, Evdev.synReport, 0),
    ]);
    reader.pump(0);

    final move = state.take().single;
    expect((move.x, move.y), (7.0, -3.0));
  });

  test('forgets a device unplugged', () {
    reader.scan();
    devices.byPath['/dev/input/event1']?.gone = true;
    reader.pump(0);
    expect(reader.readable, 1);

    devices.byPath.remove('/dev/input/event1');
    reader.scan();
    expect(reader.readable, 1);
  });
}
