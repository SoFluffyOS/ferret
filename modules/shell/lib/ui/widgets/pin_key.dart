import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// One round key of [PinKeypad]: a digit, or an icon such as delete. A
/// screen reader says [semanticLabel].
class PinKey extends StatelessWidget {
  const PinKey({
    super.key,
    required this.semanticLabel,
    required this.child,
    required this.onTap,
    this.isFilled = true,
  });

  final String semanticLabel;
  final Widget child;
  final VoidCallback? onTap;

  /// Whether the key has a fill: digits do, delete sits bare like on a
  /// phone's passcode screen.
  final bool isFilled;

  static double get size => Spacing.d72;

  @override
  Widget build(BuildContext context) {
    final fill = switch (isFilled) {
      true => context.palette.surface,
      false => null,
    };

    // Keys never take the focus from the PIN field, so a hardware
    // keyboard and Enter still type there.
    return ExcludeFocus(
      child: Tappable(
        onTap: onTap,
        semanticLabel: semanticLabel,
        semanticButton: true,
        enableFocusBorder: false,
        child: SizedBox.square(
          dimension: size,
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: fill,
              shape: const CircleBorder(),
            ),
            child: Center(child: ExcludeSemantics(child: child)),
          ),
        ),
      ),
    );
  }
}
