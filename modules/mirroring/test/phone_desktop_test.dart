import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show kSecondaryButton;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/protocol.dart';
import 'package:provider/provider.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart' show FluffyTheme, MenuButton;

import 'helpers/fake_app_route.dart';
import 'helpers/fake_phone_media.dart';
import 'helpers/fake_phone_notifications.dart';
import 'helpers/fakes.dart';
import 'helpers/test_app.dart';

const _chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
const _maps = PhoneApp(packageName: 'com.google.maps', label: 'Maps');
const _gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeAppRoute cable;
  late MirroringFeature feature;
  late DesktopViewModel viewModel;
  late List<String> ownWindows;
  late Map<String, AppWindowSession> shown;
  late Map<String, VoidCallback> openAgain;
  late PhoneDesktop desktop;
  var disposed = false;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() async {
    cable = FakeAppRoute()..phoneApps = const [_maps, _chrome];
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
    ownWindows = [];
    shown = {};
    openAgain = {};
    viewModel = DesktopViewModel(feature, taskPoll: const Duration(hours: 1))
      ..openWindow = (id, session) async {
        ownWindows.add(id);
        return true;
      };
    desktop = PhoneDesktop(
      viewModel,
      deviceId: 'ABC123',
      deviceName: 'Pixel 9',
      buildWindow: (id, session, close, again) {
        shown[id] = session;
        openAgain[id] = again;
        return SizedBox(key: ValueKey(id));
      },
      buildSettings: () => const SizedBox(key: ValueKey('settings')),
      saveDelay: Duration.zero,
    );
    disposed = false;
    await desktop.start();
  });

  tearDown(() async {
    if (!disposed) {
      desktop.dispose();
    }

    viewModel.dispose();
    await feature.stop();
  });

  void close() {
    desktop.dispose();
    disposed = true;
  }

  final chromeId = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

  /// Opens [app] from the desktop's dock or launcher, and waits for its
  /// window.
  Future<DesktopWindow> openFromDock(PhoneApp app) async {
    final id = desktop.controller.open(PhoneDesktop.appIdOf(app));
    for (var i = 0; i < 10; i++) {
      await settle();
    }

    final window = switch (id) {
      final id? => desktop.controller.getWindow(id),
      null => null,
    };
    if (window == null) {
      fail('${app.label} got no window');
    }

    return window;
  }

  test('the dock and the launcher list the phone\'s apps, its favourites '
      'pinned', () async {
    await desktop.launcher.setFavourite(_maps, favourite: true);

    final apps = desktop.applications.where(
      (app) => app.id != PhoneDesktop.settingsId,
    );
    expect(apps.map((app) => app.title), ['Chrome', 'Maps']);
    expect(apps.map((app) => app.pinnedByDefault), [false, true]);
    expect(desktop.appOf(PhoneDesktop.appIdOf(_maps)), _maps);
  });

  test('the dock also holds the apps opened here lately and those open on '
      'the phone, as they were when the desktop opened', () async {
    await openFromDock(_chrome);
    cable
      ..phoneApps = const [_maps, _chrome, _gmail]
      ..openTasks = const [
        PhoneTask(taskId: 12, packageName: 'com.google.maps', displayId: 0),
      ];
    final second = PhoneDesktop(
      viewModel,
      deviceId: 'ABC123',
      deviceName: 'Pixel 9',
      buildWindow: (id, session, close, openAgain) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
    );
    await second.start();

    Map<String, bool> pins() => {
      for (final app in second.applications) app.title: app.pinnedByDefault,
    };
    expect(pins(), {
      'Chrome': true,
      'Gmail': false,
      'Maps': true,
      'Desktop settings': false,
    });

    cable.openTasks = const [
      PhoneTask(taskId: 40, packageName: 'com.google.gmail', displayId: 0),
    ];
    await second.launcher.refresh();
    expect(pins(), {
      'Chrome': true,
      'Gmail': false,
      'Maps': true,
      'Desktop settings': false,
    });
    second.dispose();
  });

  test('an app opens in a window of the desktop, never one of its own, and '
      'is recent', () async {
    final window = await openFromDock(_chrome);

    expect(window.surface, isNotNull);
    expect(window.failure, isNull);
    expect(ownWindows, isEmpty);
    expect(shown.keys, [chromeId]);
    expect(desktop.launcher.isOpen(_chrome), isTrue);
    expect(desktop.launcher.recent, [_chrome]);
  });

  test('an app opened again brings its one window forward', () async {
    final first = await openFromDock(_chrome);
    await openFromDock(_maps);
    expect(desktop.controller.active?.app.id, PhoneDesktop.appIdOf(_maps));

    await desktop.launcher.open(_chrome);
    await settle();

    expect(desktop.controller.windows, hasLength(2));
    expect(desktop.controller.active?.id, first.id);
    expect(shown, hasLength(2));
  });

  test('an app opened from elsewhere, such as Ferret\'s own launcher, gets '
      'a window of the desktop', () async {
    await desktop.launcher.open(_maps);
    for (var i = 0; i < 10; i++) {
      await settle();
    }

    final window = desktop.controller.windows.single;
    expect(window.app.id, PhoneDesktop.appIdOf(_maps));
    expect(window.surface, isNotNull);
    expect(ownWindows, isEmpty);
  });

  test('a window that can\'t be seen decodes nothing, and decodes again '
      'when seen', () async {
    final window = await openFromDock(_chrome);
    final session = shown[chromeId];
    expect(session?.hidden, isFalse);

    desktop.controller.minimize(window.id);
    expect(session?.hidden, isTrue);

    desktop.controller.activate(window.id);
    expect(session?.hidden, isFalse);

    desktop.controller.setSurfaceActivity(visible: false, focused: false);
    expect(session?.hidden, isTrue, reason: 'the whole desktop is hidden');
  });

  test('Try again opens the app again in the same window, with a new '
      'display', () async {
    final window = await openFromDock(_chrome);
    final first = shown[chromeId];
    final again = openAgain[chromeId];
    if (again == null) {
      fail('The window was given no way to open again');
    }

    again();
    for (var i = 0; i < 10; i++) {
      await settle();
    }

    expect(desktop.controller.windows.single.id, window.id);
    expect(shown[chromeId], isNot(same(first)));
    expect(desktop.controller.getWindow(window.id)?.surface, isNotNull);
  });

  test('closing a window gives its app back to the phone', () async {
    final window = await openFromDock(_chrome);

    desktop.controller.close(window.id);
    await settle();

    expect(desktop.launcher.isOpen(_chrome), isFalse);
    expect(viewModel.sessionFor(chromeId), isNull);
  });

  test('when the desktop closes, every app goes back to the phone, and apps '
      'open in windows of their own again', () async {
    await openFromDock(_chrome);
    final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
    await launcher.refresh();

    close();
    await settle();

    expect(viewModel.isOpen('ABC123', _chrome), isFalse);
    expect(viewModel.sessionFor(chromeId), isNull);

    await launcher.open(_maps);
    expect(ownWindows, [
      DesktopViewModel.windowId('ABC123', 'com.google.maps'),
    ]);
    launcher.dispose();
  });

  test('another phone\'s apps never open on this desktop', () async {
    cable.find([
      cable.target('ABC123', 'Pixel 9'),
      cable.target('XYZ789', 'Pixel 7'),
    ]);
    await settle();
    final other = viewModel.launcherFor('XYZ789', 'Pixel 7');
    await other.refresh();

    await other.open(_chrome);

    expect(desktop.controller.windows, isEmpty);
    expect(ownWindows, [
      DesktopViewModel.windowId('XYZ789', 'com.android.chrome'),
    ]);
    other.dispose();
  });

  test('an app the phone has no room for gets a window that says why, '
      'and tries again from there', () async {
    cable.phoneApps = const [_maps, _chrome, _gmail];
    await desktop.launcher.refresh();
    final chrome = await openFromDock(_chrome);
    await shown[chromeId]?.start(width: 2400, height: 1600, dpi: 320);
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await openFromDock(_maps);
    final mapsId = DesktopViewModel.windowId('ABC123', 'com.google.maps');
    await shown[mapsId]?.start(width: 2400, height: 1600, dpi: 320);
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();

    final gmail = await openFromDock(_gmail);

    expect(gmail.failure, isA<PhoneFull>());
    final full = gmail.failure;
    if (full is! PhoneFull) {
      fail('Gmail should be turned away');
    }
    expect(full.title, 'Pixel 9 can\'t send more apps at once');
    expect(full.detail, 'Close one of its windows to open Gmail.');
    expect(chrome.failure, isNull);
  });

  PhoneDesktop reopen() => PhoneDesktop(
    viewModel,
    deviceId: 'ABC123',
    deviceName: 'Pixel 9',
    buildWindow: (id, session, close, openAgain) {
      shown[id] = session;
      return SizedBox(key: ValueKey(id));
    },
    buildSettings: () => const SizedBox(key: ValueKey('settings')),
    saveDelay: Duration.zero,
  );

  test('an app moves out of the desktop into a window of its own and back, '
      'without starting again', () async {
    viewModel.closeWindow = (id) async {
      ownWindows.remove(id);
      await viewModel.windowClosed(id);
    };
    await openFromDock(_chrome);
    final session = shown[chromeId];
    await session?.start(width: 2400, height: 1600, dpi: 320);
    expect(viewModel.isInDesktop(chromeId), isTrue);
    expect(viewModel.canOpenOwnWindow(chromeId), isTrue);
    expect(viewModel.canMoveToDesktop(chromeId), isFalse);

    expect(await viewModel.moveWindow(chromeId, toDesktop: false), isTrue);
    for (var i = 0; i < 10; i++) {
      await settle();
    }
    expect(ownWindows, [chromeId]);
    expect(desktop.controller.windows, isEmpty);
    expect(viewModel.sessionFor(chromeId), same(session));
    expect(viewModel.canMoveToDesktop(chromeId), isTrue);

    expect(await viewModel.moveWindow(chromeId, toDesktop: true), isTrue);
    for (var i = 0; i < 10; i++) {
      await settle();
    }
    expect(ownWindows, isEmpty);
    expect(desktop.controller.windows, hasLength(1));
    expect(viewModel.sessionFor(chromeId), same(session));
    expect(viewModel.isInDesktop(chromeId), isTrue);
    expect(cable.appFeeds.single.stops, 0);

    // A real close still lets the app go.
    desktop.controller.close(desktop.controller.windows.single.id);
    for (var i = 0; i < 10; i++) {
      await settle();
    }
    expect(viewModel.sessionFor(chromeId), isNull);
  });

  test('the windows open where they were when the desktop closed, '
      'minimized ones still minimized', () async {
    final chrome = await openFromDock(_chrome);
    final maps = await openFromDock(_maps);
    desktop.controller
      ..move(chrome.id, const Offset(120, 40))
      ..minimize(maps.id);
    final chromeRecord = chrome.record;
    close();

    desktop = reopen();
    disposed = false;
    await desktop.start();
    for (var i = 0; i < 10; i++) {
      await settle();
    }

    final windows = desktop.controller.windows;
    final chromeAgain = windows.singleWhere(
      (window) => window.app.id == PhoneDesktop.appIdOf(_chrome),
    );
    final mapsAgain = windows.singleWhere(
      (window) => window.app.id == PhoneDesktop.appIdOf(_maps),
    );
    expect(chromeAgain.record.bounds, chromeRecord.bounds);
    expect(chromeAgain.minimized, isFalse);
    expect(mapsAgain.minimized, isTrue);
  });

  test('a desktop that never got the phone\'s apps keeps the layout it '
      'had', () async {
    await openFromDock(_chrome);
    close();
    final kept = feature.settings.desktopLayout('ABC123');
    expect(kept, contains('com.android.chrome'));

    cable.phoneApps = const [];
    desktop = reopen();
    disposed = false;
    await desktop.start();
    close();

    expect(feature.settings.desktopLayout('ABC123'), kept);
  });

  test('Settings is the desktop\'s own app, listed but not in the dock, '
      'and opens what the page builds for it', () async {
    final settings = desktop.applications.singleWhere(
      (app) => app.id == PhoneDesktop.settingsId,
    );
    expect(settings.title, 'Desktop settings');
    expect(settings.pinnedByDefault, isFalse);
    expect(settings.docked, isFalse, reason: 'the tray\'s ⚙ stands for it');
    expect(desktop.appOf(PhoneDesktop.settingsId), isNull);

    final surface = await desktop.launch(
      PhoneDesktop.settingsId,
      const WindowId(1),
    );

    expect(surface.content.key, const ValueKey('settings'));
    expect(ownWindows, isEmpty);
    surface.dispose();
  });

  test('the desktop offers Ferret\'s own wallpapers, with Tracks first, and '
      'keeps the one chosen', () async {
    expect(desktop.preferences.wallpapers, FerretWallpapers.all);
    expect(desktop.preferences.wallpaper, FerretWallpapers.tracks);

    desktop.preferences.wallpaper = FerretWallpapers.oled;
    await settle();

    final next = PhoneDesktop(
      viewModel,
      deviceId: 'XYZ789',
      deviceName: 'Pixel 7',
      buildWindow: (id, session, close, openAgain) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
    );
    addTearDown(next.dispose);
    expect(next.preferences.wallpaper, FerretWallpapers.oled);
  });

  test('the look is kept for the next desktop, of any phone, and the '
      'dock\'s apps are not', () async {
    desktop.preferences
      ..dark = false
      ..dockSize = 40
      ..pin(PhoneDesktop.appIdOf(_maps), pinned: true);
    await settle();

    final saved = feature.settings.desktopLook;
    if (saved == null) {
      fail('Nothing was kept');
    }
    expect(saved, isNot(contains('pinned')));

    final next = PhoneDesktop(
      viewModel,
      deviceId: 'XYZ789',
      deviceName: 'Pixel 7',
      buildWindow: (id, session, close, openAgain) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
    );
    expect(next.preferences.dark, isFalse);
    expect(next.preferences.dockSize, 40);
    expect(
      next.preferences.isPinned(PhoneDesktop.appIdOf(_maps), byDefault: false),
      isFalse,
    );
    next.dispose();
  });

  test('each phone keeps its own dock apps and desktop icons, and gets them '
      'back next time', () async {
    final maps = PhoneDesktop.appIdOf(_maps);
    desktop.preferences
      ..pin(maps, pinned: true)
      ..addDesktopIcon(maps);
    await settle();
    expect(feature.settings.desktopLook, isNot(contains('"desktop_icons"')));

    PhoneDesktop open(String deviceId) => PhoneDesktop(
      viewModel,
      deviceId: deviceId,
      deviceName: 'Pixel',
      buildWindow: (id, session, close, again) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
    );
    final again = open(desktop.deviceId);
    addTearDown(again.dispose);
    expect(again.preferences.isPinned(maps, byDefault: false), isTrue);
    expect(again.preferences.onDesktop(maps), isTrue);

    final other = open('XYZ789');
    addTearDown(other.dispose);
    expect(other.preferences.isPinned(maps, byDefault: false), isFalse);
    expect(other.preferences.onDesktop(maps), isFalse);
  });

  test('two phones\' desktops open together share each change to the '
      'look, and each keeps its own dock', () async {
    final other = PhoneDesktop(
      viewModel,
      deviceId: 'XYZ789',
      deviceName: 'Pixel 7',
      buildWindow: (id, session, close, again) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
      saveDelay: Duration.zero,
    );
    addTearDown(other.dispose);
    other.preferences.pin(PhoneDesktop.appIdOf(_maps), pinned: true);

    desktop.preferences.accent = DesktopAccent.pink;
    for (var i = 0; i < 5; i++) {
      await settle();
    }
    expect(other.preferences.accent, DesktopAccent.pink);
    expect(
      other.preferences.isPinned(PhoneDesktop.appIdOf(_maps), byDefault: false),
      isTrue,
      reason: 'the dock\'s apps are each phone\'s own',
    );

    // The other's next change keeps the accent it took.
    other.preferences.dockSize = 40;
    for (var i = 0; i < 5; i++) {
      await settle();
    }
    expect(desktop.preferences.dockSize, 40);
    expect(desktop.preferences.accent, DesktopAccent.pink);
    expect(feature.settings.desktopLook, contains('"accent":"pink"'));
  });

  test('a change still waiting when the desktop closes is kept', () async {
    final slow = PhoneDesktop(
      viewModel,
      deviceId: 'XYZ789',
      deviceName: 'Pixel 7',
      buildWindow: (id, session, close, openAgain) => const SizedBox.shrink(),
      buildSettings: () => const SizedBox.shrink(),
      saveDelay: const Duration(hours: 1),
    );
    slow.preferences.reduceMotion = true;

    slow.dispose();
    await settle();

    expect(feature.settings.desktopLook, contains('"reduce_motion":true'));
  });

  Widget page(
    String deviceId,
    String deviceName, {
    FeatureWindows? windows,
    VoidCallback? onClose,
    PhoneNotifications? notifications,
    PhoneMedia? media,
    PhoneBattery Function()? battery,
    Brightness brightness = .light,
  }) => testApp(
    ChangeNotifierProvider.value(
      value: viewModel,
      child: PhoneDesktopPage(
        deviceId: deviceId,
        deviceName: deviceName,
        onHowCable: () {},
        onClose: onClose,
        windows: windows,
        windowId: 'desktop.$deviceId',
        notifications: notifications,
        media: media,
        battery: battery,
      ),
    ),
    scroll: false,
    brightness: brightness,
  );

  testWidgets('a phone no cable reaches says so, as the launcher does', (
    tester,
  ) async {
    await tester.pumpWidget(page('R58', 'Old tablet'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Connect Old tablet'), findsOne);
    expect(find.byType(FluffyDesktop), findsNothing);
    expect(find.text('Old tablet — Desktop'), findsOne);
  });

  testWidgets('the desktop is light or dark as Ferret is, until the person '
      'picks', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Brightness shown() => FluffyTheme.of(
      tester.element(find.byType(DesktopLookScope)),
    ).brightness;

    for (final ferret in [Brightness.light, Brightness.dark]) {
      await tester.pumpWidget(
        page('ABC123', 'Pixel 9', brightness: ferret),
      );
      await tester.pump();
      await tester.pump();
      expect(shown(), ferret);
    }

    tester
            .widget<FluffyDesktop>(find.byType(FluffyDesktop))
            .preferences
            ?.theme =
        .light;
    await tester.pump();
    expect(shown(), Brightness.light, reason: 'Ferret is dark: the last one');

    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final mode in [Brightness.light, Brightness.dark]) {
    testWidgets('every word of the desktop\'s Settings is readable over its '
        'wallpaper, the selected page\'s name too ($mode)', (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(page('ABC123', 'Pixel 9', brightness: mode));
      await tester.pump();
      await tester.pump();
      await tester.tap(find.byIcon(LucideIcons.settings));
      await tester.pumpAndSettle();

      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('a phone whose apps came shows its desktop', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    expect(find.byType(FluffyDesktop), findsOne);
    expect(find.text('Pixel 9 — Desktop'), findsOne);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the dock rings with the phone\'s notifications and shows its '
      'battery', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final phone = FakePhoneNotifications()..post(notice('a'));
    addTearDown(phone.dispose);

    await tester.pumpWidget(
      page(
        'ABC123',
        'Pixel 9',
        notifications: phone,
        battery: () => PhoneBattery(
          changes: const Stream.empty(),
          presence: () => Presence(batteryPercent: 64),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.bySemanticsLabel(RegExp('64')), findsOne);
    await tester.tap(find.byIcon(LucideIcons.bell));
    await tester.pumpAndSettle();
    expect(find.text('Lunch?'), findsOne);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the panel shows what the phone plays above an ongoing '
      'download, and its buttons reach the phone', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final phone = FakePhoneNotifications()
      ..post(
        notice(
          'download',
          title: 'video.mp4',
          text: '45%',
          ongoing: true,
          progress: const PhoneNoticeProgress(current: 45, max: 100),
        ),
      );
    final media = FakePhoneMedia()..play(song());
    addTearDown(phone.dispose);
    addTearDown(media.dispose);

    await tester.pumpWidget(
      page('ABC123', 'Pixel 9', notifications: phone, media: media),
    );
    await tester.pump();
    await tester.pump();
    expect(
      find.byType(MediaControl),
      findsNothing,
      reason: 'the wallpaper\'s widget waits to be added',
    );
    await tester.tap(find.byIcon(LucideIcons.bell));
    await tester.pumpAndSettle();

    final panel = find.byType(NotificationPanel);
    Finder inPanel(Finder finder) =>
        find.descendant(of: panel, matching: finder);
    expect(inPanel(find.byType(MediaControl)), findsOne);
    expect(inPanel(find.text('Song')), findsOne);
    expect(find.text('video.mp4'), findsOne);
    expect(
      tester.getTopLeft(inPanel(find.text('Song'))).dy,
      lessThan(tester.getTopLeft(find.text('video.mp4')).dy),
    );

    await tester.tap(inPanel(find.bySemanticsLabel('Pause')));
    await tester.pump();
    expect(media.sent.single.$2, PhoneMediaCommand.pause);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('without the phone\'s notifications, Settings\' gear is in '
      'the dock, marked while its window is open, not a second ⚙', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();
    DesktopIconButton gear() => tester.widget<DesktopIconButton>(
      find.ancestor(
        of: find.byIcon(LucideIcons.settings),
        matching: find.byType(DesktopIconButton),
      ),
    );
    expect(gear().background, isNull);

    await tester.tap(find.byIcon(LucideIcons.settings));
    await tester.pumpAndSettle();
    expect(gear().background, isNotNull);
    expect(
      find.byType(DesktopSettingsIcon),
      findsOne,
      reason: 'in its window\'s title bar, and not in the dock',
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a minimized desktop window shows nothing, so its apps\' '
      'pictures stop, and shows them again when restored', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final shown = ValueNotifier(true);
    addTearDown(shown.dispose);

    await tester.pumpWidget(
      FeatureWindowShown(shown: shown, child: page('ABC123', 'Pixel 9')),
    );
    await tester.pump();
    await tester.pump();
    await tester.tap(find.byIcon(LucideIcons.settings));
    await tester.pumpAndSettle();
    expect(find.byType(DesktopSettings), findsOne);

    shown.value = false;
    await tester.pump();
    expect(
      tester.widget<FluffyDesktop>(find.byType(FluffyDesktop)).visible,
      isFalse,
    );
    expect(find.byType(DesktopSettings), findsNothing);

    shown.value = true;
    await tester.pumpAndSettle();
    expect(find.byType(DesktopSettings), findsOne);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('closing an app\'s window asks over the desktop: Don\'t ask '
      'again and Enter close it on the phone, and asking is off', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();
    final controller = tester
        .widget<FluffyDesktop>(find.byType(FluffyDesktop))
        .controller;
    final id = controller.open(PhoneDesktop.appIdOf(_chrome));
    await tester.pump();
    await tester.pump();
    if (id == null) {
      fail('Chrome got no window');
    }

    controller.requestClose(id);
    await tester.pumpAndSettle();
    expect(find.text('Close Chrome?'), findsOne);
    expect(find.text('It closes on Pixel 9 too.'), findsOne);
    await tester.tap(find.text('Don\'t ask again'));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    // The app closes once its display is gone, which takes real time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    expect(find.text('Close Chrome?'), findsNothing);
    expect(controller.getWindow(id), isNull);
    expect(cable.closed.single, startsWith('close com.android.chrome'));
    expect(feature.settings.desktopAskBeforeClosing, isFalse);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('Esc keeps the app\'s window open', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();
    final controller = tester
        .widget<FluffyDesktop>(find.byType(FluffyDesktop))
        .controller;
    final id = controller.open(PhoneDesktop.appIdOf(_chrome));
    await tester.pump();
    await tester.pump();
    if (id == null) {
      fail('Chrome got no window');
    }

    controller.requestClose(id);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(find.text('Close Chrome?'), findsNothing);
    expect(controller.getWindow(id), isNotNull);
    expect(cable.closed, isEmpty);
    expect(feature.settings.desktopAskBeforeClosing, isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('the launcher\'s row of what is open on the phone closes an '
      'app, and force stops one from its menu, asking first', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    cable.openTasks = const [
      PhoneTask(taskId: 12, packageName: 'com.google.maps', displayId: 0),
      PhoneTask(taskId: 14, packageName: 'com.android.chrome', displayId: 0),
    ];
    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.bySemanticsLabel('Launcher'));
    await tester.pumpAndSettle();
    expect(find.text('Open on Pixel 9'), findsOne);
    await tester.tap(find.bySemanticsLabel('Close Maps'));
    await tester.pumpAndSettle();
    expect(find.text('Close Maps?'), findsOne);
    await tester.tap(find.text('Close').last);
    await tester.pumpAndSettle();
    expect(cable.closed, ['task 12']);

    // Still open after the question, or opened again.
    if (find.text('Open on Pixel 9').evaluate().isEmpty) {
      await tester.tap(find.bySemanticsLabel('Launcher'));
      await tester.pumpAndSettle();
    }
    expect(find.bySemanticsLabel('Close Maps'), findsNothing);
    await tester.tapAt(
      tester.getCenter(find.text('Chrome').first),
      buttons: kSecondaryButton,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Force stop'));
    await tester.pumpAndSettle();
    expect(find.text('Force stop Chrome?'), findsOne);
    await tester.tap(find.text('Force stop'));
    await tester.pumpAndSettle();

    expect(cable.closed, ['task 12', 'force-stop com.android.chrome']);
    expect(cable.opened, isEmpty);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  test('the panel\'s sound is Show screen\'s Sound: its volume, and where '
      'it plays', () async {
    final sound = desktop.sound;
    expect(sound.playsHere, isTrue);

    sound.setVolume(.3);
    sound.setPlaysHere(false);
    await settle();

    expect(feature.settings.soundVolume, .3);
    expect(feature.settings.sound, isFalse);
    expect(sound.playsHere, isFalse);
  });

  testWidgets('clicking a notification opens it as on the phone, and what '
      'it opened there comes into a window', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final phone = FakePhoneNotifications()
      ..post(
        notice(
          'usb',
          appPackage: 'android',
          title: 'USB debugging connected',
          text: 'Tap to turn off USB debugging',
          canReply: false,
          ongoing: true,
        ),
      )
      // As Android does: the tap brings an app to the phone's front.
      ..whenOpened = () => cable.openTasks = const [
        PhoneTask(
          taskId: 40,
          packageName: 'com.google.maps',
          displayId: 0,
          visible: true,
        ),
      ];
    addTearDown(phone.dispose);

    await tester.pumpWidget(page('ABC123', 'Pixel 9', notifications: phone));
    await tester.pump();
    await tester.pump();
    await tester.tap(find.byIcon(LucideIcons.bell));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USB debugging connected'));
    for (var i = 0; i < 4; i++) {
      await tester.pump(PhoneDesktop.openedPoll);
    }

    expect(phone.opened, ['usb']);
    final move = cable.opened.single.app;
    if (move is! MoveTask) {
      fail('what the notification opened should move over');
    }
    expect(move.rootTaskId, 40);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('what is open on the phone\'s own screen moves into a window '
      'from the top of the launcher', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    cable.openTasks = const [
      PhoneTask(taskId: 12, packageName: 'com.google.maps', displayId: 0),
    ];

    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.bySemanticsLabel('Launcher'));
    await tester.pumpAndSettle();
    // The row on top, before All apps.
    await tester.tap(find.text('Maps').first);
    await tester.pump();
    await tester.pump();

    expect(cable.opened.single.app, isA<MoveTask>());
    final move = cable.opened.single.app;
    if (move is! MoveTask) {
      fail('Maps should move');
    }
    expect(move.rootTaskId, 12);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('an app the phone didn\'t bring forward when it moved there '
      'is named on the desktop until closed', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
    addTearDown(launcher.dispose);
    await tester.runAsync(() async {
      await launcher.start();
      await launcher.open(_chrome);
      cable.showsOnPhone = false;
      await viewModel.moveToPhone(chromeId);
    });
    await tester.pump();

    expect(find.text('Chrome is back on Pixel 9'), findsOne);
    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pump();
    expect(find.text('Chrome is back on Pixel 9'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('the first time, the desktop says where the phone\'s apps '
      'are, until closed, on any phone', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Pixel 9\'s apps are in the dock'), findsOne);
    expect(
      find.textContaining(
        RegExp(r'^Click one to open it in a window, or press .*L to search'),
      ),
      findsOne,
      reason: 'with the launcher\'s keys',
    );

    // The keys and the accent the person picks show at once.
    final preferences = tester
        .widget<FluffyDesktop>(find.byType(FluffyDesktop))
        .preferences;
    expect(
      preferences?.keymap.assign(DesktopCommand.launcher, 'ctrl+alt+f9'),
      isTrue,
    );
    preferences?.accent = DesktopAccent.pink;
    await tester.pump();
    expect(
      find.textContaining(RegExp(r'press .*F9 to search')),
      findsOne,
    );
    expect(
      tester.widget<Icon>(find.byIcon(LucideIcons.lightbulb)).color,
      DesktopAccent.pink.light,
    );

    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pump();
    expect(find.text('Pixel 9\'s apps are in the dock'), findsNothing);
    expect(feature.settings.desktopWelcomed, isTrue);

    await tester.pumpWidget(page('XYZ', 'Old tablet'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('apps are in the dock'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('opening an app says the apps were found', () async {
    expect(desktop.welcome, isTrue);
    await openFromDock(_maps);
    expect(desktop.welcome, isFalse);
    expect(feature.settings.desktopWelcomed, isTrue);
  });

  testWidgets('with nothing open on the phone, the dock has no button for '
      'it', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(page('ABC123', 'Pixel 9'));
    await tester.pump();
    await tester.pump();

    expect(find.bySemanticsLabel('Open on Pixel 9'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'an app\'s window puts Back, Screenshot, Open in its own '
    'window and Move to the phone in its title bar, and takes them down when it goes',
    (tester) async {
      final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
      await tester.runAsync(() async {
        await launcher.refresh();
        await launcher.open(_chrome);
      });
      final session = viewModel.sessionFor(chromeId);
      if (session == null) {
        fail('Chrome has no session');
      }

      final surface = WindowSurface(const SizedBox.shrink());
      await tester.pumpWidget(
        testApp(
          // The title bar listens to the buttons, beside the window.
          Column(
            children: [
              ValueListenableBuilder(
                valueListenable: surface.captionButtons,
                builder: (context, buttons, _) =>
                    SizedBox(height: 20, child: Text('${buttons.length}')),
              ),
              Expanded(
                child: WindowSurfaceScope(
                  surface: surface,
                  child: PhoneWindowFrame(
                    desktop: viewModel,
                    windowId: chromeId,
                    session: session,
                    onClose: () {},
                  ),
                ),
              ),
            ],
          ),
          scroll: false,
        ),
      );
      await tester.pump();

      expect(
        surface.captionButtons.value.map(
          (button) => (button.label(), button.placement),
        ),
        [
          ('Back (Esc)', CaptionPlacement.leading),
          ('Screenshot (Ctrl+Shift+S)', CaptionPlacement.trailing),
          ('Open in its own window', CaptionPlacement.menu),
          ('Move to Pixel 9', CaptionPlacement.menu),
        ],
      );

      await tester.pumpWidget(const SizedBox.shrink());
      expect(surface.captionButtons.value, isEmpty);
      await tester.runAsync(() => viewModel.windowClosed(chromeId));
      await tester.pump(const Duration(minutes: 1));
      launcher.dispose();
      surface.dispose();
    },
  );

  /// A button of the bar, or of the dock, by its tooltip.
  Finder button(String tooltip) => find.byWidgetPredicate(
    (widget) => switch (widget) {
      HeaderIconButton(tooltip: final tip) => tip == tooltip,
      DesktopButton(tooltip: final tip) => tip == tooltip,
      _ => false,
    },
  );

  testWidgets('in full screen the bar goes and a moment\'s hint says how '
      'to leave; the dock\'s button and F11 leave and come back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final windows = FakeWindows()
      ..canFullScreen = true
      ..fullScreenAlongside.add('desktop.ABC123');

    await tester.pumpWidget(page('ABC123', 'Pixel 9', windows: windows));
    await tester.pump();
    await tester.pump();

    double hintOpacity() => tester
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.text('F11 leaves full screen'),
            matching: find.byType(AnimatedOpacity),
          ),
        )
        .opacity;
    expect(hintOpacity(), 1);
    expect(find.byType(MirrorWindowBar), findsNothing);
    expect(button('Exit full screen (F11)'), findsOne);

    await tester.pump(const Duration(seconds: 4));
    expect(hintOpacity(), 0);

    await tester.tap(button('Exit full screen (F11)'));
    await tester.pump();
    expect(windows.fullScreenAlongside, isEmpty);
    expect(find.byType(MirrorWindowBar), findsOne);
    expect(button('Exit full screen (F11)'), findsNothing);
    expect(button('Full screen (F11)'), findsOne);

    await tester.sendKeyEvent(LogicalKeyboardKey.f11);
    await tester.pump();
    expect(windows.fullScreenAlongside, {'desktop.ABC123'});
    expect(find.byType(MirrorWindowBar), findsNothing);
    expect(hintOpacity(), 1);

    await tester.sendKeyEvent(LogicalKeyboardKey.f11);
    await tester.pump();
    expect(windows.fullScreenAlongside, isEmpty);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('in full screen, a phone that can\'t be reached keeps the bar '
      'with Close and Exit full screen, as no dock leaves', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final windows = FakeWindows()
      ..canFullScreen = true
      ..fullScreenAlongside.add('desktop.R58');
    var closed = 0;

    await tester.pumpWidget(
      page('R58', 'Old tablet', windows: windows, onClose: () => closed++),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Connect Old tablet'), findsOne);
    expect(find.byType(MirrorWindowBar), findsOne);
    expect(button('Full screen (F11)'), findsNothing);

    await tester.tap(button('Close'));
    expect(closed, 1);

    await tester.tap(button('Exit full screen (F11)'));
    await tester.pump();
    expect(windows.fullScreenAlongside, isEmpty);
    expect(find.byType(MirrorWindowBar), findsOne);
    // Out of full screen, the system's title bar closes the window.
    expect(button('Close'), findsNothing);
    expect(button('Full screen (F11)'), findsOne);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on a Mac the window\'s full screen key is ⌃⌘F, as in its '
      'View menu, and its green button takes the bar away too', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final windows = FakeWindows()..canFullScreen = true;

    await tester.pumpWidget(page('ABC123', 'Pixel 9', windows: windows));
    await tester.pump();
    await tester.pump();
    expect(button('Full screen (⌃⌘F)'), findsOne);

    await tester.sendKeyEvent(LogicalKeyboardKey.f11);
    await tester.pump();
    expect(windows.fullScreenAlongside, isEmpty);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(windows.fullScreenAlongside, {'desktop.ABC123'});
    expect(find.byType(MirrorWindowBar), findsNothing);
    expect(find.text('⌃⌘F leaves full screen'), findsOne);

    // The green button: the Mac says so, and the bar comes back.
    windows.leaveFullScreen('desktop.ABC123');
    await tester.pump();
    expect(find.byType(MirrorWindowBar), findsOne);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the bar holds the title and Full screen, and the size of '
      'the phone\'s apps is in Settings, which the dock opens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final windows = FakeWindows()..canFullScreen = true;

    await tester.pumpWidget(page('ABC123', 'Pixel 9', windows: windows));
    await tester.pump();
    await tester.pump();

    expect(find.byType(MenuButton), findsNothing);
    expect(button('Full screen (F11)'), findsOne);
    final settings = find.byWidgetPredicate(
      (widget) => widget is DesktopButton && widget.semanticLabel == 'Settings',
    );
    expect(settings, findsOne);

    await tester.tap(settings);
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(DesktopSettings), findsOne);
    // A picture of your own: kept with the others, chosen from a file.
    final pictures = WallpaperScope.maybeOf(
      tester.element(find.byType(DesktopSettings)),
    );
    expect(pictures?.store, same(viewModel.wallpaper));
    expect(pictures?.choose, isNotNull);

    await tester.tap(find.text('Phone apps').first);
    await tester.pump();
    expect(find.text('App size'), findsWidgets);
    expect(
      find.text('Apps you open from now on take the new size.'),
      findsOne,
    );

    await tester.tap(find.text('125 %'));
    await tester.pump();
    expect(viewModel.scale, DesktopScale.larger);

    // Closing an app's window asks first, until turned off here.
    expect(find.text('Ask before closing an app'), findsWidgets);
    await tester.tap(find.text('Ask before closing an app').last);
    await tester.pump();
    expect(feature.settings.desktopAskBeforeClosing, isFalse);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a desktop whose window can\'t fill the screen has no full '
      'screen button', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(page('ABC123', 'Pixel 9', windows: FakeWindows()));
    await tester.pump();

    expect(button('Full screen (F11)'), findsNothing);
    expect(find.text('F11 leaves full screen'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
