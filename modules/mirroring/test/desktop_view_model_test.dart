import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

/// A cable that can open a phone's apps on displays of their own.
class _AppRoute extends FakeRoute implements AppDisplayRoute {
  _AppRoute() : super('adb');

  AppDisplaySupport support = const AppDisplaySupported();
  List<PhoneApp> phoneApps = const [];
  List<PhoneTask> openTasks = const [];
  final List<AppDisplayOptions> opened = [];
  final List<FakeFeed> appFeeds = [];

  @override
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target) async =>
      support;

  @override
  Future<List<PhoneApp>> apps(MirrorTarget target) async => phoneApps;

  @override
  Future<List<PhoneTask>> tasks(MirrorTarget target) async => openTasks;

  @override
  Future<MirrorFeed> openApp(
    MirrorTarget target,
    AppDisplayOptions options,
  ) async {
    opened.add(options);
    final feed = FakeFeed(target, control: FakeControl());
    appFeeds.add(feed);
    return feed;
  }
}

const _chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
const _maps = PhoneApp(packageName: 'com.google.maps', label: 'Maps');
const _gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');
const _calendar = PhoneApp(
  packageName: 'com.google.calendar',
  label: 'Google Calendar',
);

void main() {
  late _AppRoute cable;
  late MirroringFeature feature;
  late DesktopViewModel viewModel;
  late List<String> windows;
  late List<String> broughtForward;
  late List<String> closed;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() async {
    cable = _AppRoute()..phoneApps = const [_maps, _chrome, _gmail, _calendar];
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

  tearDown(() async {
    viewModel.dispose();
    await feature.stop();
  });

  test('lists the phone\'s apps by name, and what is open on it', () async {
    cable.openTasks = const [
      PhoneTask(taskId: 12, packageName: 'com.google.maps', displayId: 0),
      PhoneTask(taskId: 30, packageName: 'com.android.chrome', displayId: 4),
    ];

    await viewModel.openLauncher('ABC123', 'Pixel 9');

    final state = viewModel.state as DesktopReady;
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

    await viewModel.openLauncher('ABC123', 'Pixel 9');

    expect((viewModel.state as DesktopReady).onPhone, isEmpty);
  });

  test('search finds names that start with it first', () async {
    await viewModel.openLauncher('ABC123', 'Pixel 9');

    viewModel.search('ca');

    expect(viewModel.results, [_calendar]);

    viewModel.search('g');
    expect(viewModel.results, [_gmail, _calendar]);

    viewModel.search('com.google.m');
    expect(viewModel.results, [_maps]);
  });

  test('without a cable it asks for one', () async {
    await viewModel.openLauncher('elsewhere', 'Old tablet');

    expect(viewModel.state, isA<DesktopNeedsCable>());
  });

  test('says which Android a phone older than 10 has', () async {
    cable.support = const AppDisplayNeedsAndroid10(28);

    await viewModel.openLauncher('ABC123', 'Pixel 9');

    expect((viewModel.state as DesktopNeedsAndroid10).androidVersion, '9');
  });

  test('opens an app in a window of its own, once, and remembers it as '
      'recent', () async {
    await viewModel.openLauncher('ABC123', 'Pixel 9');

    await viewModel.open(_chrome);
    await viewModel.open(_chrome);

    final id = DesktopViewModel.windowId('ABC123', 'com.android.chrome');
    expect(windows, [id]);
    expect(broughtForward, [id]);
    expect(viewModel.isOpen(_chrome), isTrue);
    expect(viewModel.recent, [_chrome]);
  });

  test('moves a task from the phone\'s screen rather than opening it '
      'again', () async {
    await viewModel.openLauncher('ABC123', 'Pixel 9');
    final session = await _openSession(viewModel, cable, () {
      return viewModel.moveFromPhone(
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
    await viewModel.openLauncher('ABC123', 'Pixel 9');

    await viewModel.setFavourite(_gmail, favourite: true);

    expect(viewModel.favourites, [_gmail]);
    expect(viewModel.isFavourite(_gmail), isTrue);
    expect(feature.settings.desktopFavourites('other'), isEmpty);

    await viewModel.setFavourite(_gmail, favourite: false);
    expect(viewModel.favourites, isEmpty);
  });

  test('a phone whose encoder says no learns its limit, and the next app '
      'past it is turned away before it starts', () async {
    await viewModel.openLauncher('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => viewModel.open(_chrome),
      'com.android.chrome',
    );
    await _openSession(
      viewModel,
      cable,
      () => viewModel.open(_maps),
      'com.google.maps',
    );

    cable.appFeeds.last.emit(const FeedEnded(.busy));
    await settle();

    final mapsId = DesktopViewModel.windowId('ABC123', 'com.google.maps');
    expect(closed, [mapsId]);
    expect(viewModel.isOpen(_maps), isFalse);
    expect(viewModel.limitReachedFor, 'Maps');

    await viewModel.open(_gmail);
    expect(cable.opened, hasLength(2));
    expect(viewModel.limitReachedFor, 'Gmail');
  });

  test('an app closed on the phone closes its window', () async {
    await viewModel.openLauncher('ABC123', 'Pixel 9');
    await _openSession(
      viewModel,
      cable,
      () => viewModel.open(_chrome),
      'com.android.chrome',
    );

    cable.appFeeds.single
      ..emit(const FeedAppChanged(.shown))
      ..emit(const FeedAppChanged(.left));
    await settle();

    expect(closed, [DesktopViewModel.windowId('ABC123', 'com.android.chrome')]);
    expect(cable.appFeeds.single.stops, 1);
  });
}

/// Opens an app and starts its window's session, as the window does once
/// it knows its size.
Future<AppWindowSession> _openSession(
  DesktopViewModel viewModel,
  _AppRoute cable,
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
