import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/remote_input.dart';
import 'package:remote_input/remote_input.dart';

import 'helpers/fakes.dart';

class _Sink implements InputSink {
  final List<Object> got = [];

  List<InputAction> get actions => [
    for (final item in got)
      if (item case final InputEvent event) ?InputCodec.actionOf(event),
  ];

  @override
  void move(double dx, double dy) => got.add(('move', dx, dy));

  @override
  void scroll(double dx, double dy) => got.add(('scroll', dx, dy));

  @override
  void add(InputEvent event) => got.add(event);
}

const _shift = 1;
const _control = 2;
const _option = 4;
const _command = 8;
const _keyC = 0x08;
const _keyA = 0x00;
const _arrowLeft = 0x7B;

void main() {
  test('moves and buttons go as they are, scrolls the wire way round', () {
    final sink = _Sink();
    CaptureTranslator()
      ..translate(captured(.move, x: 3.5, y: -2), sink)
      ..translate(captured(.scroll, x: 1, y: 12), sink)
      ..translate(captured(.button, code: 1, pressed: true), sink)
      ..translate(captured(.button, code: 7, pressed: true), sink);

    expect(sink.got.take(2), [('move', 3.5, -2.0), ('scroll', -1.0, -12.0)]);
    expect(sink.actions, const [ButtonAction(.right, pressed: true)]);
  });

  test('typing goes as text, whatever the layout says it typed', () {
    final sink = _Sink();
    CaptureTranslator()
      ..translate(
        captured(
          .key,
          code: _keyA,
          pressed: true,
          modifiers: _shift,
          text: 'A',
        ),
        sink,
      )
      ..translate(captured(.key, code: _keyA, text: 'A'), sink)
      ..translate(captured(.key, code: 0x2B, pressed: true, text: ','), sink);

    expect(sink.actions, const [TextAction('A'), TextAction(',')]);
  });

  test('keys that type nothing go as keys, with Shift', () {
    final sink = _Sink();
    CaptureTranslator()
      ..translate(
        captured(
          .key,
          code: _arrowLeft,
          pressed: true,
          modifiers: _shift,
          text: '',
        ),
        sink,
      )
      ..translate(captured(.key, code: _arrowLeft), sink)
      ..translate(
        captured(.key, code: 0x4C, pressed: true, text: '\u0003'),
        sink,
      );

    expect(sink.actions, const [
      KeyAction(.arrowLeft, pressed: true, modifiers: {.shift}),
      KeyAction(.arrowLeft, pressed: false, modifiers: {.shift}),
      KeyAction(.enter, pressed: true),
    ]);
  });

  test('on a PC, ⌘C is Ctrl+C and ⌃ is the Windows key', () {
    final sink = _Sink();
    CaptureTranslator(swapCommandAndControl: true)
      ..translate(captured(.modifiers, modifiers: _command), sink)
      ..translate(
        captured(.key, code: _keyC, pressed: true, modifiers: _command),
        sink,
      )
      ..translate(captured(.key, code: _keyC, modifiers: _command), sink)
      ..translate(captured(.modifiers, modifiers: _control), sink);

    expect(sink.actions, const [
      ModifiersAction({.control}),
      KeyAction(.c, pressed: true, modifiers: {.control}),
      KeyAction(.c, pressed: false, modifiers: {.control}),
      ModifiersAction({.meta}),
    ]);
  });

  test('on a Mac, ⌘ stays ⌘', () {
    final sink = _Sink();
    CaptureTranslator().translate(
      captured(.key, code: _keyC, pressed: true, modifiers: _command),
      sink,
    );

    expect(sink.actions, const [
      KeyAction(.c, pressed: true, modifiers: {.meta}),
    ]);
  });

  test('punctuation shortcuts go as keys, typed punctuation as text', () {
    const comma = 0x2B;
    const slash = 0x2C;
    const bracketLeft = 0x21;
    const backquote = 0x32;
    final sink = _Sink();
    CaptureTranslator()
      ..translate(
        captured(.key, code: comma, pressed: true, modifiers: _command),
        sink,
      )
      ..translate(
        captured(.key, code: bracketLeft, pressed: true, modifiers: _command),
        sink,
      )
      ..translate(
        captured(
          .key,
          code: backquote,
          pressed: true,
          modifiers: _command | _shift,
        ),
        sink,
      )
      ..translate(
        captured(
          .key,
          code: slash,
          pressed: true,
          modifiers: _shift,
          text: '?',
        ),
        sink,
      )
      ..translate(captured(.key, code: slash, pressed: true, text: '/'), sink);

    expect(sink.actions, const [
      KeyAction(.comma, pressed: true, modifiers: {.meta}),
      KeyAction(.bracketLeft, pressed: true, modifiers: {.meta}),
      KeyAction(.backquote, pressed: true, modifiers: {.meta, .shift}),
      TextAction('?'),
      TextAction('/'),
    ]);
  });

  test('on a PC, ⌘/ is Ctrl+/', () {
    final sink = _Sink();
    CaptureTranslator(swapCommandAndControl: true).translate(
      captured(.key, code: 0x2C, pressed: true, modifiers: _command),
      sink,
    );

    expect(sink.actions, const [
      KeyAction(.slash, pressed: true, modifiers: {.control}),
    ]);
  });

  test('entering leaves out the switch keys, and their release sends '
      'nothing', () {
    final sink = _Sink();
    final translator = CaptureTranslator();

    expect(translator.enter({.control, .alt, .shift}), {KeyModifier.shift});
    translator
      ..translate(captured(.modifiers, modifiers: _shift), sink)
      ..translate(captured(.modifiers, modifiers: _shift | _option), sink);

    expect(sink.actions, const [
      ModifiersAction({.shift, .alt}),
    ]);
  });

  test('letting go of the switch keys one by one sends nothing', () {
    final sink = _Sink();
    final translator = CaptureTranslator()..enter({.control, .alt});
    translator
      ..translate(captured(.modifiers, modifiers: _option), sink)
      ..translate(captured(.modifiers, modifiers: 0), sink)
      ..translate(captured(.modifiers, modifiers: _option), sink);

    // Ctrl first, then Alt: no Alt tap. Alt pressed again later is real.
    expect(sink.actions, const [
      ModifiersAction({.alt}),
    ]);
  });

  test('AltGr text lets go of the Ctrl and Alt that went over first', () {
    final sink = _Sink();
    CaptureTranslator.between(from: .windows, toMac: false)
      ..translate(captured(.modifiers, modifiers: _control | _option), sink)
      ..translate(
        captured(.key, code: 0x51, pressed: true, text: '@'),
        sink,
      );

    expect(sink.actions, const [
      ModifiersAction({.control, .alt}),
      ModifiersAction({}),
      TextAction('@'),
    ]);
  });

  test('Ctrl kept down after the switch is meant for the next key', () {
    final sink = _Sink();
    CaptureTranslator.between(from: .windows, toMac: true)
      ..enter({.control, .alt})
      // Alt and → let go of; Ctrl kept down, then A.
      ..translate(captured(.modifiers, modifiers: _control), sink)
      ..translate(
        captured(
          .key,
          code: 0x41,
          pressed: true,
          modifiers: _control,
          text: '\x01',
        ),
        sink,
      );

    expect(sink.actions, const [
      ModifiersAction({.meta}),
      KeyAction(.a, pressed: true, modifiers: {.meta}),
    ]);
  });

  test('with the swap off, Ctrl stays Ctrl on a Mac', () {
    final sink = _Sink();
    CaptureTranslator.between(
      from: .windows,
      toMac: true,
      swap: false,
    ).translate(
      captured(.key, code: 0x41, pressed: true, modifiers: _control),
      sink,
    );

    expect(sink.actions, const [
      KeyAction(.a, pressed: true, modifiers: {.control}),
    ]);
  });

  test('a key up with no key down sends nothing', () {
    final sink = _Sink();
    CaptureTranslator().translate(captured(.key, code: _keyC), sink);

    expect(sink.got, isEmpty);
  });

  group('from a PC', () {
    const windowsC = 0x43;
    const windowsRight = 0x27;
    const windowsKey = _command;

    test('Ctrl+C is ⌘C on a Mac, and the Windows key is ⌃', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .windows, toMac: true)
        ..translate(captured(.modifiers, modifiers: _control), sink)
        ..translate(
          captured(.key, code: windowsC, pressed: true, modifiers: _control),
          sink,
        )
        ..translate(captured(.key, code: windowsC, modifiers: _control), sink)
        ..translate(captured(.modifiers, modifiers: windowsKey), sink);

      expect(sink.actions, const [
        ModifiersAction({.meta}),
        KeyAction(.c, pressed: true, modifiers: {.meta}),
        KeyAction(.c, pressed: false, modifiers: {.meta}),
        ModifiersAction({.control}),
      ]);
    });

    test('Ctrl+C stays Ctrl+C on another PC', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .windows, toMac: false).translate(
        captured(.key, code: windowsC, pressed: true, modifiers: _control),
        sink,
      );

      expect(sink.actions, const [
        KeyAction(.c, pressed: true, modifiers: {.control}),
      ]);
    });

    test('reads Windows key codes: arrows as keys, letters as text', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .windows, toMac: false)
        ..translate(
          captured(.key, code: windowsRight, pressed: true, text: ''),
          sink,
        )
        ..translate(
          captured(.key, code: windowsC, pressed: true, text: 'c'),
          sink,
        );

      expect(sink.actions, const [
        KeyAction(.arrowRight, pressed: true),
        TextAction('c'),
      ]);
    });

    test('a Mac to a PC still swaps, a Mac to a Mac does not', () {
      expect(
        CaptureTranslator.between(
          from: .mac,
          toMac: false,
        ).swapCommandAndControl,
        isTrue,
      );
      expect(
        CaptureTranslator.between(
          from: .mac,
          toMac: true,
        ).swapCommandAndControl,
        isFalse,
      );
    });
  });

  group('from a Linux computer', () {
    const linuxA = 30;
    const linuxC = 46;

    test('Ctrl+C is ⌘C on a Mac', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .linux, toMac: true).translate(
        captured(.key, code: linuxC, pressed: true, modifiers: _control),
        sink,
      );

      expect(sink.actions, const [
        KeyAction(.c, pressed: true, modifiers: {.meta}),
      ]);
    });

    test('typing goes as text when the layout is known', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .linux, toMac: false).translate(
        captured(.key, code: linuxA, pressed: true, text: 'ä'),
        sink,
      );

      expect(sink.actions, const [TextAction('ä')]);
    });

    test('without a layout, letters go as keys, Shift and all', () {
      final sink = _Sink();
      CaptureTranslator.between(from: .linux, toMac: false)
        ..translate(
          captured(.key, code: linuxA, pressed: true, modifiers: _shift),
          sink,
        )
        ..translate(captured(.key, code: linuxA, modifiers: _shift), sink);

      expect(sink.actions, const [
        KeyAction(.a, pressed: true, modifiers: {.shift}),
        KeyAction(.a, pressed: false, modifiers: {.shift}),
      ]);
    });
  });
}
