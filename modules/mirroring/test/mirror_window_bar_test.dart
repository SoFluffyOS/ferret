import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/test_app.dart';

void main() {
  Widget bar({VoidCallback? onDragStart}) => testApp(
    Align(
      alignment: Alignment.topCenter,
      child: MirrorWindowBar(title: 'Pixel 9', onDragStart: onDragStart),
    ),
    scroll: false,
  );

  testWidgets('on Windows and Linux, a window of its own has its name in '
      'the title bar above, so the bar leaves it out', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(bar(onDragStart: () {}));
    expect(find.text('Pixel 9'), findsNothing);
    expect(MirrorWindowBar.buttonsWidth, lessThan(40));

    // Inside Ferret's own window, nothing else names it.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(bar());
    expect(find.text('Pixel 9'), findsOne);
  });

  testWidgets('on a Mac the bar is the title bar: it names the window, '
      'beside room for its buttons', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(bar(onDragStart: () {}));

    expect(find.text('Pixel 9'), findsOne);
    expect(MirrorWindowBar.buttonsWidth, 80);
  });
}
