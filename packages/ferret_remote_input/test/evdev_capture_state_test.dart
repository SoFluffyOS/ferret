import 'package:ferret_remote_input/src/linux/evdev_capture_state.dart';
import 'package:ferret_remote_input/src/linux/evdev_codes.dart';
import 'package:ferret_remote_input/src/messages.g.dart';
import 'package:flutter_test/flutter_test.dart';

const _keyboard = 1;
const _mouse = 2;
const _touchpad = 3;
const _keyQ = 16;

/// A layout that types the letter keys it knows, Shift for capitals, and
/// '@' for AltGr+Q.
class _Layout implements KeyText {
  final Set<int> _down = {};

  @override
  String? key(int code, {required bool pressed}) {
    if (!pressed) {
      _down.remove(code);
      return '';
    }

    _down.add(code);
    if (code == _keyQ && _down.contains(Evdev.keyRightAlt)) {
      return '@';
    }

    final letter = switch (code) {
      Evdev.keyA => 'a',
      _keyQ => 'q',
      _ => '',
    };
    if (_down.contains(Evdev.keyLeftShift)) {
      return letter.toUpperCase();
    }

    return letter;
  }

  @override
  void reset() => _down.clear();
}

void main() {
  late EvdevCaptureState state;
  var now = Duration.zero;

  void key(int code, int value, {int device = _keyboard}) {
    now += const Duration(milliseconds: 10);
    state.handle(device, Evdev.keyType, code, value, now);
  }

  void press(int code) => key(code, 1);
  void release(int code) => key(code, 0);

  void rel(int code, int value) =>
      state.handle(_mouse, Evdev.relType, code, value, now);

  setUp(() {
    now = Duration.zero;
    state = EvdevCaptureState(text: _Layout())
      ..addDevice(_keyboard, .keyboard)
      ..addDevice(_mouse, .mouse);
  });

  test('tells a keyboard, a mouse and a touchpad apart', () {
    List<int> bits(List<int> set) {
      final bytes = List.filled(0x300 ~/ 8, 0);
      for (final bit in set) {
        bytes[bit ~/ 8] |= 1 << (bit % 8);
      }

      return bytes;
    }

    expect(
      EvdevKind.of(
        types: bits([Evdev.keyType]),
        keys: bits([Evdev.keyA, Evdev.keyEnter]),
        relative: bits([]),
        absolute: bits([]),
      ),
      EvdevKind.keyboard,
    );
    expect(
      EvdevKind.of(
        types: bits([Evdev.keyType, Evdev.relType]),
        keys: bits([Evdev.btnLeft]),
        relative: bits([Evdev.relX, Evdev.relY]),
        absolute: bits([]),
      ),
      EvdevKind.mouse,
    );
    expect(
      EvdevKind.of(
        types: bits([Evdev.keyType, Evdev.absType]),
        keys: bits([Evdev.btnToolFinger, Evdev.btnTouch, Evdev.btnLeft]),
        relative: bits([]),
        absolute: bits([Evdev.absX, Evdev.absY]),
      ),
      EvdevKind.touchpad,
    );
    // A power button has keys, but no letters.
    expect(
      EvdevKind.of(
        types: bits([Evdev.keyType]),
        keys: bits([116]),
        relative: bits([]),
        absolute: bits([]),
      ),
      isNull,
    );
  });

  test('Ctrl+Alt+→ asks for the next computer while not capturing', () {
    state.switchKeysOn = true;
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyRight);

    expect(state.takeSwitchKeys(), [NativeSwitchKey.next]);
    expect(state.held, isEmpty);
  });

  test('the switch keys wait until they are turned on', () {
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyRight);

    expect(state.takeSwitchKeys(), isEmpty);
  });

  test('a keyboard is held once the keys of the switch are up, and those '
      'releases go to the desktop', () {
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    expect(state.start(), 2 | 4);
    expect(state.held, {_mouse});

    release(Evdev.keyLeftAlt);
    expect(state.held, {_mouse});
    release(Evdev.keyLeftCtrl);
    expect(state.held, {_mouse, _keyboard});
    expect(state.take(), isEmpty);
  });

  test('typing goes over with what it types', () {
    state.start();
    press(Evdev.keyLeftShift);
    press(Evdev.keyA);
    release(Evdev.keyA);
    release(Evdev.keyLeftShift);

    final events = state.take();
    expect(events.map((event) => event.kind), [
      NativeCaptureKind.modifiers,
      NativeCaptureKind.key,
      NativeCaptureKind.key,
      NativeCaptureKind.modifiers,
    ]);
    expect(events[1].text, 'A');
    expect(events[1].modifiers, 1);
    expect(events[1].code, Evdev.keyA);
    expect(events[2].pressed, isFalse);
  });

  test('a repeat goes over as one', () {
    state.start();
    press(Evdev.keyA);
    key(Evdev.keyA, 2);

    final events = state.take();
    expect(events.last.isRepeat, isTrue);
    expect(events.last.pressed, isTrue);
  });

  test('AltGr types as text, not as Ctrl+Alt', () {
    state.start();
    press(Evdev.keyRightAlt);
    press(_keyQ);

    final typed = state.take().last;
    expect(typed.text, '@');
    expect(typed.modifiers, 0);
  });

  test('Ctrl+Alt+Esc lets everything go right away', () {
    state.start();
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyEscape);

    expect(state.takeEnded(), NativeCaptureEnd.homeKey);
    expect(state.capturing, isFalse);
    expect(state.held, isEmpty);
  });

  test('Ctrl+Alt+→ while away asks for the next, once while held', () {
    state.start();
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyRight);
    key(Evdev.keyRight, 2);
    release(Evdev.keyRight);

    expect(state.takeSwitchKeys(), [NativeSwitchKey.next]);
    expect(
      state.take().where((event) => event.kind == NativeCaptureKind.key),
      isEmpty,
    );
  });

  test('the Super key with Ctrl+Alt is no switch', () {
    state.start();
    press(Evdev.keyLeftMeta);
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyEscape);

    expect(state.takeEnded(), isNull);
    expect(state.take().last.code, Evdev.keyEscape);
  });

  test('mouse moves and wheels add up, as the Mac reports them', () {
    state.start();
    rel(Evdev.relX, 3);
    rel(Evdev.relY, -2);
    rel(Evdev.relX, 1);
    rel(Evdev.relWheel, 1);
    rel(Evdev.relHWheel, 1);
    key(Evdev.btnLeft, 1, device: _mouse);

    final events = state.take();
    expect(events[0].kind, NativeCaptureKind.move);
    expect((events[0].x, events[0].y), (4.0, -2.0));
    expect(events[1].kind, NativeCaptureKind.scroll);
    expect(events[1].y, EvdevCaptureState.scrollPerNotch);
    expect(events[1].x, -EvdevCaptureState.scrollPerNotch);
    expect(events[2].kind, NativeCaptureKind.button);
    expect(events[2].code, 0);
  });

  test('a high-resolution wheel counts once', () {
    state
      ..removeDevice(_mouse)
      ..addDevice(_mouse, .mouse, hiResWheel: true)
      ..start();
    rel(Evdev.relWheel, 1);
    rel(Evdev.relWheelHiRes, 120);

    expect(state.take().single.y, EvdevCaptureState.scrollPerNotch);
  });

  test('nothing goes over before the capture, nor after it', () {
    press(Evdev.keyA);
    release(Evdev.keyA);
    rel(Evdev.relX, 5);
    state
      ..start()
      ..stop();
    press(Evdev.keyA);

    expect(state.take(), isEmpty);
  });

  group('a touchpad', () {
    void touch(int code, int value) {
      state.handle(_touchpad, Evdev.keyType, code, value, now);
    }

    void at(int x, int y) {
      state
        ..handle(_touchpad, Evdev.absType, Evdev.absX, x, now)
        ..handle(_touchpad, Evdev.absType, Evdev.absY, y, now)
        ..handle(_touchpad, Evdev.synType, Evdev.synReport, 0, now);
      now += const Duration(milliseconds: 10);
    }

    setUp(() {
      state
        ..addDevice(_touchpad, .touchpad, touchScale: 1)
        ..start();
    });

    test('one finger moves the pointer', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolFinger, 1);
      at(100, 100);
      at(110, 95);
      now += const Duration(milliseconds: 300);
      touch(Evdev.btnTouch, 0);

      final events = state.take();
      expect(events.single.kind, NativeCaptureKind.move);
      expect((events.single.x, events.single.y), (10.0, -5.0));
    });

    test('two fingers scroll, the content following them', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolDoubleTap, 1);
      at(100, 100);
      at(100, 130);

      final events = state.take();
      expect(events.single.kind, NativeCaptureKind.scroll);
      expect(events.single.y, 30);
    });

    test('a tap clicks, a two-finger tap right-clicks', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolFinger, 1);
      at(100, 100);
      touch(Evdev.btnTouch, 0);
      touch(Evdev.btnToolFinger, 0);
      now += const Duration(milliseconds: 500);
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolDoubleTap, 1);
      at(200, 100);
      touch(Evdev.btnTouch, 0);

      final clicks = state.take();
      expect(clicks.map((event) => (event.code, event.pressed)), [
        (0, true),
        (0, false),
        (1, true),
        (1, false),
      ]);
    });

    test('a long touch is no tap', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolFinger, 1);
      at(100, 100);
      now += const Duration(seconds: 1);
      touch(Evdev.btnTouch, 0);

      expect(state.take(), isEmpty);
    });
  });
}
