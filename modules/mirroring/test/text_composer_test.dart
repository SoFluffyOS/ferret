import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/gestures.dart' show kSecondaryMouseButton;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/test_app.dart';

void main() {
  const abilities = {
    ControlAbility.pointer,
    ControlAbility.keys,
    ControlAbility.text,
    ControlAbility.buttons,
    ControlAbility.clipboard,
    ControlAbility.rawKeys,
  };

  Future<List<InputAction>> pump(
    WidgetTester tester, {
    bool locked = false,
    Listenable? leaving,
  }) async {
    final actions = <InputAction>[];
    await tester.pumpWidget(
      testApp(
        SizedBox(
          width: 400,
          height: 300,
          child: MirrorInput(
            abilities: abilities,
            desktopMouse: true,
            composesText: true,
            locked: locked,
            leaving: leaving,
            onAction: actions.add,
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
    // Its window takes the keyboard, as the Mac's key window does.
    FocusScope.of(tester.element(find.byType(MirrorInput))).requestScopeFocus();
    await tester.pump();
    await tester.pump();
    return actions;
  }

  FocusNode composerOf(WidgetTester tester) =>
      tester.widget<EditableText>(find.byType(EditableText)).focusNode;

  testWidgets('Vietnamese Telex composes on this computer, and the word it '
      'settles on reaches the app as text', (tester) async {
    final actions = await pump(tester);

    // Telex: "vieetj" composes "việt", underlined, until a space.
    for (final composing in ['v', 'vi', 'vie', 'viê', 'việt']) {
      tester.testTextInput.updateEditingValue(
        TextEditingValue(
          text: composing,
          selection: TextSelection.collapsed(offset: composing.length),
          composing: TextRange(start: 0, end: composing.length),
        ),
      );
      await tester.pump();
    }
    expect(actions, isEmpty);

    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'việt ',
        selection: TextSelection.collapsed(offset: 5),
      ),
    );
    await tester.pump();

    expect(actions.single, isA<PasteText>());
    expect((actions.single as PasteText).text, 'việt ');
  });

  testWidgets('Telex as the Mac types it: letters it rewrites go back with '
      'Backspace and come again as they became', (tester) async {
    final actions = await pump(tester);

    for (final typed in ['v', 'vi', 'vie', 'viê', 'viêt', 'việt', 'việt ']) {
      tester.testTextInput.updateEditingValue(
        TextEditingValue(
          text: typed,
          selection: TextSelection.collapsed(offset: typed.length),
        ),
      );
      await tester.pump();
    }

    final sent = [
      for (final action in actions)
        switch (action) {
          SendText(:final text) => text,
          PasteText(:final text) => text,
          SendKey(:final key) when key.phase == .down => '⌫',
          _ => null,
        },
    ].nonNulls.join();
    expect(sent, 'vie⌫êt⌫⌫ệt ');
  });

  testWidgets('plain letters go as text the device types', (tester) async {
    final actions = await pump(tester);

    tester.testTextInput.enterText('a');
    await tester.pump();

    expect((actions.single as SendText).text, 'a');
  });

  testWidgets('coming back to the window types on after what was typed, '
      'never over it', (tester) async {
    final actions = await pump(tester);
    tester.testTextInput.enterText('abc');
    await tester.pump();
    actions.clear();

    // Another window takes the keyboard, then this one has it again.
    final composer = composerOf(tester);
    composer.unfocus();
    await tester.pump();
    composer.requestFocus();
    await tester.pump();

    // Selected, "abc" would go with the next key, as Backspaces.
    final controller = tester
        .widget<EditableText>(find.byType(EditableText))
        .controller;
    expect(controller.text, 'abc');
    expect(controller.selection, const TextSelection.collapsed(offset: 3));
    expect(actions, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('text settled while Ferret is locked is never counted as '
      'sent', (tester) async {
    final actions = await pump(tester, locked: true);

    tester.testTextInput.enterText('abc');
    await tester.pump();

    final controller = tester
        .widget<EditableText>(find.byType(EditableText))
        .controller;
    expect(controller.text, isEmpty, reason: 'the field starts over');
    expect(actions, isEmpty, reason: 'nothing was counted as sent');
  });

  testWidgets('a click while a word is composing sends the word where it '
      'was typed, then clicks', (tester) async {
    final actions = await pump(tester);
    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'ê',
        selection: TextSelection.collapsed(offset: 1),
        composing: TextRange(start: 0, end: 1),
      ),
    );
    await tester.pump();
    // Not ASCII: it goes as a paste.
    expect(actions.whereType<PasteText>(), isEmpty, reason: 'composing');

    await tester.tap(find.byType(MirrorInput));
    await tester.pump();

    final sent = actions.whereType<PasteText>().single;
    final down = actions.indexWhere(
      (action) => action is SendPointer && action.pointer.phase == .down,
    );
    expect(sent.text, 'ê');
    expect(actions.indexOf(sent), lessThan(down));
  });

  testWidgets('the input method\'s choices open where the app was last '
      'clicked, its field and its word kept as it moves; a right click '
      'doesn\'t move it', (tester) async {
    final actions = await pump(tester);
    final input = tester.getTopLeft(find.byType(MirrorInput));
    Offset composerAt() => tester.getTopLeft(find.byType(TextComposer)) - input;
    final field = tester.state(find.byType(EditableText));

    expect(
      tester.getBottomLeft(find.byType(TextComposer)) - input,
      const Offset(0, 300),
      reason: 'before any click, the bottom corner',
    );

    await tester.tapAt(input + const Offset(120, 80), kind: .mouse);
    await tester.pump();
    expect(composerAt(), const Offset(120, 80));
    expect(tester.state(find.byType(EditableText)), same(field));
    expect(composerOf(tester).hasFocus, isTrue);

    await tester.tapAt(
      input + const Offset(300, 40),
      kind: .mouse,
      buttons: kSecondaryMouseButton,
    );
    await tester.pump();
    expect(composerAt(), const Offset(120, 80));

    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'nǐ ',
        selection: TextSelection.collapsed(offset: 3),
      ),
    );
    await tester.pump();
    expect(actions.whereType<PasteText>().last.text, 'nǐ ');
  });

  testWidgets('Back on the bar starts the word over: the next rewrite '
      'never erases in the screen Back went to', (tester) async {
    final leaving = ChangeNotifier();
    addTearDown(leaving.dispose);
    final actions = await pump(tester, leaving: leaving);
    tester.testTextInput.enterText('e');
    await tester.pump();

    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    leaving.notifyListeners();
    await tester.pump();
    actions.clear();

    final controller = tester
        .widget<EditableText>(find.byType(EditableText))
        .controller;
    expect(controller.text, isEmpty);
    tester.testTextInput.enterText('ê');
    await tester.pump();

    expect(actions.whereType<SendKey>(), isEmpty, reason: 'no Backspace');
    expect((actions.single as PasteText).text, 'ê');
  });

  testWidgets('a letter held into a shortcut lets go on the device too', (
    tester,
  ) async {
    final actions = await pump(tester);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);

    final keys = actions.whereType<SendKey>().map((action) => action.key);
    final downs = keys.where((key) => key.phase == .down).length;
    final ups = keys.where((key) => key.phase == .up).length;
    expect(downs, greaterThan(0), reason: 'the shortcut reached the device');
    expect(ups, downs);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('Enter and Backspace still go as keys', (tester) async {
    final actions = await pump(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);

    final keys = [
      for (final action in actions)
        if (action case SendKey(:final key) when key.phase == .down) key.usage,
    ];
    expect(keys, [0x28, 0x2A]);
  });

  testWidgets('while the input method composes, Enter is its own', (
    tester,
  ) async {
    final actions = await pump(tester);
    tester.testTextInput.updateEditingValue(
      const TextEditingValue(
        text: 'ni',
        selection: TextSelection.collapsed(offset: 2),
        composing: TextRange(start: 0, end: 2),
      ),
    );
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);

    expect(actions, isEmpty);
  });

  testWidgets('the field takes the keyboard when its window does', (
    tester,
  ) async {
    final elsewhere = FocusNode();
    final window = FocusScopeNode();
    addTearDown(elsewhere.dispose);
    addTearDown(window.dispose);
    final withApp = ValueNotifier(false);
    addTearDown(withApp.dispose);
    await tester.pumpWidget(
      testApp(
        ValueListenableBuilder(
          valueListenable: withApp,
          builder: (context, shown, _) => Column(
            children: [
              Focus(focusNode: elsewhere, child: const SizedBox(height: 10)),
              if (shown)
                FocusScope(
                  node: window,
                  child: const SizedBox(
                    width: 400,
                    height: 300,
                    child: MirrorInput(
                      abilities: abilities,
                      composesText: true,
                      child: SizedBox.expand(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    withApp.value = true;
    await tester.pump();
    // Another window takes the keyboard.
    elsewhere.requestFocus();
    await tester.pump();
    FocusNode composer() =>
        tester.widget<EditableText>(find.byType(EditableText)).focusNode;
    expect(composer().hasFocus, isFalse);

    // The app's window takes it back, and its view's focus lands on the
    // window itself, as when nothing in it had the keyboard yet.
    window.requestScopeFocus();
    await tester.pump();
    await tester.pump();

    expect(composer().hasFocus, isTrue);
  });

  testWidgets('a letter released in another window doesn\'t swallow the '
      'release of the same key as a shortcut later', (tester) async {
    final elsewhere = FocusNode();
    final window = FocusScopeNode();
    addTearDown(elsewhere.dispose);
    addTearDown(window.dispose);
    final actions = <InputAction>[];
    await tester.pumpWidget(
      testApp(
        Column(
          children: [
            Focus(focusNode: elsewhere, child: const SizedBox(height: 10)),
            FocusScope(
              node: window,
              child: SizedBox(
                width: 400,
                height: 300,
                child: MirrorInput(
                  abilities: abilities,
                  desktopMouse: true,
                  composesText: true,
                  onAction: actions.add,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    window.requestScopeFocus();
    await tester.pump();
    await tester.pump();

    // A goes down for the input method, and comes up in another window.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.keyA, character: 'a');
    elsewhere.requestFocus();
    await tester.pump();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.keyA);
    window.requestScopeFocus();
    await tester.pump();
    await tester.pump();
    actions.clear();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);

    final keysA = [
      for (final action in actions)
        if (action case SendKey(:final key) when key.usage == 0x04) key.phase,
    ];
    expect(keysA, [KeyPhase.down, KeyPhase.up]);
  });

  testWidgets('an app whose first picture comes while another window has '
      'the keyboard leaves it there', (tester) async {
    final elsewhere = FocusNode();
    addTearDown(elsewhere.dispose);
    final withApp = ValueNotifier(false);
    addTearDown(withApp.dispose);
    await tester.pumpWidget(
      testApp(
        ValueListenableBuilder(
          valueListenable: withApp,
          builder: (context, shown, _) => Column(
            children: [
              Focus(focusNode: elsewhere, child: const SizedBox(height: 10)),
              if (shown)
                const FocusScope(
                  child: SizedBox(
                    width: 400,
                    height: 300,
                    child: MirrorInput(
                      abilities: abilities,
                      composesText: true,
                      child: SizedBox.expand(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    elsewhere.requestFocus();
    await tester.pump();

    withApp.value = true;
    await tester.pump();
    await tester.pump();

    expect(elsewhere.hasFocus, isTrue);
    expect(composerOf(tester).hasFocus, isFalse);

    // Focus parked on the root belongs to no window.
    FocusManager.instance.rootScope.requestScopeFocus();
    await tester.pump();
    await tester.pump();
    expect(composerOf(tester).hasFocus, isFalse);
  });

  testWidgets('an emoji changed for another goes back as one Backspace', (
    tester,
  ) async {
    final actions = await pump(tester);

    for (final typed in ['😀', '😃']) {
      tester.testTextInput.updateEditingValue(
        TextEditingValue(
          text: typed,
          selection: TextSelection.collapsed(offset: typed.length),
        ),
      );
      await tester.pump();
    }

    final sent = [
      for (final action in actions)
        switch (action) {
          SendText(:final text) => text,
          PasteText(:final text) => text,
          SendKey(:final key) when key.phase == .down => '⌫',
          _ => null,
        },
    ].nonNulls.join();
    expect(sent, '😀⌫😃');
  });

  testWidgets('a Mac dead key, such as Option+E, goes to the input method '
      'to start an accent; Option+arrow still goes to the device', (
    tester,
  ) async {
    final actions = await pump(tester);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    // Option+E is a dead key: the Mac gives it no character, which the
    // test keyboard can't send. The field's own handler gets it instead.
    final composer = composerOf(tester);
    final result = switch (composer.onKeyEvent) {
      final onKey? => onKey(
        composer,
        const KeyDownEvent(
          physicalKey: PhysicalKeyboardKey.keyE,
          logicalKey: LogicalKeyboardKey.keyE,
          timeStamp: Duration.zero,
        ),
      ),
      null => KeyEventResult.handled,
    };
    expect(result, KeyEventResult.ignored, reason: 'left to the input method');

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);

    final keys = [
      for (final action in actions)
        if (action case SendKey(:final key) when key.phase == .down) key.usage,
    ];
    expect(keys, isNot(contains(0x08)), reason: 'E is the input method\'s');
    expect(keys, contains(0x50));
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('outside composing, arrows and Delete are the device\'s, not '
      'the hidden field\'s', (tester) async {
    final actions = await pump(tester);
    expect(composerOf(tester).hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.delete);

    final keys = [
      for (final action in actions)
        if (action case SendKey(:final key) when key.phase == .down) key.usage,
    ];
    expect(keys, [0x50, 0x4C]);
  });

  testWidgets('a key the window around keeps, such as a desktop\'s '
      'shortcut, never reaches the app, nor its release; others do', (
    tester,
  ) async {
    final actions = <InputAction>[];
    final around = <KeyEvent>[];
    await tester.pumpWidget(
      testApp(
        Focus(
          onKeyEvent: (node, event) {
            around.add(event);
            return KeyEventResult.handled;
          },
          child: SizedBox(
            width: 400,
            height: 300,
            child: MirrorInput(
              abilities: abilities,
              desktopMouse: true,
              composesText: true,
              onAction: actions.add,
              passesKey: (event) => event.logicalKey == LogicalKeyboardKey.keyL,
              child: const SizedBox.expand(),
            ),
          ),
        ),
        scroll: false,
      ),
    );
    FocusScope.of(tester.element(find.byType(MirrorInput))).requestScopeFocus();
    await tester.pump();
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.keyL);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.keyL);
    final sentForL = actions.where(
      (action) => action is SendKey && action.key.usage == 0x0F,
    );
    expect(sentForL, isEmpty);
    Iterable<Type> aroundFor(LogicalKeyboardKey key) => [
      for (final event in around)
        if (event.logicalKey == key) event.runtimeType,
    ];
    expect(aroundFor(LogicalKeyboardKey.keyL), [KeyDownEvent, KeyUpEvent]);

    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    final before = actions.length;

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);

    expect(aroundFor(LogicalKeyboardKey.enter), isEmpty);
    expect(actions.skip(before).whereType<SendKey>(), isNotEmpty);
  });
}
