import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/ui/ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('on a landscape phone the keyboard leaves OK in reach', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(800, 360)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: 200);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => PinDialog.show(
              context,
              title: 'Enter your current PIN',
              message: 'Ferret asks for it before the PIN changes.',
              confirmText: 'Next',
              error: 'The PINs did not match.',
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Next'));
    await tester.pumpAndSettle();
    expect(tester.getRect(find.text('Next')).bottom, lessThanOrEqualTo(160));
  });
}
