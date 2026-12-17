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
}
