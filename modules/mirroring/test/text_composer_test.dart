import 'package:ferret_mirroring/ferret_mirroring.dart';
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

  Future<List<InputAction>> pump(WidgetTester tester) async {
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
            onAction: actions.add,
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
    await tester.pump();
    return actions;
  }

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

  testWidgets('plain letters go as text the device types', (tester) async {
    final actions = await pump(tester);

    tester.testTextInput.enterText('a');
    await tester.pump();

    expect((actions.single as SendText).text, 'a');
  });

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
}
