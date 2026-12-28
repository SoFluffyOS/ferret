import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';
import 'helpers/test_app.dart';

/// An app's own display: remembers its sizes and densities.
class _Display extends FakeControl implements DisplayResizing {
  final List<(int, int)> sizes = [];

  @override
  void resizeDisplay(int width, int height) => sizes.add((width, height));
}

class _DensityFeed extends FakeFeed implements DisplayDensity {
  _DensityFeed(super.target, {super.control});

  final List<int> densities = [];

  @override
  void setDisplayDensity(int dpi) => densities.add(dpi);
}

class _OneApp implements AppDisplayRoute {
  final display = _Display();
  late _DensityFeed feed;
  AppDisplayOptions? options;

  @override
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target) async =>
      const AppDisplaySupported();

  @override
  Future<List<PhoneApp>> apps(MirrorTarget target) async => const [];

  @override
  Future<List<PhoneTask>> tasks(MirrorTarget target) async => const [];

  @override
  Future<Set<String>> launcherPackages(MirrorTarget target) async => const {};

  @override
  Future<bool> isLocked(MirrorTarget target) async => false;

  @override
  Future<bool> showOnPhone(MirrorTarget target, String packageName) async =>
      true;

  @override
  Future<MirrorFeed> openApp(
    MirrorTarget target,
    AppDisplayOptions options,
  ) async {
    this.options = options;
    return feed = _DensityFeed(target, control: display);
  }
}

/// Where its box was painted, in the view.
class _Probe extends LeafRenderObjectWidget {
  const _Probe(this.painted);

  final List<Offset> painted;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderProbe(painted);
}

class _RenderProbe extends RenderBox {
  _RenderProbe(this.painted);

  final List<Offset> painted;

  @override
  void performLayout() => size = constraints.biggest;

  @override
  void paint(PaintingContext context, Offset offset) => painted.add(offset);
}

void main() {
  testWidgets('a window moved to a screen with another pixel ratio keeps '
      'the app as many dp wide as the window is points', (tester) async {
    final route = _OneApp();
    final session = AppWindowSession(
      app: const PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      show: const OpenApp('com.android.chrome'),
      target: const MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9'),
      route: route,
      createDecoder: FakeDecoder.new,
      codecs: const [.h264],
      writeClipboard: (_) async {},
      readClipboard: () async => null,
      screenshots: ScreenshotStore(
        downloads: '/Users/me/Downloads',
        run: (_, _) async {},
      ),
    );
    addTearDown(session.dispose);

    final ratio = ValueNotifier<double>(2);
    addTearDown(ratio.dispose);
    final window = testApp(
      ValueListenableBuilder<double>(
        valueListenable: ratio,
        builder: (context, ratio, _) => MediaQuery(
          data: MediaQuery.of(context).copyWith(devicePixelRatio: ratio),
          child: Align(
            alignment: .topLeft,
            child: SizedBox(
              width: 600,
              height: 400,
              child: AppWindowPage(
                session: session,
                scale: DesktopScale.normal,
                hasBar: false,
                onClose: () {},
              ),
            ),
          ),
        ),
      ),
      scroll: false,
    );

    // A Retina screen: 600 points are 1200 pixels, at 320 dpi.
    await tester.pumpWidget(window);
    await tester.pump();
    expect(route.options?.width, 1200);
    expect(route.options?.dpi, 320);

    // The same window on a 1× screen: 600 pixels, at 160 dpi.
    ratio.value = 1;
    await tester.pump();
    await tester.pump(session.resizeDelay);
    expect(route.feed.densities, [160]);
    expect(route.display.sizes.last.$1, 600);

    // Resized on the same screen, the density stays.
    await tester.pump();
    expect(route.feed.densities, [160]);
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('an app moved to another window takes that window\'s size', (
    tester,
  ) async {
    final route = _OneApp();
    final session = AppWindowSession(
      app: const PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      show: const OpenApp('com.android.chrome'),
      target: const MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9'),
      route: route,
      createDecoder: FakeDecoder.new,
      codecs: const [.h264],
      writeClipboard: (_) async {},
      readClipboard: () async => null,
      screenshots: ScreenshotStore(
        downloads: '/Users/me/Downloads',
        run: (_, _) async {},
      ),
    );
    addTearDown(session.dispose);

    Widget windowOf(String id, Size size) => KeyedSubtree(
      key: ValueKey(id),
      child: testApp(
        MediaQuery(
          data: const MediaQueryData(devicePixelRatio: 1),
          child: Align(
            alignment: .topLeft,
            child: SizedBox.fromSize(
              size: size,
              child: AppWindowPage(
                session: session,
                scale: DesktopScale.normal,
                hasBar: false,
                onClose: () {},
              ),
            ),
          ),
        ),
        scroll: false,
      ),
    );

    await tester.pumpWidget(windowOf('desktop', const Size(300, 200)));
    await tester.pump();
    expect(route.options?.width, 300);

    await tester.pumpWidget(windowOf('own', const Size(600, 400)));
    await tester.pump(session.resizeDelay);

    expect(route.display.sizes, [(600, 400)]);
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('a phone that can\'t send one more app says so in the app\'s '
      'window', (tester) async {
    var again = 0;
    final route = _OneApp();
    final session = AppWindowSession(
      app: const PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      show: const OpenApp('com.android.chrome'),
      target: const MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9'),
      route: route,
      createDecoder: FakeDecoder.new,
      codecs: const [.h264],
      writeClipboard: (_) async {},
      readClipboard: () async => null,
      screenshots: ScreenshotStore(
        downloads: '/Users/me/Downloads',
        run: (_, _) async {},
      ),
    );
    addTearDown(session.dispose);
    await tester.pumpWidget(
      testApp(
        SizedBox(
          width: 600,
          height: 400,
          child: AppWindowPage(
            session: session,
            scale: DesktopScale.normal,
            hasBar: false,
            onClose: () {},
            onOpenAgain: () => again++,
          ),
        ),
        scroll: false,
      ),
    );
    await tester.pump();

    route.feed.emit(const FeedEnded(.busy));
    await tester.pump();

    expect(find.text('Pixel 9 can\'t send more apps at once'), findsOne);
    expect(find.text('Close one of its windows to open Chrome.'), findsOne);
    await tester.tap(find.text('Try again'));
    expect(again, 1, reason: 'once another window closed, it opens here');
    await tester.pump(const Duration(seconds: 11));
  });

  for (final (end, title) in [
    (FeedEnd.lostConnection, 'Pixel 9 isn\'t connected anymore'),
    (FeedEnd.failed, 'Pixel 9 couldn\'t send Chrome'),
  ]) {
    for (final canOpenAgain in [true, false]) {
      testWidgets('an app that ended with $end opens again in its window, '
          'or closes (in the desktop: $canOpenAgain)', (tester) async {
        final route = _OneApp();
        final session = AppWindowSession(
          app: const PhoneApp(
            packageName: 'com.android.chrome',
            label: 'Chrome',
          ),
          show: const OpenApp('com.android.chrome'),
          target: const MirrorTarget(
            routeId: 'adb',
            id: 'ABC123',
            name: 'Pixel 9',
          ),
          route: route,
          createDecoder: FakeDecoder.new,
          codecs: const [.h264],
          writeClipboard: (_) async {},
          readClipboard: () async => null,
          screenshots: ScreenshotStore(
            downloads: '/Users/me/Downloads',
            run: (_, _) async {},
          ),
        );
        addTearDown(session.dispose);
        var again = 0;
        var closed = 0;
        Widget window({required bool canOpenAgain}) => testApp(
          SizedBox(
            width: 600,
            height: 400,
            child: AppWindowPage(
              session: session,
              scale: DesktopScale.normal,
              hasBar: false,
              onClose: () => closed++,
              onOpenAgain: switch (canOpenAgain) {
                true => () => again++,
                false => null,
              },
            ),
          ),
          scroll: false,
        );
        await tester.pumpWidget(window(canOpenAgain: canOpenAgain));
        await tester.pump();

        route.feed.emit(FeedEnded(end));
        await tester.pump();

        expect(find.text(title), findsOne);
        if (canOpenAgain) {
          await tester.tap(find.text('Try again'));
          expect(again, 1);
        }
        // Outside the desktop, only Close.
        expect(
          find.text('Try again'),
          switch (canOpenAgain) {
            true => findsOne,
            false => findsNothing,
          },
        );
        await tester.tap(find.text('Close'));
        expect(closed, 1);
        await tester.pump(const Duration(seconds: 11));
      });
    }
  }

  testWidgets('an app comes back a few pixels smaller than its window and '
      'is drawn one pixel for one, not stretched', (tester) async {
    final route = _OneApp();
    final session = AppWindowSession(
      app: const PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      show: const OpenApp('com.android.chrome'),
      target: const MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9'),
      route: route,
      createDecoder: FakeDecoder.new,
      codecs: const [.h264],
      writeClipboard: (_) async {},
      readClipboard: () async => null,
      screenshots: ScreenshotStore(
        downloads: '/Users/me/Downloads',
        run: (_, _) async {},
      ),
    );
    addTearDown(session.dispose);

    await tester.pumpWidget(
      testApp(
        MediaQuery(
          data: const MediaQueryData(devicePixelRatio: 1),
          child: Align(
            alignment: .topLeft,
            child: SizedBox(
              width: 605,
              height: 403,
              child: AppWindowPage(
                session: session,
                scale: DesktopScale.normal,
                hasBar: false,
                onClose: () {},
              ),
            ),
          ),
        ),
        scroll: false,
      ),
    );
    await tester.pump();
    expect((route.options?.width, route.options?.height), (605, 403));

    // The phone's encoder wants sizes it can divide by 8.
    route.feed.play(width: 600, height: 400);
    await tester.pump();
    await tester.pump();

    expect(tester.getSize(find.byType(Texture)), const Size(600, 400));
    expect(tester.getSize(find.byType(MirrorInput)), const Size(600, 400));
    expect(tester.getCenter(find.byType(Texture)), const Offset(302.5, 201.5));
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('a picture half a pixel off is painted on whole pixels', (
    tester,
  ) async {
    final painted = <Offset>[];

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(devicePixelRatio: 2),
        child: Align(
          alignment: .topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 10.3, top: 4.2),
            child: SizedBox(
              width: 40,
              height: 30,
              child: PixelSnap(child: _Probe(painted)),
            ),
          ),
        ),
      ),
    );

    // 10.3 and 4.2 points are 20.6 and 8.4 pixels: 21 and 8.
    expect(painted.last, const Offset(10.5, 4));
  });
}
