import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:ferret_remote_input/src/linux/evdev_capture_state.dart';
import 'package:ferret_remote_input/src/linux/keyboard_layout.dart';
import 'package:ffi/ffi.dart';

typedef _ContextNewC = Pointer<Void> Function(Int32);
typedef _ContextNewDart = Pointer<Void> Function(int);
typedef _KeymapFromNamesC = Pointer<Void> Function(
  Pointer<Void>,
  Pointer<Pointer<Utf8>>,
  Int32,
);
typedef _KeymapFromNamesDart = Pointer<Void> Function(
  Pointer<Void>,
  Pointer<Pointer<Utf8>>,
  int,
);
typedef _StateNewC = Pointer<Void> Function(Pointer<Void>);
typedef _UnrefC = Void Function(Pointer<Void>);
typedef _UnrefDart = void Function(Pointer<Void>);
typedef _UpdateKeyC = Int32 Function(Pointer<Void>, Uint32, Int32);
typedef _UpdateKeyDart = int Function(Pointer<Void>, int, int);
typedef _GetUtf8C = Int32 Function(Pointer<Void>, Uint32, Pointer<Utf8>, Size);
typedef _GetUtf8Dart = int Function(Pointer<Void>, int, Pointer<Utf8>, int);
typedef _GetSymC = Uint32 Function(Pointer<Void>, Uint32);
typedef _GetSymDart = int Function(Pointer<Void>, int);
typedef _ComposeTableC = Pointer<Void> Function(
  Pointer<Void>,
  Pointer<Utf8>,
  Int32,
);
typedef _ComposeTableDart = Pointer<Void> Function(
  Pointer<Void>,
  Pointer<Utf8>,
  int,
);
typedef _ComposeStateNewC = Pointer<Void> Function(Pointer<Void>, Int32);
typedef _ComposeStateNewDart = Pointer<Void> Function(Pointer<Void>, int);
typedef _ComposeFeedC = Int32 Function(Pointer<Void>, Uint32);
typedef _ComposeFeedDart = int Function(Pointer<Void>, int);
typedef _ComposeStatusC = Int32 Function(Pointer<Void>);
typedef _ComposeStatusDart = int Function(Pointer<Void>);
typedef _ComposeUtf8C = Int32 Function(Pointer<Void>, Pointer<Utf8>, Size);
typedef _ComposeUtf8Dart = int Function(Pointer<Void>, Pointer<Utf8>, int);

/// What a key types, from libxkbcommon with the person's keyboard layout:
/// Shift, AltGr and Caps Lock as the layout has them, and dead keys made
/// into one character with the compose table of their language, as the
/// desktop would. Null when libxkbcommon or the layout isn't there.
class XkbKeyText implements KeyText {
  XkbKeyText._(this._library, this._state, this._compose);

  /// evdev codes are X key codes less 8.
  static const _xOffset = 8;

  static const _keyDown = 1;
  static const _keyUp = 0;
  static const _composing = 1;
  static const _composed = 2;
  static const _cancelled = 3;

  static XkbKeyText? open(KeyboardLayout layout) {
    try {
      final library = DynamicLibrary.open('libxkbcommon.so.0');
      final text = using((arena) {
        final context = library.lookupFunction<_ContextNewC, _ContextNewDart>(
          'xkb_context_new',
        )(0);
        if (context == nullptr) {
          return null;
        }

        // struct xkb_rule_names { rules, model, layout, variant, options }
        final names = arena<Pointer<Utf8>>(5);
        String? part(String value) => switch (value) {
          '' => null,
          _ => value,
        };
        final parts = [
          null,
          null,
          part(layout.layout),
          part(layout.variant),
          part(layout.options),
        ];
        for (var index = 0; index < parts.length; index++) {
          names[index] = switch (parts[index]) {
            final value? => value.toNativeUtf8(allocator: arena),
            null => nullptr,
          };
        }

        final keymap = library
            .lookupFunction<_KeymapFromNamesC, _KeymapFromNamesDart>(
              'xkb_keymap_new_from_names',
            )(context, names, 0);
        if (keymap == nullptr) {
          return null;
        }

        final state = library.lookupFunction<_StateNewC, _StateNewC>(
          'xkb_state_new',
        )(keymap);
        if (state == nullptr) {
          return null;
        }

        return XkbKeyText._(library, state, _openCompose(library, context));
      });
      return text;
    } on Object {
      return null;
    }
  }

  static Pointer<Void>? _openCompose(
    DynamicLibrary library,
    Pointer<Void> context,
  ) {
    final locale =
        Platform.environment['LC_ALL'] ??
        Platform.environment['LC_CTYPE'] ??
        Platform.environment['LANG'] ??
        'C';
    final table = using(
      (arena) => library.lookupFunction<_ComposeTableC, _ComposeTableDart>(
        'xkb_compose_table_new_from_locale',
      )(context, locale.toNativeUtf8(allocator: arena), 0),
    );
    if (table == nullptr) {
      return null;
    }

    final compose = library
        .lookupFunction<_ComposeStateNewC, _ComposeStateNewDart>(
          'xkb_compose_state_new',
        )(table, 0);
    if (compose == nullptr) {
      return null;
    }

    return compose;
  }

  final DynamicLibrary _library;
  final Pointer<Void> _state;
  final Pointer<Void>? _compose;

  late final _UpdateKeyDart _updateKey = _library
      .lookupFunction<_UpdateKeyC, _UpdateKeyDart>('xkb_state_update_key');
  late final _GetUtf8Dart _getUtf8 = _library
      .lookupFunction<_GetUtf8C, _GetUtf8Dart>('xkb_state_key_get_utf8');
  late final _GetSymDart _getSym = _library
      .lookupFunction<_GetSymC, _GetSymDart>('xkb_state_key_get_one_sym');
  late final _ComposeFeedDart _composeFeed = _library
      .lookupFunction<_ComposeFeedC, _ComposeFeedDart>(
        'xkb_compose_state_feed',
      );
  late final _ComposeStatusDart _composeStatus = _library
      .lookupFunction<_ComposeStatusC, _ComposeStatusDart>(
        'xkb_compose_state_get_status',
      );
  late final _ComposeUtf8Dart _composeUtf8 = _library
      .lookupFunction<_ComposeUtf8C, _ComposeUtf8Dart>(
        'xkb_compose_state_get_utf8',
      );
  late final _UnrefDart _composeReset = _library
      .lookupFunction<_UnrefC, _UnrefDart>('xkb_compose_state_reset');

  /// Keys down, by X key code, to let go of on [reset].
  final Set<int> _down = {};

  @override
  String? key(int code, {required bool pressed}) {
    final xCode = code + _xOffset;
    if (!pressed) {
      _down.remove(xCode);
      _updateKey(_state, xCode, _keyUp);
      return '';
    }

    // What it types with the modifiers held before it, then it is down.
    final typed = _typed(xCode);
    _down.add(xCode);
    _updateKey(_state, xCode, _keyDown);
    return typed;
  }

  String _typed(int xCode) {
    final plain = _utf8(
      (buffer, size) => _getUtf8(_state, xCode, buffer, size),
    );
    final compose = _compose;
    if (compose == null) {
      return plain;
    }

    _composeFeed(compose, _getSym(_state, xCode));
    switch (_composeStatus(compose)) {
      case _composing:
        return '';
      case _composed:
        final composed = _utf8(
          (buffer, size) => _composeUtf8(compose, buffer, size),
        );
        _composeReset(compose);
        return composed;
      case _cancelled:
        _composeReset(compose);
        return '';
    }

    return plain;
  }

  String _utf8(int Function(Pointer<Utf8> buffer, int size) read) =>
      using((arena) {
        const size = 64;
        final buffer = arena<Uint8>(size).cast<Utf8>();
        final length = read(buffer, size);
        if (length <= 0 || length >= size) {
          return '';
        }

        return utf8.decode(
          buffer.cast<Uint8>().asTypedList(length),
          allowMalformed: true,
        );
      });

  @override
  void reset() {
    for (final xCode in _down) {
      _updateKey(_state, xCode, _keyUp);
    }

    _down.clear();
    final compose = _compose;
    if (compose != null) {
      _composeReset(compose);
    }
  }
}
