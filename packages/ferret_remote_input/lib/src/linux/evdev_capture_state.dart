import 'package:ferret_remote_input/ferret_remote_input.dart';

/// What an input device is, from the codes it says it has.
enum EvdevKind {
  keyboard,
  mouse,

  /// Absolute fingers, which libinput turns into a pointer; here they are
  /// turned into moves, scrolls and taps.
  touchpad;

  /// The kind of a device with these capability bits, or null for one that
  /// isn't a keyboard or pointer (power button, lid switch, tablet).
  static EvdevKind? of({
    required List<int> types,
    required List<int> keys,
    required List<int> relative,
    required List<int> absolute,
  }) {
    final hasKeys = Evdev.hasBit(types, Evdev.keyType);
    if (Evdev.hasBit(types, Evdev.relType) &&
        Evdev.hasBit(relative, Evdev.relX) &&
        Evdev.hasBit(relative, Evdev.relY) &&
        Evdev.hasBit(keys, Evdev.btnLeft)) {
      return mouse;
    }

    if (Evdev.hasBit(types, Evdev.absType) &&
        Evdev.hasBit(absolute, Evdev.absX) &&
        Evdev.hasBit(keys, Evdev.btnToolFinger) &&
        Evdev.hasBit(keys, Evdev.btnTouch)) {
      return touchpad;
    }

    if (hasKeys &&
        Evdev.hasBit(keys, Evdev.keyA) &&
        Evdev.hasBit(keys, Evdev.keyEnter)) {
      return keyboard;
    }

    return null;
  }
}

/// What a key types in the keyboard layout, told the keys so it follows
/// Shift, AltGr, the locks and dead keys itself. Modifiers and locks are
/// told always, other keys only while they are held from the desktop.
abstract interface class KeyText {
  /// [code] went down or up, or [repeat]ed. Returns what a press types: ''
  /// for nothing, null when the layout isn't known, so the key goes over as
  /// a key. A repeat changes nothing, as the layout wants it.
  String? key(int code, {required bool pressed, bool repeat = false});

  /// Forgets keys other than modifiers and locks, and a pending dead key,
  /// and takes [modifiers] as the ones held now, with how many keyboards
  /// hold each: one let go of while the devices were closed comes up, one
  /// pressed then goes down.
  void resetKeys({Map<int, int> modifiers = const {}});

  /// Caps Lock and Num Lock as the keyboard's lights show them.
  void syncLocks({required bool caps, required bool num});

  /// Whether AltGr (the third level) is on, as opposed to a plain right Alt.
  bool get levelThree;
}

/// No layout: every key goes over as a key, by its place on the keyboard.
class NoKeyText implements KeyText {
  const NoKeyText();

  @override
  String? key(int code, {required bool pressed, bool repeat = false}) => null;

  @override
  void resetKeys({Map<int, int> modifiers = const {}}) {}

  @override
  void syncLocks({required bool caps, required bool num}) {}

  @override
  bool get levelThree => false;
}

/// Linux capture's decisions, without a device in sight: which devices to
/// hold, what goes to the other computer, and the switch keys, Ctrl+Alt+→
/// and Ctrl+Alt+Esc. A device is only held once nothing is down on it, or
/// the desktop would never hear those keys come up, such as the Ctrl and
/// Alt of the switch.
class EvdevCaptureState {
  EvdevCaptureState({KeyText? text}) : _text = text ?? const NoKeyText();

  /// Pixels of scrolling per wheel notch, as the injectors use.
  static const scrollPerNotch = 40.0;

  /// A finger down and up this quickly, moving fewer pixels than this, is
  /// a tap.
  static const tapTime = Duration(milliseconds: 180);
  static const tapSlop = 12.0;

  final KeyText _text;
  final Map<int, _Device> _devices = {};
  final List<NativeCapturedEvent> _queued = [];
  final List<NativeSwitchKey> _switchKeys = [];

  /// Keys of a switch, held back until they come up.
  final Set<(int, int)> _switchHeld = {};

  bool switchKeysOn = false;
  bool _capturing = false;
  NativeCaptureEnd? _ended;
  int _sentModifiers = 0;
  double _moveX = 0;
  double _moveY = 0;
  double _scrollX = 0;
  double _scrollY = 0;

  bool get capturing => _capturing;

  /// The devices to hold now.
  Set<int> get held => {
    for (final MapEntry(:key, :value) in _devices.entries)
      if (value.wanted) key,
  };

  /// The reader holds device [id] now, with [down] the keys down on it
  /// then. Returns false when something went down meanwhile, which the
  /// desktop saw: the device is let go of again until it comes up.
  bool confirmHeld(int id, Set<int> down) {
    final device = _devices[id];
    if (device == null || !device.wanted) {
      return false;
    }

    if (down.isNotEmpty) {
      device
        ..pressed.clear()
        ..pressed.addAll(down)
        ..wanted = false;
      return false;
    }

    device.held = true;
    return true;
  }

  /// Device [id] is held, the kernel having said nothing was down on it.
  bool isHeld(int id) => _devices[id]?.held ?? false;

  /// Device [id] is held, or waits for keys held before the capture to
  /// come up: either way the capture has it.
  bool heldOrWaiting(int id) {
    final device = _devices[id];
    if (device == null) {
      return false;
    }

    return device.held || (!device.wanted && device.pressed.isNotEmpty);
  }

  /// The keys down on device [id] as the kernel says, after events were
  /// dropped or before a capture.
  void resync(int id, Set<int> down) {
    final device = _devices[id];
    if (device == null) {
      return;
    }

    // Held, what went over and is up now comes up on the other computer
    // too: the kernel dropped its release.
    if (_capturing && device.held) {
      _releaseGone(device, device.pressed.difference(down));
    }

    device
      ..pressed.clear()
      ..pressed.addAll(down)
      ..touch.reset();
    if (_capturing && !device.held) {
      device.wanted = down.isEmpty;
    }
  }

  /// [codes] of [device] went up without a word: what of them went over
  /// comes up there.
  void _releaseGone(_Device device, Set<int> codes) {
    for (final code in codes) {
      if (device.buttons.remove(code) case final button?) {
        _buttonUp(button);
        continue;
      }

      if (code < Evdev.firstButton && !_isModifier(code)) {
        _queue(_keyUp(code));
      }
    }

    _queueModifiers();
  }

  void syncLocks({required bool caps, required bool num}) =>
      _text.syncLocks(caps: caps, num: num);

  /// Device [id] appeared, with [down] the keys and buttons down on it now.
  void addDevice(
    int id,
    EvdevKind kind, {
    Set<int> down = const {},
    bool hiResWheel = false,
    double touchScale = 0.1,
  }) {
    _devices[id] = _Device(kind, hiResWheel: hiResWheel, touchScale: touchScale)
      ..pressed.addAll(down)
      // Plugged in while capturing: held as soon as the reader can.
      ..wanted = _capturing && down.isEmpty;
  }

  /// Device [id] went away. What was down on it while held comes up on the
  /// other computer.
  void removeDevice(int id) {
    final device = _devices.remove(id);
    if (device == null || !_capturing || !device.held) {
      return;
    }

    _releaseGone(device, {...device.pressed, ...device.buttons.keys});
  }

  /// The modifier bits held on every keyboard: 1 shift, 2 control, 4 alt,
  /// 8 meta (the Super key).
  int get modifiers {
    final down = {
      for (final device in _devices.values) ...device.pressed,
    };
    var bits = 0;
    if (down.contains(Evdev.keyLeftShift) ||
        down.contains(Evdev.keyRightShift)) {
      bits |= 1;
    }

    if (down.contains(Evdev.keyLeftCtrl) || down.contains(Evdev.keyRightCtrl)) {
      bits |= 2;
    }

    if (down.contains(Evdev.keyLeftAlt) || down.contains(Evdev.keyRightAlt)) {
      bits |= 4;
    }

    if (down.contains(Evdev.keyLeftMeta) || down.contains(Evdev.keyRightMeta)) {
      bits |= 8;
    }

    return bits;
  }

  /// Starts taking the keyboards and pointers; returns the modifiers held.
  int start() {
    _capturing = true;
    _ended = null;
    _queued.clear();
    _switchHeld.clear();
    _moveX = 0;
    _moveY = 0;
    _scrollX = 0;
    _scrollY = 0;
    // How many keyboards hold each modifier, for the layout.
    final holding = <int, int>{};
    for (final device in _devices.values) {
      for (final code in device.pressed.where(_isModifier)) {
        holding[code] = (holding[code] ?? 0) + 1;
      }
    }

    _text.resetKeys(modifiers: holding);
    for (final device in _devices.values) {
      device
        ..wanted = device.pressed.isEmpty
        ..held = false
        ..buttons.clear()
        ..touch.reset();
    }

    _sentModifiers = modifiers;
    return _sentModifiers;
  }

  void stop() {
    _capturing = false;
    for (final device in _devices.values) {
      device
        ..wanted = false
        ..held = false;
    }
  }

  /// Why the capture ended here, once.
  NativeCaptureEnd? takeEnded() {
    final ended = _ended;
    _ended = null;
    return ended;
  }

  List<NativeSwitchKey> takeSwitchKeys() {
    final keys = [..._switchKeys];
    _switchKeys.clear();
    return keys;
  }

  /// What was taken since the last call, in order, with moves and scrolls
  /// added up in between.
  List<NativeCapturedEvent> take() {
    _takeMotion();
    final events = [..._queued];
    _queued.clear();
    return events;
  }

  /// One event of device [id], at [time].
  void handle(int id, int type, int code, int value, Duration time) {
    final device = _devices[id];
    if (device == null) {
      return;
    }

    switch (type) {
      case Evdev.keyType:
        _key(id, device, code, value, time);
      case Evdev.relType:
        if (_capturing && device.held) {
          _relative(device, code, value);
        }
      case Evdev.absType:
        device.touch.axis(code, value);
      case Evdev.synType when code == Evdev.synReport:
        if (_capturing && device.held && device.kind == .touchpad) {
          _touchFrame(device, time);
        }
    }
  }

  void _key(int id, _Device device, int code, int value, Duration time) {
    if (value == 0) {
      device.pressed.remove(code);
    }

    if (value == 1) {
      device.pressed.add(code);
    }

    if (device.kind == .touchpad) {
      _touchKey(device, code, value, time);
    }

    // Modifiers and locks reach the layout always, so it never holds one
    // the keyboard let go of.
    String? lockText;
    if (_followsAlways(code) && value != 2) {
      lockText = _text.key(code, pressed: value == 1);
    }

    if (!_capturing) {
      if (value == 1 && switchKeysOn) {
        _switchKey(code);
      }

      return;
    }

    if (!device.held) {
      _keyNotHeld(device, code, value);
      return;
    }

    if (code >= Evdev.firstButton) {
      _button(device, code, value);
      return;
    }

    if (_switchHeld.contains((id, code))) {
      if (value == 0) {
        _switchHeld.remove((id, code));
      }

      return;
    }

    final text = switch (_followsAlways(code)) {
      true => lockText,
      false => _text.key(code, pressed: value != 0, repeat: value == 2),
    };
    if (_isModifier(code)) {
      _queueModifiers();
      return;
    }

    if (value == 1 && _isSwitch(text)) {
      if (code == Evdev.keyEscape) {
        _end();
        return;
      }

      if (code == Evdev.keyRight) {
        _switchHeld.add((id, code));
        _switchKeys.add(.next);
        return;
      }
    }

    if (value == 0) {
      _queue(_keyUp(code));
      return;
    }

    var bits = modifiers;
    // AltGr: what it types goes over as text, not as Ctrl+Alt.
    if (_text.levelThree && _isPrintable(text)) {
      bits &= ~(2 | 4);
    }

    _queue(
      NativeCapturedEvent(
        kind: .key,
        x: 0,
        y: 0,
        code: code,
        pressed: true,
        modifiers: bits,
        isRepeat: value == 2,
        text: text,
      ),
    );
  }

  /// A key of a device not held yet: the desktop has it too. Modifiers
  /// still go over, so the other computer hears them come up, the switch
  /// keys still work, and once nothing is down the device is held.
  void _keyNotHeld(_Device device, int code, int value) {
    if (_isModifier(code)) {
      _queueModifiers();
    }

    if (value == 1 && _isSwitch(null)) {
      if (code == Evdev.keyEscape) {
        _end();
        return;
      }

      if (code == Evdev.keyRight) {
        _switchKeys.add(.next);
      }
    }

    if (!device.wanted && device.pressed.isEmpty) {
      device.wanted = true;
    }
  }

  /// One button for the other computer, whichever devices press it: it
  /// comes up once none holds it.
  void _buttonUp(int button) {
    final stillHeld = _devices.values.any(
      (device) => device.buttons.containsValue(button),
    );
    if (!stillHeld) {
      _queue(_buttonEvent(button, pressed: false));
    }
  }

  void _end() {
    _ended = .homeKey;
    stop();
  }

  void _touchKey(_Device device, int code, int value, Duration time) {
    if (code == Evdev.btnLeft || code == Evdev.btnRight) {
      if (value == 1) {
        device.touch.clicked = true;
      }

      return;
    }

    if (!_isTouch(code)) {
      return;
    }

    device.touch.key(code, value, time);
    if (_capturing && device.held && value == 0 && code == Evdev.btnTouch) {
      _tap(device, time);
    }
  }

  NativeCapturedEvent _keyUp(int code) => NativeCapturedEvent(
    kind: .key,
    x: 0,
    y: 0,
    code: code,
    pressed: false,
    modifiers: modifiers,
    isRepeat: false,
  );

  bool _isSwitch(String? text) {
    final bits = modifiers;
    return bits & 2 != 0 &&
        bits & 4 != 0 &&
        bits & 8 == 0 &&
        !_isPrintable(text);
  }

  void _switchKey(int code) {
    if (!_isSwitch(null)) {
      return;
    }

    if (code == Evdev.keyRight) {
      _switchKeys.add(.next);
    }

    if (code == Evdev.keyEscape) {
      _switchKeys.add(.home);
    }
  }

  void _button(_Device device, int code, int value) {
    if (value == 2) {
      return;
    }

    // A release is of the button its press chose, such as a right click
    // from a clickpad pressed with two fingers that one finger left.
    if (value == 0) {
      if (device.buttons.remove(code) case final button?) {
        _buttonUp(button);
      }

      return;
    }

    var button = switch (code) {
      Evdev.btnLeft => 0,
      Evdev.btnRight => 1,
      Evdev.btnMiddle => 2,
      _ => null,
    };
    // A clickpad pressed with two fingers on it is a right click.
    if (button == 0 && device.kind == .touchpad && device.touch.fingers >= 2) {
      button = 1;
    }

    if (button == null) {
      return;
    }

    device.buttons[code] = button;
    _queue(_buttonEvent(button, pressed: true));
  }

  NativeCapturedEvent _buttonEvent(int button, {required bool pressed}) =>
      NativeCapturedEvent(
        kind: .button,
        x: 0,
        y: 0,
        code: button,
        pressed: pressed,
        modifiers: 0,
        isRepeat: false,
      );

  /// As the Mac reports it: positive y moves the content down, positive x
  /// moves it right. A wheel turned away from you scrolls up, which moves
  /// the content down; tilted right, the content moves left.
  void _relative(_Device device, int code, int value) {
    switch (code) {
      case Evdev.relX:
        _moveX += value;
      case Evdev.relY:
        _moveY += value;
      case Evdev.relWheel when !device.hiResWheel:
        _scrollY += value * scrollPerNotch;
      case Evdev.relWheelHiRes:
        _scrollY += value * scrollPerNotch / 120;
      case Evdev.relHWheel when !device.hiResWheel:
        _scrollX -= value * scrollPerNotch;
      case Evdev.relHWheelHiRes:
        _scrollX -= value * scrollPerNotch / 120;
    }
  }

  /// One finger moves the pointer, two scroll, with the content following
  /// the fingers.
  void _touchFrame(_Device device, Duration time) {
    final touch = device.touch;
    final (dx, dy) = touch.frame();
    if (dx == 0 && dy == 0) {
      return;
    }

    final scale = device.touchScale;
    if (touch.fingers >= 2) {
      _scrollX += dx * scale;
      _scrollY += dy * scale;
      return;
    }

    if (touch.fingers == 1) {
      _moveX += dx * scale;
      _moveY += dy * scale;
    }
  }

  /// A quick touch that barely moved: a click, a right click with two
  /// fingers.
  void _tap(_Device device, Duration time) {
    final touch = device.touch;
    final tap = touch.tapFingers(time, tapTime, tapSlop / device.touchScale);
    if (tap == null) {
      return;
    }

    final button = switch (tap) {
      1 => 0,
      _ => 1,
    };
    _queue(_buttonEvent(button, pressed: true));
    _queue(_buttonEvent(button, pressed: false));
  }

  void _queueModifiers() {
    final bits = modifiers;
    if (bits == _sentModifiers) {
      return;
    }

    _sentModifiers = bits;
    _queue(
      NativeCapturedEvent(
        kind: .modifiers,
        x: 0,
        y: 0,
        code: 0,
        pressed: false,
        modifiers: bits,
        isRepeat: false,
      ),
    );
  }

  void _queue(NativeCapturedEvent event) {
    _takeMotion();
    _queued.add(event);
  }

  void _takeMotion() {
    if (_moveX != 0 || _moveY != 0) {
      _queued.add(
        NativeCapturedEvent(
          kind: .move,
          x: _moveX,
          y: _moveY,
          code: 0,
          pressed: false,
          modifiers: 0,
          isRepeat: false,
        ),
      );
      _moveX = 0;
      _moveY = 0;
    }

    if (_scrollX != 0 || _scrollY != 0) {
      _queued.add(
        NativeCapturedEvent(
          kind: .scroll,
          x: _scrollX,
          y: _scrollY,
          code: 0,
          pressed: false,
          modifiers: 0,
          isRepeat: false,
        ),
      );
      _scrollX = 0;
      _scrollY = 0;
    }
  }

  static bool _isModifier(int code) => switch (code) {
    Evdev.keyLeftCtrl ||
    Evdev.keyRightCtrl ||
    Evdev.keyLeftShift ||
    Evdev.keyRightShift ||
    Evdev.keyLeftAlt ||
    Evdev.keyRightAlt ||
    Evdev.keyLeftMeta ||
    Evdev.keyRightMeta => true,
    _ => false,
  };

  /// Modifiers and locks: the layout follows them whatever is held.
  static bool _followsAlways(int code) =>
      _isModifier(code) ||
      code == Evdev.keyCapsLock ||
      code == Evdev.keyNumLock;

  static bool _isTouch(int code) => switch (code) {
    Evdev.btnTouch ||
    Evdev.btnToolFinger ||
    Evdev.btnToolDoubleTap ||
    Evdev.btnToolTripleTap => true,
    _ => false,
  };

  static bool _isPrintable(String? text) =>
      text != null &&
      text.isNotEmpty &&
      text.runes.every((rune) => rune >= 0x20 && rune != 0x7f);
}

class _Device {
  _Device(this.kind, {required this.hiResWheel, required this.touchScale});

  final EvdevKind kind;
  final bool hiResWheel;

  /// Pixels per touchpad unit.
  final double touchScale;
  final Set<int> pressed = {};
  final _Touch touch = _Touch();

  /// Buttons down that went over, by code, with the button they were.
  final Map<int, int> buttons = {};

  /// To be held: capturing, and nothing was down on it.
  bool wanted = false;

  /// Held: the reader said it holds it, with nothing down.
  bool held = false;
}

/// A touchpad's fingers, from its single-touch axes and tool buttons.
class _Touch {
  int? _x;
  int? _y;
  int? _lastX;
  int? _lastY;
  int fingers = 0;
  bool _touching = false;
  Duration? _downAt;
  int _downFingers = 0;
  double _travel = 0;

  /// The pad was pressed during this touch: a click, not a tap.
  bool clicked = false;

  void reset() {
    _x = null;
    _y = null;
    _lastX = null;
    _lastY = null;
    fingers = 0;
    _touching = false;
    _downAt = null;
    _downFingers = 0;
    _travel = 0;
    clicked = false;
  }

  void axis(int code, int value) {
    if (code == Evdev.absX) {
      _x = value;
    }

    if (code == Evdev.absY) {
      _y = value;
    }
  }

  void key(int code, int value, Duration time) {
    final down = value != 0;
    switch (code) {
      case Evdev.btnTouch:
        _touching = down;
        if (down) {
          _downAt = time;
          // The tools come after the touch: they set the fingers.
          _downFingers = 0;
          _travel = 0;
          _lastX = null;
          _lastY = null;
          clicked = false;
        }
      case Evdev.btnToolFinger:
        _tool(1, down: down);
      case Evdev.btnToolDoubleTap:
        _tool(2, down: down);
      case Evdev.btnToolTripleTap:
        _tool(3, down: down);
    }
  }

  void _tool(int count, {required bool down}) {
    if (down) {
      _setFingers(count);
      return;
    }

    if (fingers == count) {
      fingers = 0;
    }
  }

  void _setFingers(int count) {
    // A finger more or less jumps the single-touch point: start over.
    if (count != fingers) {
      _lastX = null;
      _lastY = null;
    }

    fingers = count;
    if (_touching && count > _downFingers) {
      _downFingers = count;
    }
  }

  /// How far the fingers moved since the last frame, in touchpad units.
  (int, int) frame() {
    final x = _x;
    final y = _y;
    if (!_touching || x == null || y == null) {
      return (0, 0);
    }

    final lastX = _lastX;
    final lastY = _lastY;
    _lastX = x;
    _lastY = y;
    if (lastX == null || lastY == null) {
      return (0, 0);
    }

    final dx = x - lastX;
    final dy = y - lastY;
    _travel += dx.abs() + dy.abs();
    return (dx, dy);
  }

  /// The fingers of a tap that just ended at [time], or null.
  int? tapFingers(Duration time, Duration tapTime, double slop) {
    final downAt = _downAt;
    _downAt = null;
    if (downAt == null ||
        clicked ||
        time - downAt > tapTime ||
        _travel > slop) {
      return null;
    }

    return switch (_downFingers) {
      0 => 1,
      final count => count,
    };
  }
}
