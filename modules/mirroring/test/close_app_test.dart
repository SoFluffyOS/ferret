import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fake_app_route.dart';
import 'helpers/fakes.dart';

const _chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
const _maps = PhoneApp(packageName: 'com.google.maps', label: 'Maps');
const _mapsOnPhone = PhoneTask(
  taskId: 12,
  packageName: 'com.google.maps',
  displayId: 0,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeAppRoute cable;
  late MirroringFeature feature;
  late DesktopViewModel viewModel;
  late PhoneDesktop desktop;
  late List<String> asked;
  late CloseAppAnswer answer;
  late bool forceStopAnswer;

  Future<void> settle() async {
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  setUp(() async {
    cable = FakeAppRoute()
      ..phoneApps = const [_maps, _chrome]
      ..openTasks = const [_mapsOnPhone];
    feature = MirroringFeature(
      decoder: FakeDecoder.new,
      codecs: const [.h264],
      canShare: false,
      canView: true,
      routes: [cable],
    );
    await feature.start(
      await FakeHost.create(
        settings: {MirroringSettings.lookForCableKey: true},
      ),
    );
    cable.find([cable.target('ABC123', 'Pixel 9')]);
    await settle();
    viewModel = DesktopViewModel(feature, taskPoll: const Duration(hours: 1));
    asked = [];
    answer = .close;
    forceStopAnswer = true;
    desktop =
        PhoneDesktop(
            viewModel,
            deviceId: 'ABC123',
            deviceName: 'Pixel 9',
            buildWindow: (id, session, close, again) =>
                SizedBox(key: ValueKey(id)),
            buildSettings: () => const SizedBox.shrink(),
            saveDelay: Duration.zero,
          )
          ..askToClose = (app, {windowId}) async {
            asked.add('close ${app.label} over $windowId');
            return answer;
          }
          ..askToForceStop = (app) async {
            asked.add('force stop ${app.label}');
            return forceStopAnswer;
          };
    await desktop.start();
  });

  tearDown(() async {
    desktop.dispose();
    viewModel.dispose();
    await feature.stop();
  });

  final chromeId = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

  Future<DesktopWindow> openChrome() async {
    final id = desktop.controller.open(PhoneDesktop.appIdOf(_chrome));
    await settle();
    final window = switch (id) {
      final id? => desktop.controller.getWindow(id),
      null => null,
    };
    final session = viewModel.sessionFor(chromeId);
    if (window == null || session == null) {
      fail('Chrome got no window');
    }

    await session.start(width: 1280, height: 800, dpi: 160);
    return window;
  }

  group('closing an app\'s window', () {
    test('asks first, then closes the app on the phone once its display '
        'is gone', () async {
      final window = await openChrome();

      desktop.controller.requestClose(window.id);
      await settle();

      expect(asked, ['close Chrome over $chromeId']);
      expect(desktop.controller.getWindow(window.id), isNull);
      expect(cable.closed, ['close com.android.chrome after 1 stops']);
      expect(viewModel.sessionFor(chromeId), isNull);
    });

    test('Cancel keeps the window and the app', () async {
      answer = .keep;
      final window = await openChrome();

      desktop.controller.requestClose(window.id);
      await settle();

      expect(asked, hasLength(1));
      expect(desktop.controller.getWindow(window.id), isNotNull);
      expect(cable.closed, isEmpty);
      expect(cable.appFeeds.single.stops, 0);
    });

    test('Don\'t ask again closes this one and the next ones without '
        'asking, and is kept', () async {
      answer = .closeAndStopAsking;
      var window = await openChrome();

      desktop.controller.requestClose(window.id);
      await settle();
      expect(feature.settings.desktopAskBeforeClosing, isFalse);
      expect(viewModel.askBeforeClosing, isFalse);

      window = await openChrome();
      desktop.controller.requestClose(window.id);
      await settle();

      expect(asked, hasLength(1));
      expect(cable.closed, hasLength(2));
      expect(desktop.controller.getWindow(window.id), isNull);
    });

    test('with asking off in Settings, it closes at once', () async {
      await viewModel.setAskBeforeClosing(false);
      final window = await openChrome();

      desktop.controller.requestClose(window.id);
      await settle();

      expect(asked, isEmpty);
      expect(cable.closed, ['close com.android.chrome after 1 stops']);
    });

    test('asked twice, it asks once', () async {
      final window = await openChrome();

      desktop.controller
        ..requestClose(window.id)
        ..requestClose(window.id);
      await settle();

      expect(asked, hasLength(1));
      expect(cable.closed, hasLength(1));
    });

    test('Move to the phone hands the app back without closing it', () async {
      await openChrome();

      await viewModel.moveToPhone(chromeId);
      await settle();

      expect(asked, isEmpty);
      expect(cable.closed, isEmpty);
      expect(cable.shownOnPhone.single.$1, 'com.android.chrome');
    });

    test('an app that went to the phone while asked stays open', () async {
      final window = await openChrome();

      desktop.controller.requestClose(window.id);
      await viewModel.moveToPhone(chromeId);
      await settle();

      expect(cable.closed, isEmpty);
    });

    test('closing the whole desktop hands every app back', () async {
      await openChrome();

      desktop.dispose();
      await settle();
      desktop = PhoneDesktop(
        viewModel,
        deviceId: 'ABC123',
        deviceName: 'Pixel 9',
        buildWindow: (id, session, close, again) => const SizedBox.shrink(),
        buildSettings: () => const SizedBox.shrink(),
      );

      expect(asked, isEmpty);
      expect(cable.closed, isEmpty);
      expect(cable.appFeeds.single.stops, greaterThan(0));
    });

    test('a window whose app ended closes without asking', () async {
      final window = await openChrome();
      cable.appFeeds.single.emit(const FeedEnded(.failed));
      await settle();

      desktop.controller.requestClose(window.id);
      await settle();

      expect(asked, isEmpty);
      expect(cable.closed, isEmpty);
      expect(desktop.controller.getWindow(window.id), isNull);
    });
  });

  group('apps open on the phone', () {
    test('close after asking, then leave the list', () async {
      await desktop.closeOnPhone(_maps, _mapsOnPhone);
      await settle();

      expect(asked, ['close Maps over null']);
      expect(cable.closed, ['task 12']);
      final state = desktop.launcher.state;
      if (state is! DesktopReady) {
        fail('The desktop should be ready');
      }
      expect(state.onPhone, isEmpty);
    });

    test('stay open when the person cancels', () async {
      answer = .keep;

      await desktop.closeOnPhone(_maps, _mapsOnPhone);

      expect(cable.closed, isEmpty);
    });

    test('close without asking once asking is off', () async {
      await viewModel.setAskBeforeClosing(false);

      await desktop.closeOnPhone(_maps, _mapsOnPhone);

      expect(asked, isEmpty);
      expect(cable.closed, ['task 12']);
    });

    test('force stop always asks, even with asking off', () async {
      await viewModel.setAskBeforeClosing(false);

      await desktop.forceStop(_maps);
      forceStopAnswer = false;
      await desktop.forceStop(_maps);

      expect(asked, ['force stop Maps', 'force stop Maps']);
      expect(cable.closed, ['force-stop com.google.maps']);
    });

    test('the cable can close them', () {
      expect(desktop.launcher.canCloseOnPhone, isTrue);
    });
  });
}
