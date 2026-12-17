import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';

const _keyboard = 1;
const _mouse = 2;
const _touchpad = 3;
const _keyQ = 16;

/// A layout that types the letter keys it knows, Shift for capitals, and
/// '@' for AltGr+Q, and that counts presses as libxkbcommon does: a key
/// pressed twice needs two releases.
class _Layout implements KeyText {
  final Map<int, int> _presses = {};

  Set<int> get _down => {
    for (final MapEntry(:key, :value) in _presses.entries)
      if (value > 0) key,
  };

  @override
  bool get levelThree => _down.contains(Evdev.keyRightAlt);

  @override
  void syncLocks({required bool caps, required bool num}) {}

  @override
  String? key(int code, {required bool pressed, bool repeat = false}) {
    if (repeat) {
      return _typed(code);
    }

    if (!pressed) {
      _presses[code] = (_presses[code] ?? 1) - 1;
      return '';
    }

    final typed = _typed(code);
    _presses[code] = (_presses[code] ?? 0) + 1;
    return typed;
  }

  String _typed(int code) {
    if (code == _keyQ && _down.contains(Evdev.keyRightAlt)) {
      return '@';
    }

    final letter = switch (code) {
      Evdev.keyA => 'a',
      _keyQ => 'q',
      _ => '',
    };
    if (_down.contains(Evdev.keyLeftCtrl) && letter.isNotEmpty) {
      return String.fromCharCode(letter.codeUnitAt(0) - 0x60);
    }
    if (_down.contains(Evdev.keyLeftShift)) {
      return letter.toUpperCase();
    }

    return letter;
  }

  @override
  void resetKeys({Set<int> modifiers = const {}}) {
    _presses.removeWhere(
      (code, _) =>
          code != Evdev.keyLeftShift &&
          code != Evdev.keyRightAlt &&
          code != Evdev.keyLeftCtrl,
    );
    for (final code in [
      Evdev.keyLeftShift,
      Evdev.keyRightAlt,
      Evdev.keyLeftCtrl,
    ]) {
      _presses[code] = switch (modifiers.contains(code)) {
        true => 1,
        false => 0,
      };
    }
  }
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

  /// Starts, and the reader holds every device it can.
  void startHeld() {
    state.start();
    for (final id in state.held) {
      state.confirmHeld(id, {});
    }
  }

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
    // The other computer hears them come up; the translator keeps the
    // switch's own Ctrl and Alt from it.
    expect(state.take().map((event) => event.modifiers), [2, 0]);
  });

  test('typing goes over with what it types', () {
    startHeld();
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
    startHeld();
    press(Evdev.keyA);
    key(Evdev.keyA, 2);

    final events = state.take();
    expect(events.last.isRepeat, isTrue);
    expect(events.last.pressed, isTrue);
  });

  test('AltGr types as text, not as Ctrl+Alt', () {
    startHeld();
    press(Evdev.keyRightAlt);
    press(_keyQ);

    final typed = state.take().last;
    expect(typed.text, '@');
    expect(typed.modifiers, 0);
  });

  test('Ctrl+Alt+Esc lets everything go right away', () {
    startHeld();
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyEscape);

    expect(state.takeEnded(), NativeCaptureEnd.homeKey);
    expect(state.capturing, isFalse);
    expect(state.held, isEmpty);
  });

  test('Ctrl+Alt+→ while away asks for the next, once while held', () {
    startHeld();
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
    startHeld();
    press(Evdev.keyLeftMeta);
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    press(Evdev.keyEscape);

    expect(state.takeEnded(), isNull);
    expect(state.take().last.code, Evdev.keyEscape);
  });

  test('mouse moves and wheels add up, as the Mac reports them', () {
    startHeld();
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
      ..addDevice(_mouse, .mouse, hiResWheel: true);
    startHeld();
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

  test(
    'a modifier held when the capture starts comes up in the layout too',
    () {
      press(Evdev.keyLeftCtrl);
      press(Evdev.keyLeftAlt);
      state.start();
      release(Evdev.keyLeftCtrl);
      release(Evdev.keyLeftAlt);
      for (final id in state.held) {
        state.confirmHeld(id, {});
      }

      state.take();
      press(Evdev.keyA);
      final typed = state.take().last;
      expect(typed.text, 'a');
      expect(typed.modifiers, 0);
    },
  );

  test('a modifier let go of while the devices were closed comes up', () {
    // Shift down, then its release missed: the devices were closed.
    press(Evdev.keyLeftShift);
    state
      ..resync(_keyboard, {})
      ..take();
    startHeld();

    press(Evdev.keyA);
    expect(state.take().last.text, 'a');
  });

  test('a modifier held long enough to repeat comes up', () {
    startHeld();
    press(Evdev.keyLeftCtrl);
    key(Evdev.keyLeftCtrl, 2);
    key(Evdev.keyLeftCtrl, 2);
    release(Evdev.keyLeftCtrl);
    state.take();

    press(Evdev.keyA);
    expect(state.take().last.text, 'a');
  });

  test('Ctrl+Alt+Esc on a keyboard not held yet still goes home', () {
    press(Evdev.keyLeftCtrl);
    press(Evdev.keyLeftAlt);
    state.start();
    press(Evdev.keyEscape);

    expect(state.takeEnded(), NativeCaptureEnd.homeKey);
    expect(state.held, isEmpty);
  });

  test('letting go of a modifier on a keyboard not held yet goes over', () {
    press(Evdev.keyLeftShift);
    state.start();
    release(Evdev.keyLeftShift);

    final change = state.take().single;
    expect(change.kind, NativeCaptureKind.modifiers);
    expect(change.modifiers, 0);
  });

  test('a keyboard plugged in while capturing is held', () {
    state
      ..start()
      ..addDevice(9, .keyboard);

    expect(state.held, contains(9));
  });

  test('a held keyboard unplugged lets its keys up on the other computer', () {
    startHeld();
    press(Evdev.keyA);
    state
      ..take()
      ..removeDevice(_keyboard);

    final up = state.take().single;
    expect((up.code, up.pressed), (Evdev.keyA, false));
  });

  test('a key down when the reader holds a device makes it wait again', () {
    state.start();
    expect(state.confirmHeld(_keyboard, {Evdev.keyA}), isFalse);
    expect(state.held, isNot(contains(_keyboard)));

    release(Evdev.keyA);
    expect(state.held, contains(_keyboard));
    expect(state.confirmHeld(_keyboard, {}), isTrue);
  });

  test('keys dropped by the kernel are asked again', () {
    press(Evdev.keyA);
    state
      ..resync(_keyboard, {})
      ..start();

    expect(state.held, contains(_keyboard));
  });

  test('a key the kernel dropped the release of comes up there too', () {
    startHeld();
    press(Evdev.keyA);
    state
      ..take()
      ..resync(_keyboard, {});

    final up = state.take().single;
    expect((up.code, up.pressed), (Evdev.keyA, false));
  });

  test('a mouse unplugged mid-drag lets its button up there', () {
    startHeld();
    key(Evdev.btnLeft, 1, device: _mouse);
    state
      ..take()
      ..removeDevice(_mouse);

    final up = state.take().single;
    expect(
      (up.kind, up.code, up.pressed),
      (
        NativeCaptureKind.button,
        0,
        false,
      ),
    );
  });

  test('a button two mice hold comes up only when both let go', () {
    state.addDevice(5, .mouse);
    startHeld();
    key(Evdev.btnLeft, 1, device: _mouse);
    key(Evdev.btnLeft, 1, device: 5);
    state
      ..take()
      ..removeDevice(_mouse);
    expect(state.take(), isEmpty);

    key(Evdev.btnLeft, 0, device: 5);
    expect(state.take().single.pressed, isFalse);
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
      state.addDevice(_touchpad, .touchpad, touchScale: 1);
      startHeld();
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

    test('a tap after a two-finger scroll is a click', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolDoubleTap, 1);
      at(100, 100);
      at(100, 200);
      touch(Evdev.btnTouch, 0);
      touch(Evdev.btnToolDoubleTap, 0);
      state.take();
      now += const Duration(milliseconds: 500);

      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolFinger, 1);
      at(300, 300);
      touch(Evdev.btnTouch, 0);

      expect(state.take().first.code, 0);
    });

    test('pressing the pad is a click, not a click and a tap', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolFinger, 1);
      at(100, 100);
      state.handle(_touchpad, Evdev.keyType, Evdev.btnLeft, 1, now);
      state.handle(_touchpad, Evdev.keyType, Evdev.btnLeft, 0, now);
      touch(Evdev.btnTouch, 0);

      expect(state.take(), hasLength(2));
    });

    test('a two-finger press lets up the right button, fingers or not', () {
      touch(Evdev.btnTouch, 1);
      touch(Evdev.btnToolDoubleTap, 1);
      at(100, 100);
      state.handle(_touchpad, Evdev.keyType, Evdev.btnLeft, 1, now);
      touch(Evdev.btnToolDoubleTap, 0);
      touch(Evdev.btnToolFinger, 1);
      state.handle(_touchpad, Evdev.keyType, Evdev.btnLeft, 0, now);

      expect(state.take().map((event) => (event.code, event.pressed)), [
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
