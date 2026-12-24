import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

void main() {
  testWidgets('the page fades just above the child, and still takes taps', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      FluffyTheme(
        data: FluffyThemeData.fallback(),
        child: Directionality(
          textDirection: .ltr,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: .opaque,
                  onTap: () => taps++,
                ),
              ),
              const PageEndFade(child: SizedBox(height: 60, key: Key('bar'))),
            ],
          ),
        ),
      ),
    );

    final bar = tester.getRect(find.byKey(const Key('bar')));
    final fade = tester.getRect(find.byType(DecoratedBox));
    expect(bar.height, 60);
    expect(fade.bottom, bar.top);
    expect(fade.height, PageEndFade.extent);

    await tester.tapAt(fade.center);
    expect(taps, 1);
  });
}
