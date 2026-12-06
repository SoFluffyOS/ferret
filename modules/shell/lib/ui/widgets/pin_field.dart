import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/services.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A field for a Ferret PIN: digits only, hidden, and Enter to go on.
/// [usesKeypad] keeps the system keyboard away for a [PinKeypad] that
/// types into [controller]; the field still takes a hardware keyboard and
/// tells screen readers how many digits it holds.
class PinField extends StatelessWidget {
  const PinField({
    super.key,
    required this.controller,
    required this.label,
    required this.onSubmitted,
    this.focusNode,
    this.enabled = true,
    this.usesKeypad = false,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String label;
  final VoidCallback onSubmitted;
  final bool enabled;
  final bool usesKeypad;

  static final _notDigits = RegExp(r'\D');

  @override
  Widget build(BuildContext context) {
    return InputText(
      controller: controller,
      focusNode: focusNode,
      label: label,
      obscureText: true,
      readOnly: !enabled,
      maxLength: AppLock.longestPin,
      keyboardType: switch (usesKeypad) {
        true => TextInputType.none,
        false => TextInputType.number,
      },
      autoFillHints: const [],
      textInputAction: TextInputAction.done,
      onChanged: _keepDigits,
      onSubmitted: (_) => onSubmitted(),
    );
  }

  void _keepDigits(String text) {
    final digits = text.replaceAll(_notDigits, '');
    if (digits == text) {
      return;
    }

    controller.value = TextEditingValue(
      text: digits,
      selection: TextSelection.collapsed(offset: digits.length),
    );
  }
}
