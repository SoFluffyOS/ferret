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
  List<int> leds = const [];

  /// Devices another program holds: grabbing them fails.
  final Set<String> heldElsewhere = {};

  /// The kernel won't say what is down.
  bool keyStateFails = false;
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
    if (keyStateFails && request == Evdev.keyStateRequest(length)) {
      return null;
    }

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
      _ when request == Evdev.ledRequest(length) => leds,
      _ => const <int>[],
    };
    for (final bit in bits) {
      bytes[bit ~/ 8] |= 1 << (bit % 8);
    }

    return bytes;
  }

  @override
  int ioctlValue(int fd, int request, int value) {
    final device = byFd[fd];
    if (value == 1 && heldElsewhere.any((path) => byPath[path] == device)) {
      return -1;
    }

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

class _Locks implements KeyText {
  bool caps = false;
  bool num = false;

  @override
  String? key(int code, {required bool pressed, bool repeat = false}) => null;

  @override
  bool get levelThree => false;

  @override
  void resetKeys({Map<int, int> modifiers = const {}}) {}

  @override
  void syncLocks({required bool caps, required bool num}) {
    this.caps = caps;
    this.num = num;
  }
}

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
      seat: 'seat0',
      seatOf: (_) => 'seat0',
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

    devices.byPath['/dev/input/event0']
      ?..down = []
      ..waiting.addAll([
        (Evdev.keyType, Evdev.keyLeftCtrl, 0),
        (Evdev.synType, Evdev.synReport, 0),
      ]);
    reader.pump(0);
    expect(devices.grabs, hasLength(2));
  });

  test('a device found with a key down once held is let go again', () {
    reader.scan();
    state.start();
    devices.byPath['/dev/input/event0']?.down = [Evdev.keyA];
    reader.applyHolds();

    // The keyboard held, then let go (the desktop saw that key go down);
    // the mouse held.
    expect(devices.grabs.map((grab) => grab.$2), [1, 0, 1]);
    expect(state.held, isNot(contains(1)));
  });

  test('dropped events: what is down is asked again', () {
    reader.scan();
    devices.byPath['/dev/input/event0']
      ?..down = [Evdev.keyA]
      ..waiting.add((Evdev.synType, Evdev.synDropped, 0));
    reader.pump(0);
    state.start();

    expect(state.held, isNot(contains(1)));
  });

  test('a path skipped once is looked at again when a keyboard gets it', () {
    var made = DateTime(2026);
    final reusing = EvdevReader(
      devices,
      state,
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (_) => 'seat0',
      changedAt: (_) => made,
    )..scan();
    expect(reusing.readable, 2);

    // Same node: still the power button, not opened again.
    devices.byPath['/dev/input/event2'] = _keyboard();
    reusing.scan();
    expect(reusing.readable, 2);

    // A new node behind the same path: looked at again.
    made = DateTime(2027);
    reusing.scan();
    expect(reusing.readable, 3);
  });

  test("leaves out ydotool's virtual device", () {
    devices.byPath['/dev/input/event4'] = _Fake(
      'ydotoold virtual device',
      types: const [Evdev.keyType],
      keys: const [Evdev.keyA, Evdev.keyEnter],
    );
    reader.scan();

    expect(reader.readable, 2);
  });

  test('a keyboard another program holds is no keyboard taken', () {
    devices.heldElsewhere.add('/dev/input/event0');
    reader.scan();
    state.start();
    reader.applyHolds();

    expect(reader.taken, isFalse);
  });

  test('a hold is let go when the kernel won\'t say what is down', () {
    reader.scan();
    devices.keyStateFails = true;
    state.start();
    reader.applyHolds();

    expect(devices.grabs.map((grab) => grab.$2), [1, 0, 1, 0]);
    // Not held, and not waiting on a key: the capture doesn't have it.
    expect(reader.taken, isFalse);
  });

  test('a failed query after dropped events is tried again', () {
    reader.scan();
    state.start();
    reader.applyHolds();
    devices.byPath['/dev/input/event0']?.waiting.add((
      Evdev.keyType,
      Evdev.keyA,
      1,
    ));
    reader.pump(0);
    state.take();

    devices
      ..keyStateFails = true
      ..byPath['/dev/input/event0']?.waiting.add((
        Evdev.synType,
        Evdev.synDropped,
        0,
      ));
    reader.pump(0);
    expect(state.take(), isEmpty, reason: 'unknown is not up');

    devices.keyStateFails = false;
    reader.pump(0);
    final up = state.take().single;
    expect((up.code, up.pressed), (Evdev.keyA, false));
  });

  test('a mouse another program holds is no capture', () {
    devices.heldElsewhere.add('/dev/input/event1');
    reader.scan();
    state.start();
    reader.applyHolds();

    expect(reader.taken, isFalse);
  });

  test('a second keyboard another program holds is no capture', () {
    devices.byPath['/dev/input/event5'] = _keyboard();
    devices.heldElsewhere.add('/dev/input/event5');
    reader.scan();
    state.start();
    reader.applyHolds();

    expect(reader.taken, isFalse);
  });

  test('a keyboard of this seat it may not read is no capture', () {
    devices.byPath['/dev/input/event6'] = _keyboard();
    devices.denied.add('/dev/input/event6');
    final watched = EvdevReader(
      devices,
      state,
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (_) => 'seat0',
      sysfsKind: (path) => switch (path) {
        '/dev/input/event6' => EvdevKind.keyboard,
        _ => null,
      },
    )..scan();
    state.start();
    watched.applyHolds();

    expect(watched.deniedInputs, 1);
    expect(watched.taken, isFalse);
  });

  test('reads sysfs capability bitmaps as the ioctls lay them out', () {
    // KEY_A (30) and KEY_ENTER (28) in the low word, BTN_LEFT (0x110, bit
    // 16 of the fifth word) above it.
    final bits = EvdevReader.bitsFromSysfs('10000 0 0 0 50000000');
    expect(Evdev.hasBit(bits, Evdev.keyA), isTrue);
    expect(Evdev.hasBit(bits, Evdev.keyEnter), isTrue);
    expect(Evdev.hasBit(bits, Evdev.btnLeft), isTrue);
    expect(Evdev.hasBit(bits, Evdev.keyEscape), isFalse);

    // A word with only its top bit: bit 63, and none below it.
    final top = EvdevReader.bitsFromSysfs('8000000000000000');
    expect(Evdev.hasBit(top, 63), isTrue);
    expect(
      [for (var bit = 0; bit < 63; bit++) Evdev.hasBit(top, bit)],
      [
        for (var bit = 0; bit < 63; bit++) false,
      ],
    );
  });

  test('a hold another program had last time is tried again', () {
    devices.heldElsewhere.add('/dev/input/event0');
    reader.scan();
    state.start();
    reader.applyHolds();
    expect(reader.taken, isFalse);
    state.stop();
    reader.applyHolds();

    devices.heldElsewhere.clear();
    reader.prepareStart();
    state.start();
    reader.applyHolds();
    expect(reader.taken, isTrue);
  });

  test('a device whose seat can\'t be told is ours on one seat only', () {
    EvdevReader reader({required bool one}) => EvdevReader(
      devices,
      EvdevCaptureState(),
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (_) => null,
      isOneSeat: () => one,
    )..scan();

    expect(reader(one: true).readable, 2);
    expect(reader(one: false).readable, 0);
  });

  test('a seat that couldn\'t be told is looked at again', () {
    String? seat;
    var one = false;
    final reader = EvdevReader(
      devices,
      EvdevCaptureState(),
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (_) => seat,
      isOneSeat: () => one,
    )..scan();
    expect(reader.readable, 0);

    // The seat list answers now.
    one = true;
    reader.scan();
    expect(reader.readable, 2);
  });

  test("another seat's keyboard is left alone", () {
    final seated = EvdevReader(
      devices,
      state,
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (path) => switch (path) {
        '/dev/input/event0' => 'seat1',
        _ => 'seat0',
      },
    )..scan();

    expect(seated.readable, 1);
  });

  test('the keyboard lights set the layout\'s locks before a capture', () {
    final text = _Locks();
    final locked = EvdevReader(
      devices,
      EvdevCaptureState(text: text),
      list: (_) => devices.byPath.keys.toList(),
      seat: 'seat0',
      seatOf: (_) => 'seat0',
    )..scan();
    devices.leds = [Evdev.ledCapsLock];
    locked.prepareStart();

    expect(text.caps, isTrue);
    expect(text.num, isFalse);
  });

  test('reads what a held device sends', () {
    reader.scan();
    state.start();
    reader.applyHolds();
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
