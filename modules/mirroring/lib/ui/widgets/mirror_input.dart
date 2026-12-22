import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';
import 'package:mirroring/ui/widgets/text_composer.dart';

/// Turns the mouse, the trackpad and the keyboard on a mirrored picture
/// into what its device understands: a click is a touch, a right-click is
/// Back, a middle-click is Home, the wheel and two fingers scroll, and
/// typing types. Positions are fractions of [child], so they hold whatever
/// size the picture is drawn at. A computer's extra display takes the
/// mouse as a mouse instead: hovering moves its pointer, which it draws
/// itself, and every button clicks. Fingers on it work as that mouse too
/// ([TouchMouse]): tap to click, drag, hold to right-click, two fingers
/// to scroll.
class MirrorInput extends StatefulWidget {
  const MirrorInput({
    super.key,
    required this.child,
    required this.abilities,
    this.onAction,
    this.onViewOnlyTap,
    this.onEscape,
    this.focusNode,
    this.touchPointsPerPixel = 1,
    this.desktopMouse = false,
    this.composesText = false,
    this.locked = false,
    this.leaving,
    this.passesKey,
  });

  /// One mouse wheel notch, in the pixels Flutter reports for it.
  static const pixelsPerNotch = 50.0;

  /// The two fingers a trackpad's pinch plays on the device: ids no real
  /// finger has.
  static const pinchFingers = (0x7F000001, 0x7F000002);

  /// How far each pinch finger starts from the pointer, in points.
  static const pinchReach = 60.0;

  final Widget child;

  /// What the device being shown takes. Empty is view only.
  final Set<ControlAbility> abilities;

  final ValueChanged<InputAction>? onAction;

  /// A click on a picture that takes none, to say so.
  final VoidCallback? onViewOnlyTap;

  /// Esc on a computer's display, where it leaves full screen instead of
  /// reaching that computer. Null lets Esc through.
  final VoidCallback? onEscape;

  final FocusNode? focusNode;

  /// Points of a computer's display per pixel a finger moves, for
  /// scrolling with two fingers.
  final double touchPointsPerPixel;

  /// A phone app in a window of its own takes the mouse as a desktop app
  /// would: hovering reaches it, a right-click is a right-click, and the
  /// mouse's back button is Back. This computer's own pointer stays.
  final bool desktopMouse;

  /// Ferret is locked: what the input method settles never reaches the
  /// device, so it is never counted as sent.
  final bool locked;

  /// Fires just before something other than this input moves the
  /// device elsewhere, such as Back on a window's bar: what the input
  /// method has goes to the field it was typed in first, and the word
  /// starts over, as before a click.
  final Listenable? leaving;

  /// Text goes through this computer's input method before the device
  /// gets it, so Vietnamese Telex, Pinyin or accents compose as they do in
  /// any app here. Letters then go as text, not as held keys; Enter,
  /// Backspace, the arrows and shortcuts still go as keys.
  final bool composesText;

  /// Key presses the window around it keeps, such as a desktop's own
  /// shortcuts: they, and their release, never reach the device.
  final bool Function(KeyEvent event)? passesKey;

  @override
  State<MirrorInput> createState() => _MirrorInputState();
}

class _MirrorInputState extends State<MirrorInput> {
  /// Pointers whose press was a device button, not a touch: the rest of
  /// their gesture is swallowed.
  final Set<int> _buttonPresses = {};

  /// Keys whose press went as text: their release has nothing to send.
  final Set<PhysicalKeyboardKey> _typedKeys = {};

  /// Keys whose press [MirrorInput.passesKey] kept: their repeats and
  /// release go the same way.
  final Set<PhysicalKeyboardKey> _passedKeys = {};

  /// Keys whose press went down on the device, and as what: their release
  /// lets that same key go, whatever was pressed meanwhile, so none stays
  /// held on the device.
  final Map<PhysicalKeyboardKey, MirrorKey> _heldKeys = {};

  /// The mouse buttons each pointer pressed, for its moves and release.
  final Map<int, int> _pressed = {};

  /// With [MirrorInput.composesText]: the field the input method works
  /// in, the keys whose press went to it, and the text of it the device
  /// has. The field keeps the word being typed: Vietnamese Telex turns
  /// "ee" into "ê" by rewriting what it typed before.
  final TextEditingController _composer = TextEditingController();

  /// Where the last click or tap went in the app: the phone's text field
  /// is almost always there, so the input method's own window, with
  /// Pinyin's or Japanese's choices, opens next to it.
  Offset? _typingAt;

  /// Keys reach this node first, before the field's own editing keys:
  /// outside composing, arrows, Delete and shortcuts are the device's.
  late final FocusNode _composerFocus = FocusNode(
    debugLabel: 'mirror composer',
    onKeyEvent: _onKey,
  );
  final Set<PhysicalKeyboardKey> _composedKeys = {};
  String _sentText = '';

  /// The field starts over past this many characters: only the last word
  /// matters to an input method.
  static const _composerKept = 64;
  static const _usageBackspace = 0x2A;

  late final TouchMouse _touch = TouchMouse(
    send: (pointer) => _send(SendPointer(pointer)),
    pointsPerPixel: widget.touchPointsPerPixel,
    onHeld: () => unawaited(HapticFeedback.mediumImpact()),
  );

  bool get _isMouse => widget.abilities.contains(ControlAbility.mouse);

  /// Hovering and every button go to the device as they are.
  bool get _sendsMouse => _isMouse || widget.desktopMouse;

  bool get _canPoint => widget.abilities.contains(ControlAbility.pointer);

  bool get _canPress => widget.abilities.contains(ControlAbility.buttons);

  KeyModifier get _shortcut => switch (defaultTargetPlatform) {
    .macOS || .iOS => .meta,
    _ => .control,
  };

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_takeKeyboard);
    _composer.addListener(_onComposed);
    widget.leaving?.addListener(_settle);
    // Laid out, it takes the keyboard if its window already has it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _takeKeyboard();
      }
    });
  }

  @override
  void didUpdateWidget(MirrorInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    _touch.pointsPerPixel = widget.touchPointsPerPixel;
    if (oldWidget.leaving != widget.leaving) {
      oldWidget.leaving?.removeListener(_settle);
      widget.leaving?.addListener(_settle);
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_takeKeyboard);
    widget.leaving?.removeListener(_settle);
    _touch.dispose();
    _composer.dispose();
    _composerFocus.dispose();
    super.dispose();
  }

  /// A finger on a computer's display, which takes it as its mouse.
  bool _isFinger(PointerEvent event) =>
      _isMouse &&
      (event.kind == PointerDeviceKind.touch ||
          event.kind == PointerDeviceKind.stylus);

  @override
  Widget build(BuildContext context) {
    if (widget.abilities.isEmpty) {
      return Focus(
        focusNode: widget.focusNode,
        autofocus: true,
        onFocusChange: _onFocusChange,
        onKeyEvent: _onKey,
        child: Listener(
          behavior: .opaque,
          onPointerDown: (_) => widget.onViewOnlyTap?.call(),
          child: widget.child,
        ),
      );
    }

    final pointing = switch (_canPoint) {
      false => widget.child,
      true => LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;

          final listener = Listener(
            behavior: .opaque,
            onPointerDown: (event) => _onDown(event, size),
            onPointerMove: (event) => _onTouch(.move, event, size),
            onPointerUp: (event) => _onTouch(.up, event, size),
            onPointerCancel: (event) => _onTouch(.cancel, event, size),
            onPointerHover: (event) => _onHover(event, size),
            onPointerSignal: (event) => _onSignal(event, size),
            onPointerPanZoomUpdate: (event) => _onPan(event, size),
            onPointerPanZoomEnd: (_) => _endPinch(size),
            child: widget.child,
          );
          if (!_isMouse) {
            return listener;
          }

          // The display draws its own pointer into the picture.
          return MouseRegion(cursor: SystemMouseCursors.none, child: listener);
        },
      ),
    };

    if (!widget.composesText) {
      return Focus(
        focusNode: widget.focusNode,
        autofocus: true,
        onFocusChange: _onFocusChange,
        onKeyEvent: _onKey,
        child: pointing,
      );
    }

    final composer = TextComposer(
      controller: _composer,
      focusNode: _composerFocus,
    );

    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: _onFocusChange,
      child: Stack(
        fit: .expand,
        children: [
          pointing,
          // One kind of Positioned either way, so the field, and the
          // input method's word in progress, stay as it moves.
          Positioned(
            left: _typingAt?.dx ?? 0,
            top: _typingAt?.dy,
            bottom: switch (_typingAt) {
              null => 0,
              _ => null,
            },
            child: composer,
          ),
        ],
      ),
    );
  }

  /// With [MirrorInput.composesText], what the input method takes: every
  /// Whether [event] is for the window around, by
  /// [MirrorInput.passesKey].
  bool _passes(KeyEvent event) {
    final key = event.physicalKey;
    if (event is KeyUpEvent) {
      return _passedKeys.remove(key);
    }

    if (event is KeyRepeatEvent) {
      return _passedKeys.contains(key);
    }

    final passesKey = widget.passesKey;
    if (passesKey == null || !passesKey(event)) {
      return false;
    }

    _passedKeys.add(key);
    return true;
  }

  /// key while it composes, and keys that type a character without a
  /// shortcut modifier. Their release is its own too.
  bool _goesToComposer(KeyEvent event) {
    if (!widget.composesText) {
      return false;
    }

    if (event is KeyUpEvent) {
      final composed = _composedKeys.remove(event.physicalKey);
      // Repeated with a shortcut modifier, it went to the device too:
      // the device gets its release.
      return composed && !_heldKeys.containsKey(event.physicalKey);
    }

    final keyboard = HardwareKeyboard.instance;
    final character = event.character ?? '';
    final typesCharacter =
        character.isNotEmpty &&
        character.runes.every((rune) => rune >= 0x20 && rune != 0x7F) &&
        !keyboard.isControlPressed &&
        !keyboard.isMetaPressed;
    final types =
        TextComposer.isComposing(_composer.value) ||
        typesCharacter ||
        _startsAccent(event, keyboard);
    if (types) {
      _composedKeys.add(event.physicalKey);
    }

    return types;
  }

  /// A Mac dead key, such as Option+E for "é" or ^ on a French keyboard:
  /// no character yet, on a key that types one. The input method starts
  /// an accent with it; taken here, the next letter would come plain.
  /// Arrows and other keys that type nothing never look like one.
  static bool _startsAccent(KeyEvent event, HardwareKeyboard keyboard) =>
      defaultTargetPlatform == TargetPlatform.macOS &&
      (event.character ?? '').isEmpty &&
      event.logicalKey.keyId & LogicalKeyboardKey.planeMask ==
          LogicalKeyboardKey.unicodePlane &&
      !keyboard.isControlPressed &&
      !keyboard.isMetaPressed;

  void _send(InputAction action) => widget.onAction?.call(action);

  /// A key held when something else takes the keyboard, such as the text
  /// field, never gets its release here: it is let go on the device now.
  void _onFocusChange(bool hasFocus) {
    if (hasFocus) {
      return;
    }

    _heldKeys.values.forEach(_letGo);
    _heldKeys.clear();
    _typedKeys.clear();
    // Their release goes elsewhere: kept, one would swallow the release of
    // the same key pressed later as a shortcut.
    _composedKeys.clear();
  }

  void _letGo(MirrorKey held) => _send(
    SendKey(
      MirrorKey(phase: .up, usage: held.usage, modifiers: held.modifiers),
    ),
  );

  /// With [MirrorInput.composesText], the field the input method works in
  /// takes the keyboard whenever its window does: focus that lands on a
  /// scope of its window, as when the window becomes the key one, goes on
  /// to the field. It never takes it otherwise: another window may have
  /// it.
  void _takeKeyboard() {
    // Focus parked on the root belongs to no window: it isn't a sign.
    final primary = FocusManager.instance.primaryFocus;
    final arrivedAround =
        primary is FocusScopeNode &&
        primary != FocusManager.instance.rootScope &&
        _composerFocus.ancestors.contains(primary);
    if (!widget.composesText || _composerFocus.hasFocus || !arrivedAround) {
      return;
    }

    _composerFocus.requestFocus();
  }

  /// What the input method settled on goes to the device as an edit of
  /// what it has: Backspace over what changed, then the new text.
  void _onComposed() {
    final value = _composer.value;
    if (TextComposer.isComposing(value) || value.text == _sentText) {
      return;
    }

    // Nothing reaches the device now: the field starts over, so the next
    // word isn't told apart from text the device never got.
    if (widget.locked) {
      _sentText = '';
      _composer.value = TextEditingValue.empty;
      return;
    }

    // By whole characters: an emoji shares half of itself with the next
    // in UTF-16, and Backspace takes a whole one.
    final before = _sentText.characters.toList();
    final after = value.text.characters.toList();
    var kept = 0;
    while (kept < before.length &&
        kept < after.length &&
        before[kept] == after[kept]) {
      kept++;
    }

    final removed = before.length - kept;
    final added = after.skip(kept).join();
    _sentText = value.text;
    for (var count = 0; count < removed; count++) {
      _tapKey(_usageBackspace);
    }

    if (added.isNotEmpty) {
      _send(MirrorKeys.textAction(added, widget.abilities));
    }

    if (_sentText.length > _composerKept) {
      _startComposerOver();
    }
  }

  /// The device's cursor may have moved: the field forgets the word.
  void _startComposerOver() {
    if (TextComposer.isComposing(_composer.value)) {
      return;
    }

    _sentText = '';
    _composer.value = TextEditingValue.empty;
  }

  void _tapKey(int usage) {
    _send(SendKey(MirrorKey(phase: .down, usage: usage)));
    _send(SendKey(MirrorKey(phase: .up, usage: usage)));
  }

  /// What the input method has goes to the field it was typed in, before
  /// the device's cursor moves elsewhere; then the word starts over.
  void _settle() {
    if (!widget.composesText) {
      return;
    }

    if (TextComposer.isComposing(_composer.value)) {
      _composer.value = _composer.value.copyWith(composing: TextRange.empty);
    }
    _startComposerOver();
  }

  void _onDown(PointerDownEvent event, Size size) {
    if (widget.composesText) {
      _settle();
      _composerFocus.requestFocus();
      _typeAt(event);
    }

    if (_isFinger(event)) {
      _touch.down(event.pointer, event.localPosition, size);
      return;
    }

    final button = _buttonOf(event);
    if (button != null) {
      _buttonPresses.add(event.pointer);
      _send(PressButton(button));
      return;
    }

    _pressed[event.pointer] = event.buttons;
    _send(SendPointer(_pointerOf(.down, event, size)));
  }

  void _typeAt(PointerDownEvent event) {
    final isPrimary = switch (event.kind) {
      .touch || .stylus => true,
      _ => event.buttons == kPrimaryMouseButton,
    };
    if (!isPrimary || event.localPosition == _typingAt) {
      return;
    }

    setState(() => _typingAt = event.localPosition);
  }

  void _onHover(PointerHoverEvent event, Size size) {
    if (!_sendsMouse) {
      return;
    }

    _send(SendPointer(_pointerOf(.hover, event, size)));
  }

  void _onTouch(PointerPhase phase, PointerEvent event, Size size) {
    if (_isFinger(event)) {
      switch (phase) {
        case .move:
          _touch.move(event.pointer, event.localPosition, size);
        case .up:
          _touch.up(event.pointer, event.localPosition, size);
        case .cancel || .down || .hover || .scroll:
          _touch.cancel(event.pointer);
      }

      return;
    }

    final wasButton = _buttonPresses.contains(event.pointer);
    if (wasButton && phase != .move) {
      _buttonPresses.remove(event.pointer);
    }

    if (wasButton) {
      return;
    }

    _send(SendPointer(_pointerOf(phase, event, size)));
    if (phase != .move) {
      _pressed.remove(event.pointer);
    }
  }

  void _onSignal(PointerSignalEvent event, Size size) {
    if (event is! PointerScrollEvent) {
      return;
    }

    _scroll(event, event.scrollDelta, size);
  }

  /// Two fingers on a trackpad arrive as a pan, not as a wheel: the
  /// content follows the fingers, so the scroll goes the other way.
  void _onPan(PointerPanZoomUpdateEvent event, Size size) {
    final pinching = _pinchNow != null || (event.scale - 1).abs() > 0.02;
    if (pinching) {
      _pinch(event, size);
      return;
    }

    final delta = event.localPanDelta;
    if (delta == Offset.zero) {
      return;
    }

    _scroll(event, -delta, size);
  }

  /// A trackpad's pinch under way: where it is centred, and how far each
  /// finger is from there now.
  ({Offset at, Offset reach})? _pinchNow;

  /// The phone has no trackpad: a pinch goes as two fingers that spread or
  /// close around the pointer, for maps and photos to zoom.
  void _pinch(PointerPanZoomUpdateEvent event, Size size) {
    final before = _pinchNow;
    final at = before?.at ?? event.localPosition;
    final reach = Offset(MirrorInput.pinchReach * event.scale, 0);
    final phase = switch (before) {
      null => PointerPhase.down,
      _ => PointerPhase.move,
    };

    _pinchNow = (at: at, reach: reach);
    _sendFinger(phase, MirrorInput.pinchFingers.$1, at - reach, size);
    _sendFinger(phase, MirrorInput.pinchFingers.$2, at + reach, size);
  }

  /// The fingers lift where they are: lifted together at the centre, an
  /// app would see the pinch close at the last moment.
  void _endPinch(Size size) {
    final pinch = _pinchNow;
    if (pinch == null) {
      return;
    }

    _pinchNow = null;
    _sendFinger(.up, MirrorInput.pinchFingers.$1, pinch.at - pinch.reach, size);
    _sendFinger(.up, MirrorInput.pinchFingers.$2, pinch.at + pinch.reach, size);
  }

  void _sendFinger(PointerPhase phase, int id, Offset at, Size size) => _send(
    SendPointer(
      MirrorPointer(
        phase: phase,
        x: _fraction(at.dx, size.width),
        y: _fraction(at.dy, size.height),
        pointerId: id,
      ),
    ),
  );

  void _scroll(PointerEvent event, Offset pixels, Size size) {
    final notches = pixels / MirrorInput.pixelsPerNotch;
    _send(
      SendPointer(
        MirrorPointer(
          phase: .scroll,
          x: _fraction(event.localPosition.dx, size.width),
          y: _fraction(event.localPosition.dy, size.height),
          buttons: 0,
          scrollX: notches.dx,
          scrollY: notches.dy,
        ),
      ),
    );
  }

  /// The device button a mouse button stands for: right is Back, middle
  /// is Home, as in every tool that mirrors a phone.
  DeviceButton? _buttonOf(PointerDownEvent event) {
    if (!_canPress || event.kind != PointerDeviceKind.mouse) {
      return null;
    }

    if (widget.desktopMouse) {
      return switch (event.buttons & kBackMouseButton != 0) {
        true => .back,
        false => null,
      };
    }

    if (event.buttons & kSecondaryMouseButton != 0) {
      return .back;
    }

    if (event.buttons & kMiddleMouseButton != 0) {
      return .home;
    }

    return null;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (_passes(event)) {
      return .ignored;
    }

    if (_goesToComposer(event)) {
      return .ignored;
    }

    if (widget.composesText && event is KeyDownEvent) {
      _startComposerOver();
    }

    if (event is KeyUpEvent) {
      final held = _heldKeys.remove(event.physicalKey);
      final typed = _typedKeys.remove(event.physicalKey);
      if (held != null) {
        _letGo(held);
        return .handled;
      }

      if (typed) {
        return .handled;
      }
    }

    final onEscape = widget.onEscape;
    final leaves =
        onEscape != null &&
        _isMouse &&
        event.logicalKey == LogicalKeyboardKey.escape;
    if (leaves && event is KeyDownEvent) {
      onEscape();
    }

    if (leaves) {
      return .handled;
    }

    final action = MirrorKeys.actionOf(
      event,
      modifiers: MirrorKeys.modifiersOf(HardwareKeyboard.instance),
      abilities: widget.abilities,
      shortcut: _shortcut,
    );
    if (action == null) {
      return .ignored;
    }

    if (action is SendText || action is PasteText) {
      _typedKeys.add(event.physicalKey);
    }

    if (action case SendKey(:final key) when key.phase == .down) {
      final before = _heldKeys[event.physicalKey];
      if (before != null && before.usage != key.usage) {
        _letGo(before);
      }

      _heldKeys[event.physicalKey] = key;
    }

    _send(action);
    return .handled;
  }

  MirrorPointer _pointerOf(PointerPhase phase, PointerEvent event, Size size) =>
      MirrorPointer(
        phase: phase,
        x: _fraction(event.localPosition.dx, size.width),
        y: _fraction(event.localPosition.dy, size.height),
        pointerId: _pointerIdOf(event),
        buttons: switch (_sendsMouse) {
          true => _pressed[event.pointer] ?? 0,
          false => kPrimaryButton,
        },
      );

  /// A mouse and a trackpad are the device's one mouse pointer, as in
  /// scrcpy: a trackpad has a device of its own here, and a pointer the
  /// phone never sees lifted makes Android drop every later event. Only
  /// fingers keep theirs, for several at once.
  static int _pointerIdOf(PointerEvent event) => switch (event.kind) {
    .mouse || .trackpad => 0,
    _ => event.device,
  };

  double _fraction(double position, double length) {
    if (length <= 0) {
      return 0;
    }

    return (position / length).clamp(0.0, 1.0);
  }
}
