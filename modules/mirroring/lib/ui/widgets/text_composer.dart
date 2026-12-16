import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';

/// An invisible field that keeps this computer's input method at work
/// while a phone app has the keyboard: Vietnamese Telex, Pinyin, accents
/// and dictation compose here, and [onCommitted] gets what they settle
/// on. It holds the keyboard focus; keys the field doesn't take reach the
/// widgets around it.
class TextComposer extends StatefulWidget {
  const TextComposer({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onCommitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  /// Text the input method finished composing, or a plain character.
  final ValueChanged<String> onCommitted;

  /// Whether the input method is in the middle of composing, so every key
  /// is its own until it settles.
  static bool isComposing(TextEditingValue value) =>
      value.composing.isValid && !value.composing.isCollapsed;

  @override
  State<TextComposer> createState() => _TextComposerState();
}

class _TextComposerState extends State<TextComposer> {
  bool _clearing = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    final value = widget.controller.value;
    if (_clearing || TextComposer.isComposing(value) || value.text.isEmpty) {
      return;
    }

    _clearing = true;
    widget.controller.value = TextEditingValue.empty;
    _clearing = false;
    widget.onCommitted(value.text);
  }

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
            controller: widget.controller,
            focusNode: widget.focusNode,
            autofocus: true,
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
