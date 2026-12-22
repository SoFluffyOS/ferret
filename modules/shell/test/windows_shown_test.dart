import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

class _Alongside extends FeatureWindowHost {
  _Alongside() : super(menubar: FerretMenubar(supported: false));

  final List<AlongsideView> views = [];

  @override
  List<AlongsideView> get alongside => views;

  void changed() => notifyListeners();
}

void main() {
  const channel = MethodChannel(DesktopWindow.channelName);
  const codec = StandardMethodCodec();

  Future<void> fromRunner(
    WidgetTester tester,
    String method,
    bool value,
  ) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      DesktopWindow.channelName,
      codec.encodeMethodCall(MethodCall(method, {'value': value})),
      (_) {},
    );
    await tester.pump();
  }

  testWidgets('Ferret is hidden once its window, the popover and every phone '
      'window are', (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (call) async => switch (call.method) {
        'window.isVisible' => true,
        _ => null,
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final desktop = DesktopWindow.withChannel(channel);
    final popover = TrayPopover(
      windows: EngineWindows.test(),
      desktop: desktop,
    );
    final windows = _Alongside();
    final shown = WindowsShown(
      desktop: desktop,
      featureWindows: windows,
      popover: popover,
    );
    addTearDown(() {
      shown.dispose();
      popover.dispose();
      windows.dispose();
    });
    final heard = <bool>[];
    shown.changes.listen(heard.add);

    await popover.start();
    await shown.start();
    await tester.pump();
    expect(heard, [true]);

    await fromRunner(tester, 'popover.visible', true);
    await fromRunner(tester, 'window.visible', false);
    expect(heard, [true]);

    await fromRunner(tester, 'popover.visible', false);
    expect(heard, [true, false]);

    final screen = ValueNotifier(true);
    addTearDown(screen.dispose);
    windows
      ..views.add((
        window: FeatureWindow(
          id: 'pixel',
          title: 'Pixel 9',
          contentSize: const Size(1080, 2400),
          builder: (_) => const SizedBox.shrink(),
        ),
        view: tester.view,
        shown: screen,
      ))
      ..changed();
    await tester.pump();
    expect(heard, [true, false, true]);

    screen.value = false;
    await tester.pump();
    expect(heard, [true, false, true, false]);
  });
}
