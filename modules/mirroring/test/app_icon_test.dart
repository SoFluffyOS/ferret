import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/ui/widgets/widgets.dart';

import 'helpers/test_app.dart';

void main() {
  const gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');

  for (final (place, size) in [('bar', 16.0), ('dock', 48.0)]) {
    testWidgets('an app\'s letter stays inside its tile in the $place, with '
        'the text twice as large', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(
        testApp(
          Center(
            child: AppIcon(app: gmail, size: size),
          ),
          scroll: false,
        ),
      );

      final tile = tester.getRect(find.byType(AppIcon));
      final letter = tester.getRect(find.text('G'));
      expect(tile.size, Size.square(size));
      expect(
        tile.contains(letter.topLeft) && tile.contains(letter.bottomRight),
        isTrue,
        reason: '$letter in $tile',
      );
      expect(letter.height, lessThan(size * 0.6));
    });
  }
}
