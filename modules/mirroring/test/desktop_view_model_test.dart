import 'dart:async';
import 'dart:io';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fake_app_route.dart';
import 'helpers/fakes.dart';

const _chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
const _maps = PhoneApp(packageName: 'com.google.maps', label: 'Maps');
const _gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');
const _calendar = PhoneApp(
  packageName: 'com.google.calendar',
  label: 'Google Calendar',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeAppRoute cable;
  late MirroringFeature feature;
  late DesktopViewModel viewModel;
  late List<String> windows;
  late List<String> broughtForward;
  late List<String> closed;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() async {
    cable = FakeAppRoute()
      ..phoneApps = const [_maps, _chrome, _gmail, _calendar];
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
    windows = [];
    broughtForward = [];
    closed = [];
    viewModel = DesktopViewModel(feature, taskPoll: const Duration(hours: 1))
      ..openWindow = (id, session) async {
        windows.add(id);
        return true;
      }
      ..bringWindowToFront = ((id) async => broughtForward.add(id))
      ..closeWindow = ((id) async {
        closed.add(id);
        await viewModel.windowClosed(id);
      });
  });

  final launchers = <DesktopLauncher>[];

  /// A launcher page for [deviceId], with what the phone said.
  Future<DesktopLauncher> launch(String deviceId, String deviceName) async {
    final launcher = viewModel.launcherFor(deviceId, deviceName);
    launchers.add(launcher);
    await launcher.refresh();
    return launcher;
  }

  tearDown(() async {
    for (final launcher in launchers) {
      launcher.dispose();
    }

    launchers.clear();
    viewModel.dispose();
    await feature.stop();
  });

  test('an app asked for while the phone\'s desktop shows opens there, '
      'and the desktop\'s window comes forward', () async {
    final host = _Host();
    final forward = <String>[];
    viewModel
      ..attachHost('ABC123', host)
      ..bringDesktopToFront = ((deviceId) async => forward.add(deviceId));
    final launcher = await launch('ABC123', 'Pixel 9');

    await launcher.open(_maps);

    expect(host.opened, [
      DesktopViewModel.windowId('ABC123', 'com.google.maps'),
    ]);
    expect(windows, isEmpty, reason: 'no window of its own');
    expect(forward, ['ABC123']);

    await launcher.open(_maps);
    expect(host.opened, hasLength(1), reason: 'already there');
    expect(forward, ['ABC123', 'ABC123'], reason: 'shown again');
    viewModel.detachHost('ABC123', host);
  });

  test('without a desktop, an app opens in a window of its own and no '
      'desktop is brought forward', () async {
    final forward = <String>[];
    viewModel.bringDesktopToFront = (deviceId) async => forward.add(deviceId);
    final launcher = await launch('ABC123', 'Pixel 9');

    await launcher.open(_maps);

    expect(windows, [DesktopViewModel.windowId('ABC123', 'com.google.maps')]);
    expect(forward, isEmpty);
  });

  group('the phone\'s sound', () {
    /// The runs of the sound still going.
    List<FakeFeed> playing() => [
      for (final feed in cable.soundFeeds)
        if (feed.stops == 0) feed,
    ];

    test('plays here while an app of the phone has a window, and stops '
        'with the last', () async {
      final launcher = await launch('ABC123', 'Pixel 9');
      expect(cable.soundFeeds, isEmpty, reason: 'nothing of it shows yet');

      await launcher.open(_chrome);
      await launcher.open(_maps);
      await settle();
      expect(playing(), hasLength(1), reason: 'once, whatever shows');
      expect(cable.soundFeeds.single.target.id, 'ABC123');

      await viewModel.windowClosed(windows.first);
      await settle();
      expect(playing(), hasLength(1));
      await viewModel.windowClosed(windows.last);
      await settle();
      expect(playing(), isEmpty, reason: 'the phone plays it again');
    });

    test(
      'plays while the phone\'s desktop shows, even with no window',
      () async {
        final host = _NoHost();
        viewModel.attachHost('ABC123', host);
        await settle();
        expect(playing(), hasLength(1));

        viewModel.detachHost('ABC123', host);
        await settle();
        expect(playing(), isEmpty);
      },
    );

    test('Show screen of the same phone shares its one run: its pictures '
        'ask for no sound', () async {
      final launcher = await launch('ABC123', 'Pixel 9');
      await launcher.open(_chrome);
      await settle();
      expect(playing(), hasLength(1));

      await feature.viewer?.startTarget(cable.target('ABC123', 'Pixel 9'));
      await settle();
      expect(cable.options.single.audioCodecs, isEmpty);
      expect(feature.viewer?.soundShared, isTrue);
      expect(playing(), hasLength(1), reason: 'never twice');

      await viewModel.windowClosed(windows.single);
      await settle();
      expect(playing(), hasLength(1), reason: 'the screen still shows it');

      await feature.viewer?.stop();
      await settle();
      expect(playing(), isEmpty);
    });

    test('stays on the phone when Sound is set to play there', () async {
      await feature.settings.setSound(false);
      final launcher = await launch('ABC123', 'Pixel 9');
      await launcher.open(_chrome);
      await settle();
      expect(cable.soundFeeds, isEmpty);
    });
  });

  test('lists the phone\'s apps by name, and what is open on it', () async {
    cable.openTasks = const [
      PhoneTask(taskId: 12, packageName: 'com.google.maps', displayId: 0),
      PhoneTask(taskId: 30, packageName: 'com.android.chrome', displayId: 4),
    ];

    final launcher = await launch('ABC123', 'Pixel 9');

    final state = launcher.state as DesktopReady;
    expect(state.apps.map((app) => app.label), [
      'Chrome',
      'Gmail',
      'Google Calendar',
      'Maps',
    ]);
    expect(state.onPhone.single.app, _maps);
    expect(state.onPhone.single.task.taskId, 12);
  });

  test('half of a split screen isn\'t offered to move', () async {
    cable.openTasks = const [
      PhoneTask(
        taskId: 21,
        rootTaskId: 20,
        packageName: 'com.google.maps',
        displayId: 0,
        sharesRoot: true,
      ),
    ];

    final launcher = await launch('ABC123', 'Pixel 9');

    expect((launcher.state as DesktopReady).onPhone, isEmpty);
  });

  test('search finds names that start with it first', () async {
    final launcher = await launch('ABC123', 'Pixel 9');

    launcher.search('ca');

    expect(launcher.results, [_calendar]);

    launcher.search('g');
    expect(launcher.results, [_gmail, _calendar]);

    launcher.search('com.google.m');
    expect(launcher.results, [_maps]);
  });

  test('without a cable it asks for one', () async {
    final launcher = await launch('elsewhere', 'Old tablet');

    expect(launcher.state, isA<DesktopNeedsCable>());
  });

  test('says which Android a phone older than 10 has', () async {
    cable.support = const AppDisplayNeedsAndroid10(28);

    final launcher = await launch('ABC123', 'Pixel 9');

    expect((launcher.state as DesktopNeedsAndroid10).androidVersion, '9');
  });

  test('an API level never passes for an Android version', () {
    expect(const DesktopNeedsAndroid10(19).androidVersion, '4.4');
    expect(const DesktopNeedsAndroid10(15).androidVersion, 'API 15');
  });

  test('opens an app in a window of its own, once, and remembers it as '
      'recent', () async {
    final launcher = await launch('ABC123', 'Pixel 9');

    await launcher.open(_chrome);
    await launcher.open(_chrome);

    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    expect(windows, [id]);
    expect(broughtForward, [id]);
    expect(launcher.isOpen(_chrome), isTrue);
    expect(launcher.recent, [_chrome]);
  });

  test('an app\'s window takes files for its phone until it closes, and '
      'not while Ferret is locked', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await launcher.open(_chrome);
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    final drops = viewModel.dropsFor(id);
    if (drops == null) {
      fail('The window should take drops');
    }

    expect(drops.way, DropWay.adb);
    final folder = await Directory.systemTemp.createTemp('ferret_desktop');
    addTearDown(() => folder.delete(recursive: true));
    final report = File('${folder.path}/report.pdf')..writeAsStringSync('pdf');
    expect(await drops.takeFiles([report.path]), isTrue);
    for (var i = 0; i < 100 && cable.files.log.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(cable.files.log, ['copy report.pdf']);
    expect(drops.noticeFor(id), isA<FilesCopied>());

    viewModel.setLocked(true);
    expect(await drops.takeFiles([report.path]), isFalse);
    viewModel.setLocked(false);

    await viewModel.windowClosed(id);
    expect(viewModel.dropsFor(id), isNull);
    expect(cable.files.log, ['copy report.pdf']);
  });

  test('moves a task from the phone\'s screen rather than opening it '
      'again', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    final session = await _openSession(viewModel, cable, () {
      return launcher.moveFromPhone(
        _maps,
        const PhoneTask(
          taskId: 12,
          packageName: 'com.google.maps',
          displayId: 0,
        ),
      );
    }, 'com.google.maps');

    expect(cable.opened.single.app, isA<MoveTask>());
    expect((cable.opened.single.app as MoveTask).rootTaskId, 12);
    expect(session.phase, AppWindowPhase.starting);
  });

  test('favourites stay per phone', () async {
    final launcher = await launch('ABC123', 'Pixel 9');

    await launcher.setFavourite(_gmail, favourite: true);

    expect(launcher.favourites, [_gmail]);
    expect(launcher.isFavourite(_gmail), isTrue);
    expect(feature.settings.desktopFavourites('other'), isEmpty);

    await launcher.setFavourite(_gmail, favourite: false);
    expect(launcher.favourites, isEmpty);
  });

  test('a phone whose encoder says no learns its limit, the app\'s window '
      'stays to say so, and the next app past it is turned away before it '
      'starts', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );

    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();

    // Its window stays, to say why, until it is closed.
    final mapsId = DesktopViewModel.windowId('ABC123', 'com.google.maps');
    expect(closed, isEmpty);
    expect(viewModel.sessionFor(mapsId)?.phase, AppWindowPhase.busy);
    expect(launcher.limitReachedFor, 'Maps');

    await launcher.open(_gmail);
    expect(cable.opened, hasLength(2));
    expect(launcher.limitReachedFor, 'Gmail');
  });

  test('closing a window that was sending clears the no-room notice', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();
    expect(launcher.limitReachedFor, 'Maps');

    await viewModel.windowClosed(
      DesktopViewModel.windowId('ABC123', 'com.android.chrome'),
    );

    expect(launcher.limitReachedFor, isNull);
  });

  test('an app that fails while sending clears the no-room notice, and '
      'its window stays to say so', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();
    expect(launcher.limitReachedFor, 'Maps');

    cable.appFeeds.first.emit(const FeedEnded(.failed));
    await settle();

    final chromeId = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    expect(launcher.limitReachedFor, isNull);
    expect(closed, isNot(contains(chromeId)));
    expect(viewModel.sessionFor(chromeId)?.phase, AppWindowPhase.failed);
  });

  test('what an app window copies waits while Ferret is locked, then goes '
      'once', () async {
    // This computer's clipboard, fixed: nothing copied here meanwhile.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.getData') {
            return {'text': 'already here'};
          }
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );
    final written = <String>[];
    feature.putCopiedText = (text) async => written.add(text);
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));

    feature.viewer?.setLocked(true);
    cable.appFeeds.single.emit(const FeedCopied('a secret'));
    await pumpEventQueue();
    expect(written, isEmpty);

    feature.viewer?.setLocked(false);
    await pumpEventQueue();
    expect(written, ['a secret']);
  });

  test('a window kept on top stays so until it closes', () async {
    final onTop = <(String, bool)>[];
    viewModel.keepWindowOnTop = (id, keep) async => onTop.add((id, keep));
    final launcher = await launch('ABC123', 'Pixel 9');
    await launcher.open(_chrome);
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

    await viewModel.setOnTop(id, onTop: true);
    expect(viewModel.isOnTop(id), isTrue);
    expect(onTop, [(id, true)]);

    await viewModel.windowClosed(id);
    expect(viewModel.isOnTop(id), isFalse);
  });

  test('the phone\'s screen is off for all its windows, and off again '
      'when one of them closes, as the phone turns it on', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    final chrome = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    final maps = DesktopViewModel.windowId('ABC123', 'com.google.maps');
    List<bool> powerOf(int feed) =>
        (cable.appFeeds[feed].control as FakeControl).displayPower;

    viewModel.setPhoneScreenOff(chrome, off: true);
    expect(viewModel.isPhoneScreenOff(maps), isTrue);
    expect(
      [powerOf(0), powerOf(1)],
      [
        [false],
        [false],
      ],
    );

    // A window opened meanwhile keeps it off too.
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_gmail),
      'com.google.gmail',
    );
    expect(powerOf(2), [false]);

    await viewModel.windowClosed(chrome);
    expect(
      [powerOf(1), powerOf(2)],
      [
        [false, false],
        [false, false],
      ],
    );

    viewModel.setPhoneScreenOff(maps, off: false);
    expect([powerOf(1).last, powerOf(2).last], [true, true]);
  });

  test(
    'with its last window gone, the phone\'s screen isn\'t kept off',
    () async {
      final launcher = await launch('ABC123', 'Pixel 9');
      await _openSession(
        viewModel,
        cable,
        () => launcher.open(_chrome),
        'com.android.chrome',
      );
      final chrome = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
      viewModel.setPhoneScreenOff(chrome, off: true);

      await viewModel.windowClosed(chrome);
      await _openSession(
        viewModel,
        cable,
        () => launcher.open(_maps),
        'com.google.maps',
      );

      expect(
        (cable.appFeeds.last.control as FakeControl).displayPower,
        isEmpty,
      );
    },
  );

  test('moving an app to the phone closes its window, then brings it to '
      'the front there once the display let it go', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    final stopping = Completer<void>();
    cable.appFeeds.single.stopping = stopping.future;
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

    final moving = viewModel.moveToPhone(id);
    await settle();
    expect(closed, [id]);
    expect(cable.shownOnPhone, isEmpty, reason: 'the display is still there');

    stopping.complete();
    await moving;
    expect(cable.shownOnPhone, [('com.android.chrome', 1)]);
    expect(viewModel.sessionFor(id), isNull);
  });

  test('an app the phone could not bring to its front is told in its '
      'launcher, until a move that works', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.showsOnPhone = false;

    await viewModel.moveToPhone(
      DesktopViewModel.windowId('ABC123', 'com.android.chrome'),
    );
    expect(launcher.leftBehind, 'Chrome');

    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.showsOnPhone = true;
    await viewModel.moveToPhone(
      DesktopViewModel.windowId('ABC123', 'com.android.chrome'),
    );
    expect(launcher.leftBehind, isNull);
  });

  test('an app closed on the phone frees its room too', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();
    expect(launcher.limitReachedFor, 'Maps');

    cable.appFeeds.first.emit(const FeedAppChanged(.left));
    await settle();
    await settle();

    expect(launcher.limitReachedFor, isNull);
  });

  test('room learned while a window still lets go of its encoder is '
      'forgotten once it has', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    cable.appFeeds.last.emit(const FeedAppChanged(.shown));
    await settle();
    final stopping = Completer<void>();
    cable.appFeeds.first.stopping = stopping.future;
    final closing = viewModel.windowClosed(
      DesktopViewModel.windowId('ABC123', 'com.android.chrome'),
    );

    // Chrome still holds its encoder: Gmail finds no room.
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_gmail),
      'com.google.gmail',
    );
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();
    expect(launcher.limitReachedFor, 'Gmail');

    stopping.complete();
    await closing;
    expect(launcher.limitReachedFor, isNull);
  });

  test('an app whose window never opened isn\'t recent', () async {
    viewModel.openWindow = (id, session) async => false;
    final launcher = await launch('ABC123', 'Pixel 9');

    await launcher.open(_chrome);

    expect(launcher.recent, isEmpty);
  });

  test('search finds a package name whatever its case', () async {
    const example = PhoneApp(
      packageName: 'com.example.MyApp',
      label: 'Example',
    );
    cable.phoneApps = [...cable.phoneApps, example];
    final launcher = await launch('ABC123', 'Pixel 9');

    launcher.search('com.example.myapp');

    expect(launcher.results, [example]);
  });

  test('an app picked again while its page is still going waits for it, '
      'then opens anew', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await launcher.open(_chrome);
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    final lastFrame = Completer<void>();

    final going = viewModel.windowClosingAfter(id, lastFrame.future);
    final again = launcher.open(_chrome);
    await settle();
    expect(broughtForward, isEmpty, reason: 'not a page that only looks open');

    lastFrame.complete();
    await going;
    await again;
    expect(windows, [id, id]);
    expect(viewModel.sessionFor(id), isNotNull);
  });

  test('an app closed on the phone closes its window', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );

    cable.appFeeds.single
      ..emit(const FeedAppChanged(.shown))
      ..emit(const FeedAppChanged(.left));
    await settle();

    expect(closed, [DesktopViewModel.windowId('ABC123', 'com.android.chrome')]);
    expect(cable.appFeeds.single.stops, 1);
  });

  test('a phone that only failed to start learns no limit', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );

    cable.appFeeds.single.emit(const FeedEnded(.busy));
    await settle();
    await launcher.open(_maps);

    expect(
      windows,
      contains(DesktopViewModel.windowId('ABC123', 'com.google.maps')),
      reason: 'nothing else was sending',
    );
    expect(launcher.limitReachedFor, isNull);
  });

  test('an app installed on the phone shows up while the launcher is '
      'open, and one removed goes', () async {
    viewModel.dispose();
    viewModel = DesktopViewModel(
      feature,
      taskPoll: const Duration(milliseconds: 10),
    );
    final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
    addTearDown(launcher.dispose);
    await launcher.start();
    List<String> labels() => switch (launcher.state) {
      DesktopReady(:final apps) => [for (final app in apps) app.label],
      _ => const [],
    };
    expect(labels(), contains('Maps'));
    await Future<void>.delayed(const Duration(milliseconds: 40));

    const notes = PhoneApp(packageName: 'com.example.notes', label: 'Notes');
    cable.phoneApps = [...cable.phoneApps, notes];
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(labels(), contains('Notes'));

    cable.phoneApps = const [_chrome, _gmail, _calendar, notes];
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(labels(), isNot(contains('Maps')));
  });

  test('a limit holds for a while, then the phone may try again', () async {
    var now = DateTime(2026, 12, 16, 9);
    viewModel.dispose();
    viewModel =
        DesktopViewModel(
            feature,
            taskPoll: const Duration(hours: 1),
            limitLasts: const Duration(minutes: 10),
            clock: () => now,
          )
          ..openWindow = (id, session) async {
            windows.add(id);
            return true;
          };
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    cable.appFeeds.single.emit(const FeedAppChanged(.shown));
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_maps),
      'com.google.maps',
    );
    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();

    final gmail = DesktopViewModel.windowId('ABC123', 'com.google.gmail');
    await launcher.open(_gmail);
    expect(windows, isNot(contains(gmail)));

    now = now.add(const Duration(minutes: 11));
    // The notice goes with the limit, before anyone tries again.
    expect(viewModel.turnedAwayOn('ABC123'), isNull);
    await launcher.open(_gmail);
    expect(windows, contains(gmail));
  });

  test('an app opened again while it goes back to the phone waits for '
      'that', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    final stopping = Completer<void>();
    cable.appFeeds.single.stopping = stopping.future;
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

    final closing = viewModel.windowClosed(id);
    final reopening = launcher.open(_chrome);
    await settle();
    expect(windows, [id], reason: 'not again until the first let go');

    stopping.complete();
    await closing;
    await reopening;
    expect(windows, [id, id]);
  });

  test(
    'an open waiting on a close opens nothing once Desktop is gone',
    () async {
      final launcher = await launch('ABC123', 'Pixel 9');
      await _openSession(
        viewModel,
        cable,
        () => launcher.open(_chrome),
        'com.android.chrome',
      );
      final stopping = Completer<void>();
      cable.appFeeds.single.stopping = stopping.future;
      final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

      final closing = viewModel.windowClosed(id);
      final reopening = launcher.open(_chrome);
      await settle();
      final gone = viewModel;
      viewModel = DesktopViewModel(feature, taskPoll: const Duration(hours: 1));
      gone.dispose();
      stopping.complete();
      await closing;
      await reopening;

      expect(windows, [id]);
      expect(cable.appFeeds, hasLength(1));
    },
  );

  test('two opens waiting on the same close make one window', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => launcher.open(_chrome),
      'com.android.chrome',
    );
    final stopping = Completer<void>();
    cable.appFeeds.single.stopping = stopping.future;
    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');

    final closing = viewModel.windowClosed(id);
    final first = launcher.open(_chrome);
    final second = launcher.open(_chrome);
    stopping.complete();
    await closing;
    await Future.wait([first, second]);

    expect(windows, [id, id]);
    expect(broughtForward, [id]);
  });

  test('a look that fails can be tried again', () async {
    cable.failApps = const FileSystemException('server file');

    final launcher = await launch('ABC123', 'Pixel 9');
    expect(launcher.state, isA<DesktopUnreachable>());

    await launcher.refresh();
    expect(launcher.state, isA<DesktopReady>());
  });

  test('a look at the phone that answers after the cable went is too '
      'late', () async {
    final launcher = await launch('ABC123', 'Pixel 9');
    launcher.search('ma');
    final gate = Completer<void>();
    cable.tasksGate = gate.future;
    viewModel.dispose();
    viewModel = DesktopViewModel(feature, taskPoll: Duration.zero)
      ..openWindow = (id, session) async => true;
    final polling = viewModel.launcherFor('ABC123', 'Pixel 9');
    launchers.add(polling);
    cable.tasksGate = null;
    await polling.refresh();
    polling.search('ma');

    cable.tasksGate = gate.future;
    unawaited(polling.start());
    await settle();
    cable.find(const []);
    await settle();
    await polling.open(_maps);
    gate.complete();
    await settle();

    expect(polling.state, isA<DesktopNeedsCable>());
    expect(polling.query, isEmpty, reason: 'the search went with the list');
    expect(launcher.query, 'ma');
  });

  test('a slow look at what is open isn\'t overtaken by the next', () async {
    viewModel.dispose();
    viewModel = DesktopViewModel(
      feature,
      taskPoll: const Duration(milliseconds: 5),
    )..openWindow = (id, session) async => true;
    final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
    launchers.add(launcher);
    await launcher.start();
    final gate = Completer<void>();
    cable.tasksGate = gate.future;
    final asked = cable.tasksAsked;

    await Future<void>.delayed(const Duration(milliseconds: 60));

    // A dozen polls came by; only the first asked the phone.
    expect(cable.tasksAsked - asked, 1);
    cable.tasksGate = null;
    gate.complete();
  });

  test('two launchers for two phones never mix', () async {
    final pixel = await launch('ABC123', 'Pixel 9');
    final tablet = await launch('elsewhere', 'Old tablet');

    expect(pixel.state, isA<DesktopReady>());
    expect(tablet.state, isA<DesktopNeedsCable>());
    expect(pixel.deviceId, 'ABC123');

    await pixel.open(_chrome);
    expect(windows, [
      DesktopViewModel.windowId('ABC123', 'com.android.chrome'),
    ]);
  });

  test('a launcher that goes stops looking at its phone', () async {
    final launcher = viewModel.launcherFor('ABC123', 'Pixel 9');
    final loading = launcher.refresh();
    launcher.dispose();
    await loading;

    expect(launcher.state, isA<DesktopLoading>());
  });
}

/// Opens an app and starts its window's session, as the window does once
/// it knows its size.
Future<AppWindowSession> _openSession(
  DesktopViewModel viewModel,
  FakeAppRoute cable,
  Future<void> Function() open,
  String packageName,
) async {
  await open();
  final session = viewModel.sessionFor(
    DesktopViewModel.windowId('ABC123', packageName),
  );
  if (session == null) {
    fail('The app should have a session');
  }

  await session.start(width: 2400, height: 1600, dpi: 320);
  return session;
}

/// A desktop that shows no window, only that it is there.
/// A desktop that shows every app it is given.
class _Host implements DesktopHost {
  final List<String> opened = [];

  @override
  Future<bool> openWindow(String id, AppWindowSession session) async {
    opened.add(id);
    return true;
  }

  @override
  Future<void> bringToFront(String id) async {}

  @override
  Future<void> close(String id) async {}
}

class _NoHost implements DesktopHost {
  @override
  Future<bool> openWindow(String id, AppWindowSession session) async => false;

  @override
  Future<void> bringToFront(String id) async {}

  @override
  Future<void> close(String id) async {}
}
