import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';

/// An invisible field that keeps this computer's input method at work
/// while a phone app has the keyboard: Vietnamese Telex, Pinyin, accents
/// and dictation compose here. Whoever owns [focusNode] gives it the
/// keyboard, only when its window has it, and handles keys first; whoever
/// owns [controller] follows what the field holds.
class TextComposer extends StatelessWidget {
  const TextComposer({
    super.key,
    required this.controller,
    required this.focusNode,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  /// Whether the input method is in the middle of composing, so every key
  /// is its own until it settles.
  static bool isComposing(TextEditingValue value) =>
      value.composing.isValid && !value.composing.isCollapsed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    // Not shown, but laid out: the input method's own window shows next
    // to it, at the bottom corner of the app.
    return ExcludeSemantics(
      child: Opacity(
        opacity: 0,
        child: SizedBox(
          width: 1,
          height: 1,
          child: EditableText(
            controller: controller,
            focusNode: focusNode,
            // A Mac selects a field's text when it takes focus: the next
            // key would replace what was typed before, and the phone would
            // get Backspaces for text it already has.
            selectAllOnFocus: false,
            style: const TextStyle(fontSize: 1),
            cursorColor: palette.text,
            backgroundCursorColor: palette.mutedText,
            keyboardType: TextInputType.text,
            autocorrect: false,
            enableSuggestions: false,
          ),
        ),
      ),
    );
  }
}
