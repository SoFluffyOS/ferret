import 'package:flutter_test/flutter_test.dart';
import 'package:shell/ui/ui.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('a start over that fails offers Start over again', (
    tester,
  ) async {
    var tries = 0;
    await tester.pumpWidget(
      testApp(
        ForgotPinPage(
          approvers: () => const [],
          changes: const Stream.empty(),
          onStartOver: () async {
            tries++;
            throw StateError('The store did not answer');
          },
          onApproved: () async {},
        ),
      ),
    );

    await tester.tap(find.text('Start over'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start over').last);
    await tester.pumpAndSettle();

    expect(tries, 1);
    expect(find.text('Starting over…'), findsNothing);
    expect(find.text("Couldn't start over. Try again."), findsOneWidget);
    final button = tester.widget<Button>(
      find.ancestor(of: find.text('Start over'), matching: find.byType(Button)),
    );
    expect(button.enable, isTrue);
  });
}
