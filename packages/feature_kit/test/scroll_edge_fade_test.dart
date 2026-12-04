import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ScrollController controller;

  setUp(() => controller = ScrollController());
  tearDown(() => controller.dispose());

  Future<void> pumpRow(WidgetTester tester, {required int tiles}) =>
      tester.pumpWidget(
        Directionality(
          textDirection: .ltr,
          child: Align(
            alignment: .topLeft,
            child: SizedBox(
              width: 300,
              height: 50,
              child: ScrollEdgeFade(
                controller: controller,
                child: SingleChildScrollView(
                  controller: controller,
                  scrollDirection: .horizontal,
                  child: Row(
                    children: [
                      for (var tile = 0; tile < tiles; tile++)
                        const SizedBox(width: 100, height: 50),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('a row that fits stays sharp', (tester) async {
    await pumpRow(tester, tiles: 2);
    await tester.pump();

    expect(find.byType(ShaderMask), findsNothing);
  });

  testWidgets('a row that goes on fades wherever more is out of view', (
    tester,
  ) async {
    await pumpRow(tester, tiles: 10);
    await tester.pump();
    expect(find.byType(ShaderMask), findsOneWidget);

    controller.jumpTo(controller.position.maxScrollExtent / 2);
    await tester.pump();
    expect(find.byType(ShaderMask), findsOneWidget);

    controller.jumpTo(0);
    await tester.pump();
    expect(find.byType(ShaderMask), findsOneWidget);
  });

  testWidgets('items going away until it fits make it sharp again', (
    tester,
  ) async {
    await pumpRow(tester, tiles: 10);
    await tester.pump();
    expect(find.byType(ShaderMask), findsOneWidget);

    await pumpRow(tester, tiles: 2);
    await tester.pump();

    expect(find.byType(ShaderMask), findsNothing);
  });
}
