import 'dart:async';

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeEngine implements FerretEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _page(String text) => ColoredBox(
  color: const Color(0xFFFFFFFF),
  child: Center(child: Text(text)),
);

/// The menubar app, where a keyboard shortcut opens pages.
final _mac = TargetPlatformVariant.only(TargetPlatform.macOS);

void main() {
  late GlobalKey<NavigatorState> navigatorKey;
  late FeatureContext feature;

  Future<void> pumpApp(WidgetTester tester) async {
    navigatorKey = GlobalKey<NavigatorState>();
    feature = FeatureContext(
      engine: _FakeEngine(),
      navigatorKey: navigatorKey,
      notifier: _FakeNotifier(),
    );
    await tester.pumpWidget(
      WidgetsApp(
        color: const Color(0xFFFFFFFF),
        navigatorKey: navigatorKey,
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
        home: _page('Home'),
      ),
    );
  }

  Future<void> back(WidgetTester tester) async {
    navigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
  }

  testWidgets('a named page asked for again does not stack', (tester) async {
    await pumpApp(tester);

    for (var i = 0; i < 3; i++) {
      unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Clips'), findsOneWidget);

    await back(tester);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Clips'), findsNothing);
  }, variant: _mac);

  testWidgets('a page above it, such as pairing, stays open', (
    tester,
  ) async {
    await pumpApp(tester);

    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();
    unawaited(feature.push<void>(_page('Compare the code')));
    await tester.pumpAndSettle();
    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();

    expect(find.text('Compare the code'), findsOneWidget);
    await back(tester);
    expect(find.text('Clips'), findsOneWidget);
    await back(tester);
    expect(find.text('Home'), findsOneWidget);
  }, variant: _mac);

  testWidgets('a dialog above it stays open', (tester) async {
    await pumpApp(tester);

    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();
    unawaited(
      showGeneralDialog<void>(
        context: navigatorKey.currentContext!,
        pageBuilder: (_, _, _) => _page('Cancel restart?'),
      ),
    );
    await tester.pumpAndSettle();
    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();

    expect(find.text('Cancel restart?'), findsOneWidget);
    await back(tester);
    expect(find.text('Clips'), findsOneWidget);
  }, variant: _mac);

  testWidgets('once closed, it opens again', (tester) async {
    await pumpApp(tester);

    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();
    await back(tester);
    unawaited(feature.push<void>(_page('Clips'), name: 'clips'));
    await tester.pumpAndSettle();

    expect(find.text('Clips'), findsOneWidget);
  }, variant: _mac);

  testWidgets('pages without a name still stack', (tester) async {
    await pumpApp(tester);

    unawaited(feature.push<void>(_page('Chat')));
    await tester.pumpAndSettle();
    unawaited(feature.push<void>(_page('Chat')));
    await tester.pumpAndSettle();
    await back(tester);

    expect(find.text('Chat'), findsOneWidget);
  }, variant: _mac);
}
