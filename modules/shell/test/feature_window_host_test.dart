import 'dart:async';
import 'dart:io';
import 'dart:ui' show FlutterView;

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
// The pigeon API is what a fake of the Mac side implements.
// ignore: implementation_imports
import 'package:ferret_menubar/src/messages.g.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

class _FakeMenubarApi implements MenubarHostApi {
  _FakeMenubarApi(this.viewId);

  final int viewId;
  final List<String> opened = [];
  final List<Size> sizes = [];
  int focused = 0;
  int dragged = 0;
  int closed = 0;

  /// The Mac turns the next window down, as when Flutter won't give it a
  /// view of its own.
  bool refuses = false;

  /// Whether the Mac can still give a new window a view.
  bool canMake = true;

  @override
  Future<bool> isWindowSupported() async => true;

  @override
  Future<bool> canMakeView() async => canMake;

  @override
  Future<int> openPictureWindow(
    String id,
    String title,
    double width,
    double height,
    double barHeight,
    bool fullScreen,
  ) async {
    if (refuses) {
      throw PlatformException(code: 'no_window');
    }

    opened.add(
      '$id: $title, ${width.round()} × ${height.round()}, bar ${barHeight.round()}',
    );
    return viewId;
  }

  @override
  Future<void> setPictureWindowSize(double width, double height) async =>
      sizes.add(Size(width, height));

  @override
  Future<void> focusPictureWindow() async => focused++;

  int picks = 0;

  @override
  Future<List<String>> pickFilesInPictureWindow() async {
    picks++;
    return ['/Users/me/report.pdf'];
  }

  @override
  Future<void> dragPictureWindow() async => dragged++;

  @override
  Future<void> closePictureWindow() async => closed++;

  final List<String> alongside = [];

  /// What the next alongside open waits on, for one still under way.
  Future<void>? alongsideGate;
  final List<String> alongsideFocused = [];
  final List<String> alongsideClosed = [];

  @override
  Future<int> openAlongsideWindow(
    String id,
    String title,
    double width,
    double height,
    double minWidth,
    double minHeight,
    double barHeight,
  ) async {
    await alongsideGate;
    alongside.add(
      '$id: $title, ${width.round()} × ${height.round()}, '
      'at least ${minWidth.round()} × ${minHeight.round()}, bar ${barHeight.round()}',
    );
    return viewId;
  }

  @override
  Future<void> focusAlongsideWindow(String id) async =>
      alongsideFocused.add(id);

  @override
  Future<void> closeAlongsideWindow(String id) async => alongsideClosed.add(id);

  final List<String> fullScreenAsked = [];

  @override
  Future<void> setAlongsideFullScreen(String id, bool fullScreen) async =>
      fullScreenAsked.add('$id: $fullScreen');

  int closedAll = 0;

  @override
  Future<void> closeAllAlongsideWindows() async => closedAll++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A window Flutter opened, on Windows or Linux.
class _FakeEngineWindow implements EngineWindow {
  _FakeEngineWindow(
    this.view,
    this.title,
    this.size,
    this.onClosed,
    this.onClosing,
  );

  @override
  final FlutterView view;
  final String title;
  final VoidCallback onClosed;
  final VoidCallback? onClosing;

  /// The person closes the window with its title bar's close button.
  void closeByHand() {
    onClosing?.call();
    close();
  }

  @override
  Size size;

  @override
  bool isOpen = true;

  @override
  int? get handle => null;

  @override
  final ValueNotifier<bool> shown = ValueNotifier(true);

  @override
  bool isFullScreen = false;

  int activated = 0;
  double? ratio;
  double? barHeight;
  bool onTop = false;

  @override
  Offset? position = const Offset(100, 50);

  @override
  void setSize(Size size) => this.size = size;

  @override
  void keepShape(double ratio, {required double barHeight}) {
    this.ratio = ratio;
    this.barHeight = barHeight;
  }

  @override
  void setOnTop(bool onTop) => this.onTop = onTop;

  @override
  void moveTo(Offset position) => this.position = position;

  @override
  void setFullScreen(bool fullScreen) => isFullScreen = fullScreen;

  @override
  void activate() => activated++;

  @override
  void close() {
    if (!isOpen) {
      return;
    }

    isOpen = false;
    onClosed();
  }
}

class _FakeEngineWindows extends EngineWindows {
  _FakeEngineWindows(this.view) : super.test();

  final FlutterView view;
  final List<_FakeEngineWindow> opened = [];

  @override
  bool canKeepOnTop = true;

  @override
  EngineWindow? open({
    required String title,
    required Size size,
    required Size minimumSize,
    required VoidCallback onClosed,
    VoidCallback? onClosing,
  }) {
    final window = _FakeEngineWindow(view, title, size, onClosed, onClosing);
    opened.add(window);
    return window;
  }
}

FeatureWindow _screenOf(String id, String name) => FeatureWindow(
  id: id,
  title: '$name — Screen',
  contentSize: const Size(1080, 2400),
  barHeight: 32,
  builder: (_) => Text(name),
);

void main() {
  late _FakeMenubarApi api;
  late FerretMenubar menubar;
  late FeatureWindowHost host;

  Future<void> start(WidgetTester tester) async {
    api = _FakeMenubarApi(tester.view.viewId);
    menubar = FerretMenubar(api: api);
    host = FeatureWindowHost(menubar: menubar);
    addTearDown(host.dispose);
    await host.start();
  }

  testWidgets('a window left over from before the app restarted is closed', (
    tester,
  ) async {
    await start(tester);

    expect(host.canOpen, isTrue);
    expect(host.openId, isNull);
    expect(api.closed, 1);
  }, skip: !Platform.isMacOS);

  testWidgets('a feature\'s window opens in its shape with its bar, with a '
      'view to draw in, and asking again only brings it forward', (
    tester,
  ) async {
    await start(tester);
    var changes = 0;
    host.addListener(() => changes++);

    expect(await host.open(_screenOf('pixel', 'Pixel 9')), isTrue);

    expect(api.opened, ['pixel: Pixel 9 — Screen, 1080 × 2400, bar 32']);
    expect(host.openId, 'pixel');
    expect(host.view?.viewId, tester.view.viewId);
    expect(changes, greaterThan(0));

    expect(await host.open(_screenOf('pixel', 'Pixel 9')), isTrue);
    expect(api.opened, hasLength(1));
    expect(api.focused, 1);

    await host.setContentSize(const Size(2400, 1080));
    expect(api.sizes, [const Size(2400, 1080)]);

    await host.startDrag();
    expect(api.dragged, 1);
  }, skip: !Platform.isMacOS);

  testWidgets('another device takes the window\'s place, and the first '
      'window\'s late goodbye changes nothing', (tester) async {
    await start(tester);
    await host.open(_screenOf('pixel', 'Pixel 9'));

    await host.open(_screenOf('tablet', 'Old tablet'));
    menubar.onPictureWindowClosed(999);
    await tester.pump();

    expect(host.openId, 'tablet');
    expect(host.window?.title, 'Old tablet — Screen');
  }, skip: !Platform.isMacOS);

  testWidgets('once the Mac opens no more windows, the one there stays as '
      'it is', (tester) async {
    await start(tester);
    await host.open(_screenOf('pixel', 'Pixel 9'));
    api.canMake = false;

    expect(await host.open(_screenOf('tablet', 'Old tablet')), isFalse);

    expect(host.openId, 'pixel');
    expect(host.view?.viewId, tester.view.viewId);
    expect(api.closed, 1, reason: 'only the one left from before start');
  }, skip: !Platform.isMacOS);

  testWidgets('a window the Mac turns down midway takes the one before with '
      'it: no window says it shows what is gone', (tester) async {
    await start(tester);
    await host.open(_screenOf('pixel', 'Pixel 9'));
    api.refuses = true;

    expect(await host.open(_screenOf('tablet', 'Old tablet')), isFalse);

    expect(host.openId, isNull);
    expect(host.window, isNull);
    expect(api.closed, 2);
  }, skip: !Platform.isMacOS);

  testWidgets('closing the window lets go of what it showed', (tester) async {
    await start(tester);
    await host.open(_screenOf('pixel', 'Pixel 9'));

    await host.close();
    menubar.onPictureWindowClosed(tester.view.viewId);
    await tester.pump();

    expect(api.closed, 2);
    expect(host.openId, isNull);
    expect(host.view, isNull);
  }, skip: !Platform.isMacOS);

  testWidgets('a window still opening when the host goes is closed, and '
      'its feature told so once', (tester) async {
    // Its own host: this test disposes it.
    api = _FakeMenubarApi(tester.view.viewId);
    menubar = FerretMenubar(api: api);
    host = FeatureWindowHost(menubar: menubar);
    await host.start();
    final gate = Completer<void>();
    api.alongsideGate = gate.future;
    var closed = 0;

    final opening = host.openAlongside(
      FeatureWindow(
        id: 'app',
        title: 'Gmail',
        contentSize: const Size(1200, 800),
        onClosed: () => closed++,
        builder: (_) => const Text('Gmail'),
      ),
    );
    host.dispose();
    gate.complete();

    expect(await opening, isFalse);
    expect(closed, 1);
    expect(api.alongsideClosed, ['app']);
  }, skip: !Platform.isMacOS);

  testWidgets('windows opened alongside stay open together, each with a '
      'view, and one closing leaves the others', (tester) async {
    await start(tester);
    FeatureWindow app(String id, String name) => FeatureWindow(
      id: id,
      title: name,
      contentSize: const Size(1200, 800),
      barHeight: 32,
      builder: (_) => Text(name),
    );

    expect(await host.openAlongside(app('gmail', 'Gmail')), isTrue);
    expect(await host.openAlongside(app('maps', 'Maps')), isTrue);
    expect(await host.openAlongside(app('gmail', 'Gmail')), isTrue);

    expect(api.alongside, [
      'gmail: Gmail, 1200 × 800, at least 360 × 360, bar 32',
      'maps: Maps, 1200 × 800, at least 360 × 360, bar 32',
    ]);
    expect(api.alongsideFocused, ['gmail']);
    expect(host.isOpenAlongside('gmail'), isTrue);
    expect(host.alongside, hasLength(2));
    expect(host.openId, isNull);

    await host.closeAlongside('maps');
    expect(api.alongsideClosed, ['maps']);
    menubar.onAlongsideWindowClosed('maps', tester.view.viewId);
    await tester.pump();

    expect(host.isOpenAlongside('maps'), isFalse);
    expect(host.isOpenAlongside('gmail'), isTrue);
  }, skip: !Platform.isMacOS);

  testWidgets('a window closed on the Mac tells its feature once, before '
      'anything showed in it, and a late goodbye from an older one is '
      'ignored', (tester) async {
    await start(tester);
    expect(api.closedAll, 1, reason: 'windows from before a restart go');
    var closed = 0;
    FeatureWindow app() => FeatureWindow(
      id: 'gmail',
      title: 'Gmail',
      contentSize: const Size(1200, 800),
      builder: (_) => const Text('Gmail'),
      onClosed: () => closed++,
    );

    await host.openAlongside(app());
    menubar.onAlongsideWindowClosed('gmail', tester.view.viewId + 1);
    await tester.pump();
    expect(closed, 0);
    expect(host.isOpenAlongside('gmail'), isTrue);

    menubar.onAlongsideWindowClosed('gmail', tester.view.viewId);
    menubar.onAlongsideWindowClosed('gmail', tester.view.viewId);
    await tester.pump();
    expect(closed, 1);
    expect(host.isOpenAlongside('gmail'), isFalse);
  }, skip: !Platform.isMacOS);

  testWidgets('a Mac\'s window says when it fills its screen, from Ferret '
      'or from the Mac itself, and forgets it once closed', (tester) async {
    await start(tester);
    await host.openAlongside(
      FeatureWindow(
        id: 'desktop',
        title: 'Pixel 9 — Desktop',
        contentSize: const Size(1200, 800),
        barHeight: 32,
        builder: (_) => const Text('Desktop'),
      ),
    );
    var heard = 0;
    host.addListener(() => heard++);
    expect(host.isAlongsideFullScreen('desktop'), isFalse);
    expect(host.isAlongsideFullScreen('maps'), isNull);

    await host.setAlongsideFullScreen('desktop', fullScreen: true);
    expect(api.fullScreenAsked, ['desktop: true']);
    expect(
      host.isAlongsideFullScreen('desktop'),
      isFalse,
      reason: 'not until the Mac is done',
    );

    menubar.onAlongsideFullScreenChanged('desktop', true);
    await tester.pump();
    expect(host.isAlongsideFullScreen('desktop'), isTrue);
    expect(heard, 1);

    // The green button, without Ferret asking.
    menubar.onAlongsideFullScreenChanged('desktop', false);
    await tester.pump();
    expect(host.isAlongsideFullScreen('desktop'), isFalse);
    expect(heard, 2);

    menubar.onAlongsideFullScreenChanged('desktop', true);
    menubar.onAlongsideWindowClosed('desktop', tester.view.viewId);
    await tester.pump();
    expect(host.isAlongsideFullScreen('desktop'), isNull);
  }, skip: !Platform.isMacOS);

  testWidgets('files are asked for on the window, and only while it is '
      'open', (tester) async {
    await start(tester);
    expect(await host.pickFiles(), isNull);

    await host.open(_screenOf('pixel', 'Pixel 9'));

    expect(await host.pickFiles(), ['/Users/me/report.pdf']);
    expect(api.picks, 1);
  }, skip: !Platform.isMacOS);

  group('on Windows and Linux, Flutter opens the window', () {
    late _FakeEngineWindows engine;

    late MemorySettingsStore settings;

    void startEngine(WidgetTester tester) {
      engine = _FakeEngineWindows(tester.view);
      settings = MemorySettingsStore();
      host = FeatureWindowHost(
        menubar: FerretMenubar(api: _FakeMenubarApi(tester.view.viewId)),
        engineWindows: engine,
        settings: settings,
      );
      addTearDown(host.dispose);
    }

    testWidgets('the window keeps the phone\'s shape as it is resized, '
        'and turns its shape with the phone', (tester) async {
      startEngine(tester);

      await host.open(_screenOf('pixel', 'Pixel 9'));
      final window = engine.opened.single;
      expect(window.ratio, closeTo(1080 / 2400, 0.001));
      expect(window.barHeight, 32);

      await host.setContentSize(const Size(2400, 1080));
      expect(window.ratio, closeTo(2400 / 1080, 0.001));
    });

    testWidgets('each phone\'s window opens where it was closed, as big '
        'as it was', (tester) async {
      startEngine(tester);
      await host.open(_screenOf('pixel', 'Pixel 9'));
      engine.opened.single
        ..size = const Size(207, 492)
        ..position = const Offset(640, 120)
        ..closeByHand();
      expect(host.openId, isNull);

      await host.open(_screenOf('pixel', 'Pixel 9'));

      final again = engine.opened.last;
      expect(again.size, const Size(207, 492));
      expect(again.position, const Offset(640, 120));

      // Another phone opens at its own first size, not this one's.
      await host.open(_screenOf('galaxy', 'Galaxy'));
      expect(engine.opened.last.size, isNot(const Size(207, 492)));
    });

    testWidgets('an app\'s window stays above other apps\' windows, and '
        'goes back among them', (tester) async {
      startEngine(tester);
      await host.openAlongside(
        FeatureWindow(
          id: 'chrome',
          title: 'Chrome',
          contentSize: const Size(800, 600),
          builder: (_) => const SizedBox.shrink(),
        ),
      );
      final window = engine.opened.single;

      await host.setAlongsideOnTop('chrome', onTop: true);
      expect(window.onTop, isTrue);

      await host.setAlongsideOnTop('chrome', onTop: false);
      expect(window.onTop, isFalse);

      expect(host.canKeepOnTop, isTrue);
      engine.canKeepOnTop = false;
      expect(host.canKeepOnTop, isFalse);
    });

    testWidgets('a phone\'s screen opens in its shape with its bar, and is '
        'drawn with the windows alongside', (tester) async {
      startEngine(tester);
      expect(host.canOpen, isTrue);

      expect(await host.open(_screenOf('pixel', 'Pixel 9')), isTrue);

      final window = engine.opened.single;
      expect(window.title, 'Pixel 9 — Screen');
      final picture = Size(window.size.width, window.size.height - 32);
      expect(picture.width / picture.height, closeTo(1080 / 2400, 0.01));
      expect(host.openId, 'pixel');
      expect(host.alongside.single.window.id, 'pixel');
      expect(
        host.alongside.single.shown,
        same(window.shown),
        reason: 'what is drawn in it hears when it is minimized',
      );

      expect(await host.open(_screenOf('pixel', 'Pixel 9')), isTrue);
      expect(engine.opened, hasLength(1));
      expect(window.activated, 1);
    });

    testWidgets('another phone takes the window\'s place, and the first '
        'hears once that it closed', (tester) async {
      startEngine(tester);
      var closed = 0;
      await host.open(
        FeatureWindow(
          id: 'pixel',
          title: 'Pixel 9 — Screen',
          contentSize: const Size(1080, 2400),
          barHeight: 32,
          onClosed: () => closed++,
          builder: (_) => const SizedBox.shrink(),
        ),
      );

      await host.open(_screenOf('galaxy', 'Galaxy'));

      expect(closed, 1);
      expect(engine.opened.first.isOpen, isFalse);
      expect(host.openId, 'galaxy');
      expect(host.alongside.map((open) => open.window.id), ['galaxy']);
    });

    testWidgets('a phone turned turns its window, which keeps its long '
        'side, and full screen and closing go to the window', (tester) async {
      startEngine(tester);
      var closed = 0;
      await host.open(
        FeatureWindow(
          id: 'pixel',
          title: 'Pixel 9 — Screen',
          contentSize: const Size(1080, 2400),
          barHeight: 32,
          onClosed: () => closed++,
          builder: (_) => const SizedBox.shrink(),
        ),
      );
      final window = engine.opened.single..size = const Size(360, 832);

      await host.setContentSize(const Size(2400, 1080));
      expect(window.size, const Size(800, 392));

      await host.setFullScreen(true);
      expect(await host.isFullScreen(), isTrue);

      await host.close();
      expect(window.isOpen, isFalse);
      expect(closed, 1);
      expect(host.openId, isNull);
      expect(host.alongside, isEmpty);
    });
  });

  test('a picture\'s window first shows it whole, at most most of the '
      'screen, never bigger than it is', () {
    expect(
      FeatureWindowHost.firstPictureSize(
        const Size(1080, 2400),
        screen: const Size(1920, 1080),
      ),
      const Size(413, 918),
    );
    expect(
      FeatureWindowHost.firstPictureSize(
        const Size(640, 360),
        screen: const Size(1920, 1080),
      ),
      const Size(640, 360),
    );
  });
}
