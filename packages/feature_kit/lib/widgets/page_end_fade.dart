import 'package:feature_kit/theme/theme.dart';
import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Something under a page that scrolls, such as the popover's shelf: the
/// page fades into the background just above [child], so a card going down
/// there never looks cut off.
class PageEndFade extends StatelessWidget {
  const PageEndFade({super.key, required this.child});

  final Widget child;

  /// How far up the page fades out.
  static double get extent => Spacing.d16;

  @override
  Widget build(BuildContext context) {
    final background = context.palette.background;

    // The fade comes first, so a shadow of [child] stays on top of it.
    return Stack(
      clipBehavior: .none,
      children: [
        Positioned(
          top: -extent,
          left: 0,
          right: 0,
          height: extent,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: .topCenter,
                  end: .bottomCenter,
                  colors: [background.withValues(alpha: 0), background],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
