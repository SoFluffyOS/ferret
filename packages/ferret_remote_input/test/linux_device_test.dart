// Runs on a real Linux kernel, with /dev/uinput and /dev/input readable:
// the Linux check on CI sets FERRET_EVDEV_TEST=1. Makes a virtual
// keyboard, then reads it, holds it and lets it go, as capture does.
import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';

final _skip = switch (Platform.isLinux &&
    Platform.environment['FERRET_EVDEV_TEST'] == '1') {
  true => false,
  false => 'needs Linux with /dev/uinput (FERRET_EVDEV_TEST=1)',
};

const _name = 'Ferret test keyboard';
const _keyB = 48;
const _keyQ = 16;
const _keyE = 18;
const _apostrophe = 40;

/// A virtual keyboard of its own, which capture doesn't leave out.
class _Keyboard {
  _Keyboard._(this._syscalls, this._fd);

  static _Keyboard create() {
    final syscalls = FfiUinputSyscalls();
    final fd = syscalls.openWrite(UinputCodec.path);
    expect(fd, greaterThanOrEqualTo(0), reason: 'opening /dev/uinput');
    syscalls.ioctlValue(fd, UinputCodec.uiSetEvBit, UinputCodec.evKey);
    for (var code = 1; code < 128; code++) {
      syscalls.ioctlValue(fd, UinputCodec.uiSetKeyBit, code);
    }

    syscalls.ioctlBytes(fd, UinputCodec.uiDevSetup, UinputCodec.setup(_name));
    syscalls.ioctlValue(fd, UinputCodec.uiDevCreate, 0);
    return _Keyboard._(syscalls, fd);
  }

  final FfiUinputSyscalls _syscalls;
  final int _fd;

  void key(int code, {required bool pressed}) {
    final longSize = _syscalls.longSize;
    final value = switch (pressed) {
      true => 1,
      false => 0,
    };
    _syscalls
      ..write(
        _fd,
        UinputCodec.event(UinputCodec.evKey, code, value, longSize: longSize),
      )
      ..write(
        _fd,
        UinputCodec.event(
          UinputCodec.evSyn,
          UinputCodec.synReport,
          0,
          longSize: longSize,
        ),
      );
  }

  void tap(List<int> codes) {
    for (final code in codes) {
      key(code, pressed: true);
    }

    for (final code in codes.reversed) {
      key(code, pressed: false);
    }
  }

  void close() {
    _syscalls
      ..ioctlValue(_fd, UinputCodec.uiDevDestroy, 0)
      ..close(_fd);
  }
}

/// The event file of the device named [name].
String? _pathOf(String name) {
  for (final entity in Directory('/sys/class/input').listSync()) {
    final base = entity.path.split('/').last;
    if (!base.startsWith('event')) {
      continue;
    }

    final file = File('${entity.path}/device/name');
    if (file.existsSync() && file.readAsStringSync().trim() == name) {
      return '/dev/input/$base';
    }
  }

  return null;
}

void main() {
  late _Keyboard keyboard;
  late String path;
  final syscalls = FfiEvdevSyscalls();

  setUp(() async {
    keyboard = _Keyboard.create();
    String? found;
    for (var tries = 0; tries < 50 && found == null; tries++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      found = _pathOf(_name);
    }

    path = found ?? fail('the virtual keyboard never appeared');
    // udev may take a moment to give the new node its group.
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });

  tearDown(() => keyboard.close());

  /// Reads what reaches a plain reader of the device, without holding it.
  int countBystander(int fd) {
    var count = 0;
    while (true) {
      final bytes = syscalls.read(fd, 24 * 64);
      if (bytes.isEmpty) {
        return count;
      }

      final data = ByteData.sublistView(bytes);
      for (var offset = 0; offset + 24 <= bytes.length; offset += 24) {
        if (data.getUint16(offset + 16, Endian.host) == Evdev.keyType) {
          count++;
        }
      }
    }
  }

  void pumpAll(EvdevReader reader) {
    for (var round = 0; round < 10; round++) {
      reader.pump(20);
    }
  }

  test('switch keys, then hold, type, and let go with Ctrl+Alt+Esc', () {
    final state = EvdevCaptureState(
      text: XkbKeyText.open(KeyboardLayout.us),
    )..switchKeysOn = true;
    final reader = EvdevReader(
      syscalls,
      state,
      list: (_) => [path],
    )..scan();
    expect(reader.readable, 1);
    // What it is, read from sysfs without opening it.
    expect(EvdevReader.sysfsKindOf(path), EvdevKind.keyboard);

    keyboard.tap([Evdev.keyLeftCtrl, Evdev.keyLeftAlt, Evdev.keyRight]);
    pumpAll(reader);
    expect(state.takeSwitchKeys(), [NativeSwitchKey.next]);

    final bystander = syscalls.openRead(path);
    expect(bystander, greaterThanOrEqualTo(0));
    countBystander(bystander);

    reader.prepareStart();
    state.start();
    reader.applyHolds();
    keyboard.tap([Evdev.keyA]);
    pumpAll(reader);
    final typed = state.take().where(
      (event) => event.kind == NativeCaptureKind.key && event.pressed,
    );
    expect(typed.single.code, Evdev.keyA);
    expect(typed.single.text, 'a');
    expect(countBystander(bystander), 0, reason: 'held: nobody else hears');

    keyboard.tap([Evdev.keyLeftCtrl, Evdev.keyLeftAlt, Evdev.keyEscape]);
    pumpAll(reader);
    expect(state.takeEnded(), NativeCaptureEnd.homeKey);
    expect(state.held, isEmpty);

    keyboard.tap([_keyB]);
    pumpAll(reader);
    expect(countBystander(bystander), greaterThan(0), reason: 'let go');

    syscalls.close(bystander);
    reader.closeAll();
  }, skip: _skip);

  test('started with Ctrl and Alt still down, typing comes out plain once '
      'they are up', () {
    final state = EvdevCaptureState(text: XkbKeyText.open(KeyboardLayout.us));
    final reader = EvdevReader(syscalls, state, list: (_) => [path])..scan();

    keyboard
      ..key(Evdev.keyLeftCtrl, pressed: true)
      ..key(Evdev.keyLeftAlt, pressed: true);
    pumpAll(reader);
    reader.prepareStart();
    state.start();
    reader.applyHolds();
    expect(state.held, isEmpty, reason: 'keys down: not held yet');

    keyboard
      ..key(Evdev.keyLeftCtrl, pressed: false)
      ..key(Evdev.keyLeftAlt, pressed: false);
    pumpAll(reader);
    expect(state.held, hasLength(1));

    keyboard.tap([Evdev.keyA]);
    pumpAll(reader);
    final typed = state.take().where(
      (event) => event.kind == NativeCaptureKind.key && event.pressed,
    );
    expect(typed.single.text, 'a');
    expect(typed.single.modifiers, 0);
    reader.closeAll();
  }, skip: _skip);

  test('Shift held on two keyboards comes up once both let go', () {
    final text = XkbKeyText.open(KeyboardLayout.us);
    expect(text, isNotNull, reason: 'libxkbcommon');
    text
      ?..key(Evdev.keyLeftShift, pressed: true)
      ..key(Evdev.keyLeftShift, pressed: true)
      ..key(Evdev.keyLeftShift, pressed: false)
      // A start while the second keyboard still holds it.
      ..resetKeys(modifiers: {Evdev.keyLeftShift: 1});
    expect(text?.key(Evdev.keyA, pressed: true), 'A');
    text
      ?..key(Evdev.keyA, pressed: false)
      ..key(Evdev.keyLeftShift, pressed: false);
    expect(text?.key(Evdev.keyA, pressed: true), 'a');

    // Let go of while the devices were closed: a start brings it up.
    text
      ?..key(Evdev.keyA, pressed: false)
      ..key(Evdev.keyLeftShift, pressed: true)
      ..resetKeys();
    expect(text?.key(Evdev.keyA, pressed: true), 'a');

    // Two keyboards held it, one let go while closed: one press stays, and
    // the other keyboard's release brings it up.
    text
      ?..key(Evdev.keyA, pressed: false)
      ..key(Evdev.keyLeftShift, pressed: true)
      ..key(Evdev.keyLeftShift, pressed: true)
      ..resetKeys(modifiers: {Evdev.keyLeftShift: 1})
      ..key(Evdev.keyLeftShift, pressed: false);
    expect(text?.key(Evdev.keyA, pressed: true), 'a');
  }, skip: _skip);

  test('the layout types Shift, AltGr and dead keys', () {
    final us = XkbKeyText.open(KeyboardLayout.us);
    expect(us, isNotNull, reason: 'libxkbcommon');
    us?.key(Evdev.keyLeftShift, pressed: true);
    expect(us?.key(Evdev.keyA, pressed: true), 'A');

    final german = XkbKeyText.open(const KeyboardLayout('de'));
    german?.key(Evdev.keyRightAlt, pressed: true);
    expect(german?.key(_keyQ, pressed: true), '@');

    final international = XkbKeyText.open(
      const KeyboardLayout('us', variant: 'intl'),
    );
    expect(international?.key(_apostrophe, pressed: true), '');
    international?.key(_apostrophe, pressed: false);
    expect(international?.key(_keyE, pressed: true), 'é');
  }, skip: _skip);
}
