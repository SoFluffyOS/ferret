import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:protocol/remote_input.dart';
import 'package:remote_input/models/models.dart';
import 'package:remote_input/services/input_codec.dart';

/// Where translated input goes: the control of another computer.
abstract interface class InputSink {
  void move(double dx, double dy);

  void scroll(double dx, double dy);

  void add(InputEvent event);
}

/// Turns what this computer's own keyboard and mouse did into input for
/// another computer: moves, buttons and scrolls as they are, typed
/// characters as text (so the other keyboard layout doesn't matter),
/// shortcuts and keys that type nothing as keys, and modifier keys on their
/// own. [keys] reads the sender's key codes: [macKeys], [windowsKeys] or
/// [linuxKeys]. A key whose text the sender doesn't know (a Linux computer
/// without its layout) goes over as a key.
///
/// With [swapCommandAndControl], between a Mac and a PC or Linux computer
/// either way round, ⌘ is Ctrl on the other side and ⌃ the Windows or
/// Super key, so ⌘C copies on both, and so does Ctrl+C.
class CaptureTranslator {
  CaptureTranslator({
    this.swapCommandAndControl = false,
    Map<int, InputKey>? keys,
  }) : keys = keys ?? macKeys;

  /// For a sender, of kind [from], and the computer it sends to.
  /// [swap] off keeps ⌘ and Ctrl as they are, for someone who swapped
  /// them in macOS already.
  factory CaptureTranslator.between({
    required HostKind from,
    required bool toMac,
    bool swap = true,
  }) => CaptureTranslator(
    swapCommandAndControl: swap && (from == .mac) != toMac,
    keys: switch (from) {
      .mac => macKeys,
      .windows => windowsKeys,
      .linux => linuxKeys,
    },
  );

  final bool swapCommandAndControl;
  final Map<int, InputKey> keys;

  /// The switch keys' own modifiers, never sent on entering.
  static const switchModifiers = {KeyModifier.control, KeyModifier.alt};

  /// macOS virtual key codes to keys; the keypad's Enter is Enter too.
  static final Map<int, InputKey> macKeys = {
    for (final MapEntry(:key, :value) in MacKeyCodes.keys.entries)
      if (!value.isMedia) value.code: key,
    0x4C: InputKey.enter,
  };

  /// Linux input event codes to keys. A held keyboard can't keep its media
  /// keys, so they go over too.
  static final Map<int, InputKey> linuxKeys = {
    for (final MapEntry(:key, :value) in LinuxKeyCodes.keys.entries) value: key,
  };

  /// Windows virtual-key codes to keys. Media keys stay on the PC, as
  /// they do on a Mac.
  static final Map<int, InputKey> windowsKeys = {
    for (final MapEntry(:key, :value) in WindowsKeyCodes.keys.entries)
      if (!key.isMedia) value: key,
  };

  Set<KeyModifier> _sent = const {};

  /// The switch keys' modifiers still held from the switch: the other
  /// computer never hears them, not even going up, or letting go of Ctrl
  /// before Alt would tap Alt there and open a menu.
  Set<KeyModifier> _switchHeld = const {};
  final Map<int, (InputKey, Set<KeyModifier>)> _keysDown = {};

  /// The modifiers to send on entering, for [held] down here right now,
  /// less ⌃⌥ (Ctrl+Alt) that were pressed for the switch.
  Set<KeyModifier> enter(Set<KeyModifier> held) {
    _keysDown.clear();
    _switchHeld = held.intersection(switchModifiers);
    _sent = _mapped(held.difference(switchModifiers));
    return _sent;
  }

  /// [bits] down now, less the switch's own modifiers until they are let
  /// go of.
  Set<KeyModifier> _heldOf(int bits) {
    final held = _modifiersOf(bits);
    _switchHeld = _switchHeld.intersection(held);
    return _mapped(held.difference(_switchHeld));
  }

  void translate(NativeCapturedEvent event, InputSink sink) {
    switch (event.kind) {
      case .move:
        sink.move(event.x, event.y);
      case .scroll:
        sink.scroll(-event.x, -event.y);
      case .button:
        final button = switch (event.code) {
          0 => PointerButton.left,
          1 => PointerButton.right,
          2 => PointerButton.middle,
          _ => null,
        };
        if (button == null) {
          return;
        }

        sink.add(InputCodec.button(button, pressed: event.pressed));
      case .modifiers:
        final held = _heldOf(event.modifiers);
        if (held.length == _sent.length && held.containsAll(_sent)) {
          return;
        }

        _sent = held;
        sink.add(InputCodec.modifierState(held));
      case .key:
        _key(event, sink);
    }
  }

  void _key(NativeCapturedEvent event, InputSink sink) {
    final code = event.code;
    if (!event.pressed) {
      final (key, modifiers) = _keysDown.remove(code) ?? (null, null);
      if (key == null) {
        return;
      }

      sink.add(InputCodec.key(key, pressed: false, modifiers: modifiers ?? {}));
      return;
    }

    // A key pressed while the switch's own Ctrl or Alt is still down was
    // meant with it, such as Ctrl+Alt+→ then A with Ctrl kept down for
    // Ctrl+A: the other computer hears that Ctrl now.
    if (_switchHeld.isNotEmpty) {
      _switchHeld = const {};
      final now = _heldOf(event.modifiers);
      if (now.length != _sent.length || !now.containsAll(_sent)) {
        _sent = now;
        sink.add(InputCodec.modifierState(now));
      }
    }

    final held = _heldOf(event.modifiers);
    final isShortcut = held.any((modifier) => modifier != .shift);
    final key = keys[code];
    if (key != null && (isShortcut || !_typesText(key) || event.text == null)) {
      _keysDown[code] = (key, held);
      sink.add(InputCodec.key(key, pressed: true, modifiers: held));
      return;
    }

    final text = event.text ?? '';
    if (text.isEmpty || isShortcut || !_isPrintable(text)) {
      return;
    }

    // AltGr's Ctrl and Alt, or ⌥ for an accent, went over on their own:
    // let go of them first, or the other computer types a shortcut.
    final kept = _sent.intersection({KeyModifier.shift});
    if (kept.length != _sent.length) {
      _sent = kept;
      sink.add(InputCodec.modifierState(kept));
    }

    sink.add(InputCodec.text(text));
  }

  bool _typesText(InputKey key) => key.character != null;

  /// Not a control character, nor one of macOS's private codes for keys
  /// such as F13.
  bool _isPrintable(String text) => text.runes.every(
    (rune) => rune >= 0x20 && rune != 0x7f && (rune < 0xf700 || rune > 0xf8ff),
  );

  Set<KeyModifier> _modifiersOf(int bits) => {
    for (final modifier in KeyModifier.values)
      if (bits & modifier.bit != 0) modifier,
  };

  Set<KeyModifier> _mapped(Set<KeyModifier> held) {
    if (!swapCommandAndControl) {
      return held;
    }

    return {
      for (final modifier in held)
        switch (modifier) {
          .meta => KeyModifier.control,
          .control => KeyModifier.meta,
          _ => modifier,
        },
    };
  }
}
