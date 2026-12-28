import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'support/memory_discovery.dart';
import 'test_app.dart';

class _QuietNotifier implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

/// A feature whose lines can't go by themselves: a copied clip, and a
/// transfer going on.
class _Clips extends FeatureUi {
  @override
  String get featureId => 'clips';

  @override
  Feature get feature => throw UnimplementedError();

  @override
  String title(BuildContext context) => 'Clips';

  @override
  IconData get icon => LucideIcons.clipboard;

  @override
  List<ActivityItem> activity(BuildContext context, FeatureContext feature) => [
    ActivityItem(
      id: 'clip',
      icon: LucideIcons.clipboard,
      title: 'Copied on Pixel 9',
      detail: 'my home address',
      at: DateTime(2026, 12, 4, 10),
    ),
    ActivityItem(
      id: 'older',
      icon: LucideIcons.clipboard,
      title: 'Copied here',
      at: DateTime(2026, 12, 4, 9),
    ),
    const ActivityItem(
      id: 'transfer',
      icon: LucideIcons.upload,
      title: 'Sending to Pixel 9',
      pinned: true,
    ),
  ];
}

void main() {
  late FerretEngine engine;
  late SettingsStore settings;
  late FeatureContext featureContext;

  Future<void> pump(WidgetTester tester, Widget child) async {
    settings = MemorySettingsStore();
    final started = await tester.runAsync(
      () => FerretEngine.create(
        secrets: MemorySecretStore(),
        settings: settings,
        device: const LocalDevice(
          name: 'Mac',
          platform: .PLATFORM_MACOS,
          formFactor: .FORM_FACTOR_LAPTOP,
        ),
        features: const [],
        discovery: MemoryDiscoveryBus().join(),
        port: 0,
      ),
    );
    engine = started ?? (throw StateError('no engine'));
    final host = EngineHost(engine);
    featureContext = FeatureContext(
      engine: engine,
      navigatorKey: GlobalKey<NavigatorState>(),
      notifier: _QuietNotifier(),
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      host.dispose();
      await tester.runAsync(engine.stop);
    });
    await tester.pumpWidget(
      testApp(
        ChangeNotifierProvider.value(
          value: host,
          child: ShellScope(
            features: [_Clips()],
            featureContext: featureContext,
            child: child,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('a copied clip can be taken away, a transfer going on not', (
    tester,
  ) async {
    await pump(tester, const ActivityFrame(limit: 3));

    expect(find.text('Copied on Pixel 9'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('Dismiss')), findsWidgets);
    final clears = ActivityClears.of(featureContext);
    final lines = ActivityFeed.gather(
      tester.element(find.byType(ActivityFrame)),
      [_Clips()],
      featureContext,
    );
    expect(lines.pinned.single.onDismiss, isNull);
    lines.recent.first.onDismiss?.call();
    await tester.pump();

    expect(find.text('Copied on Pixel 9'), findsNothing);
    expect(find.text('Copied here'), findsOneWidget);
    expect(find.text('Sending to Pixel 9'), findsOneWidget);
    expect(clears.canUndo, isFalse);
  });

  test('a feature hears which of its lines went and came back', () {
    final heard = <String>[];
    ActivityItem line(String id) => ActivityClears.named(
      'clips',
      ActivityItem(
        id: id,
        icon: LucideIcons.clipboard,
        title: id,
        onHidden: (isHidden) => heard.add('$id $isHidden'),
      ),
    );

    final clears = ActivityClears()..dismiss(line('a'));
    expect(heard, ['a true']);

    heard.clear();
    clears.clear([line('a'), line('b')]);
    expect(heard, ['b true']);

    heard.clear();
    clears.undo();
    expect(heard, ['b false']);
  });

  testWidgets('Clear takes away what is over, and Undo brings it back', (
    tester,
  ) async {
    await pump(tester, const ActivityPage());

    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(find.text('Copied on Pixel 9'), findsNothing);
    expect(find.text('Copied here'), findsNothing);
    expect(find.text('Sending to Pixel 9'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();
    expect(find.text('Copied on Pixel 9'), findsOneWidget);
    expect(find.text('Clear'), findsOneWidget);
  });

  testWidgets('Undo goes after a moment', (tester) async {
    await pump(tester, const ActivityPage());

    await tester.tap(find.text('Clear'));
    await tester.pump();
    await tester.pump(ActivityPage.undoFor);

    expect(find.text('Undo'), findsNothing);
    expect(find.text('Copied on Pixel 9'), findsNothing);
    // Only the transfer going on is left: nothing to clear.
    expect(find.text('Clear'), findsNothing);
  });

  testWidgets('with Show Activity off only what goes on now shows', (
    tester,
  ) async {
    await pump(tester, const ActivityFrame(limit: 3));

    await settings.set(ActivityFrame.onHomeKey, false);
    await tester.pump();

    expect(find.text('Copied on Pixel 9'), findsNothing);
    expect(find.text('Sending to Pixel 9'), findsOneWidget);
  });
}
