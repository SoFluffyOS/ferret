import 'dart:ui';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shell/shell.dart';

import 'support/memory_discovery.dart';

class _PopoverWindow implements EngineWindow {
  _PopoverWindow(this.view, this.onClosed);

  @override
  final FlutterView view;
  final VoidCallback onClosed;

  @override
  bool isOpen = true;

  @override
  int? get handle => 0x2A;

  @override
  void close() {
    isOpen = false;
    onClosed();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Windows extends EngineWindows {
  _Windows(this.view) : super.test();

  final FlutterView view;
  final List<_PopoverWindow> opened = [];

  @override
  EngineWindow? open({
    required String title,
    required Size size,
    required Size minimumSize,
    required VoidCallback onClosed,
    VoidCallback? onClosing,
  }) {
    final window = _PopoverWindow(view, onClosed);
    opened.add(window);
    return window;
  }
}

class _Quiet implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

void main() {
  const channel = MethodChannel(DesktopWindow.channelName);
  const codec = StandardMethodCodec();
  late List<MethodCall> calls;
  late _Windows windows;
  late TrayPopover popover;
  late AppViews views;
  var adopts = true;

  setUpAll(initializeDateFormatting);

  Future<void> fromRunner(
    WidgetTester tester,
    String method, [
    Object? arguments,
  ]) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      DesktopWindow.channelName,
      codec.encodeMethodCall(MethodCall(method, arguments)),
      (_) {},
    );
    await tester.pump();
  }

  Future<void> start(WidgetTester tester) async {
    calls = [];
    adopts = true;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      return switch (call.method) {
        'popover.adopt' => adopts,
        _ => null,
      };
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final desktop = DesktopWindow.withChannel(channel);
    windows = _Windows(tester.view);
    popover = TrayPopover(windows: windows, desktop: desktop);
    addTearDown(popover.dispose);
    views = AppViews(
      menubar: FerretMenubar(supported: false),
      settings: MemorySettingsStore(),
      desktopWindow: desktop,
      trayPopover: popover,
    );
    addTearDown(views.dispose);
    await popover.start();
    calls.clear();
  }

  Iterable<String> methods() => calls.map((call) => call.method);

  testWidgets('the first click makes the window, drawn only once the runner '
      'has it, and later ones make no other', (tester) async {
    await start(tester);
    final viewAtAdoption = <FlutterView?>[];
    popover.addListener(() => viewAtAdoption.add(popover.view));
    expect(popover.view, isNull);

    await fromRunner(tester, 'popover.wanted');
    await fromRunner(tester, 'popover.wanted');

    expect(windows.opened, hasLength(1));
    expect(calls.single.method, 'popover.adopt');
    expect(calls.single.arguments, {
      'handle': 0x2A,
      'width': 380,
      'height': 560,
    });
    expect(viewAtAdoption, [tester.view]);
  });

  testWidgets('a popover the runner can\'t take gives the icon back to the '
      'window', (tester) async {
    await start(tester);
    adopts = false;

    await fromRunner(tester, 'popover.wanted');

    expect(popover.view, isNull);
    expect(windows.opened.single.isOpen, isFalse);
    expect(methods(), [
      'popover.adopt',
      'popover.setEnabled',
      'window.show',
    ]);
    expect(calls[1].arguments, {'value': false});
  });

  testWidgets('open, the popover is the view in front, and what needs room '
      'moves to the window', (tester) async {
    await start(tester);
    expect(views.canOpenWindow, isTrue);
    expect(views.activeNavigatorKey, views.mainNavigatorKey);

    await fromRunner(tester, 'popover.visible', {'value': true});
    expect(views.activeNavigatorKey, popover.navigatorKey);

    await views.reveal();
    expect(calls, isEmpty);

    await views.moveToWindow();
    expect(methods(), ['window.show', 'popover.hide']);

    await fromRunner(tester, 'popover.visible', {'value': false});
    expect(views.activeNavigatorKey, views.mainNavigatorKey);
    calls.clear();

    await views.reveal();
    expect(methods(), ['window.show']);
  });

  testWidgets('in the popover, Settings opens in the window, Esc closes it, '
      'and it takes no dropped files', (tester) async {
    debugDefaultTargetPlatformOverride = .windows;
    try {
      await start(tester);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = TrayPopover.size;
      addTearDown(tester.view.reset);
      final engine = await tester.runAsync(() async {
        final engine = await FerretEngine.create(
          secrets: MemorySecretStore(),
          settings: MemorySettingsStore(),
          device: const LocalDevice(
            name: 'Studio PC',
            platform: .PLATFORM_WINDOWS,
            formFactor: .FORM_FACTOR_DESKTOP,
          ),
          discovery: MemoryDiscoveryBus().join(),
          port: 0,
        );
        await engine.start();
        return engine;
      });
      if (engine == null) {
        throw StateError('no engine');
      }

      final host = EngineHost(engine);
      final pause = PauseController(engine);
      final featureContext = FeatureContext(
        engine: engine,
        navigatorKey: views.navigatorKey,
        notifier: _Quiet(),
      );
      final registry = WindowNavRegistry(featureContext, views: views);
      final window = WindowNavViewModel(
        host: host,
        navigatorKey: views.mainNavigatorKey,
        pageFor: (destination) => DestinationPage(destination: destination),
      );
      registry.add(window);
      var closed = 0;
      await tester.pumpWidget(
        TrayPopoverScope(
          onClose: () => closed++,
          onOpenWindow: () {},
          child: FerretApp(
            host: host,
            pause: pause,
            features: const [],
            featureContext: FeatureContext(
              engine: engine,
              navigatorKey: popover.navigatorKey,
              notifier: _Quiet(),
            ),
            navigation: registry,
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(PopoverKeysFrame), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) => '${widget.runtimeType}' == 'DropTarget',
        ),
        findsNothing,
      );

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.comma);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      expect(methods(), contains('window.show'));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      expect(closed, 1);

      await tester.pumpWidget(const SizedBox.shrink());
      registry.remove(window);
      window.dispose();
      pause.dispose();
      host.dispose();
      await tester.runAsync(engine.stop);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
