import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// A number pad for the PIN on a touch screen, like a phone's passcode
/// screen: 1 to 9, then [leading] or a gap, 0 and delete. It types into
/// [controller], at most [AppLock.longestPin] digits, so the system
/// keyboard and its "- , ." keys never show.
class PinKeypad extends StatelessWidget {
  const PinKeypad({
    super.key,
    required this.controller,
    required this.deleteLabel,
    this.enabled = true,
    this.leading,
  });

  final TextEditingController controller;

  /// What a screen reader calls the delete key.
  final String deleteLabel;
  final bool enabled;

  /// The bottom left key, such as one for the system's biometric prompt.
  final Widget? leading;

  /// The least screen height that holds the pad with the rest of a lock
  /// screen or a PIN dialog: a phone held upright, but not on its side,
  /// where the system keyboard takes over.
  static const minScreenHeight = 640.0;

  /// Whether a PIN is typed on this pad here: on a phone or a tablet
  /// with room for it.
  static bool isUsed(BuildContext context) {
    final isTouch = switch (defaultTargetPlatform) {
      .android || .iOS => true,
      _ => false,
    };

    return isTouch && MediaQuery.sizeOf(context).height >= minScreenHeight;
  }

  void _type(String digit) {
    final text = controller.text;
    if (text.length >= AppLock.longestPin) {
      return;
    }

    _set('$text$digit');
  }

  void _delete() {
    final text = controller.text;
    if (text.isEmpty) {
      return;
    }

    _set(text.substring(0, text.length - 1));
  }

  void _set(String text) => controller.value = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final digitStyle = context.fluffyTheme.typography.title2.copyWith(
      color: palette.text,
    );

    Widget digit(String value) => PinKey(
      semanticLabel: value,
      onTap: switch (enabled) {
        true => () => _type(value),
        false => null,
      },
      child: Text(value, style: digitStyle),
    );

    Widget row(List<Widget> keys) => Row(
      mainAxisAlignment: .spaceEvenly,
      children: keys,
    );

    return Column(
      mainAxisSize: .min,
      children: [
        row([digit('1'), digit('2'), digit('3')]),
        Spacing.v12,
        row([digit('4'), digit('5'), digit('6')]),
        Spacing.v12,
        row([digit('7'), digit('8'), digit('9')]),
        Spacing.v12,
        row([
          SizedBox.square(dimension: PinKey.size, child: leading),
          digit('0'),
          PinKey(
            semanticLabel: deleteLabel,
            isFilled: false,
            onTap: switch (enabled) {
              true => _delete,
              false => null,
            },
            child: Icon(
              LucideIcons.delete,
              size: Spacing.d24,
              color: palette.text,
            ),
          ),
        ]),
      ],
    );
  }
}
