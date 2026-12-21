import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';

import 'fakes.dart';

/// A cable that can open a phone's apps on displays of their own, and
/// put files and apps on it.
class FakeAppRoute extends FakeRoute
    implements AppDisplayRoute, AppClosingRoute, DeviceFilesRoute, SoundRoute {
  FakeAppRoute() : super('adb');

  final files = FakeDeviceFiles();

  @override
  DeviceFiles? filesFor(MirrorTarget target) => files;

  AppDisplaySupport support = const AppDisplaySupported();
  List<PhoneApp> phoneApps = const [];
  List<PhoneTask> openTasks = const [];
  final List<AppDisplayOptions> opened = [];
  final List<FakeFeed> appFeeds = [];

  /// Every run of a phone's sound alone, in order.
  final List<FakeFeed> soundFeeds = [];

  /// The phones paused, by id.
  final List<String> paused = [];

  @override
  Future<bool> pausePlayback(MirrorTarget target) async {
    paused.add(target.id);
    return true;
  }

  @override
  Future<MirrorFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  ) async {
    final feed = FakeFeed(target);
    soundFeeds.add(feed);
    return feed;
  }

  /// Throws from [apps] once, as adb failing midway does.
  Object? failApps;

  /// What [tasks] waits for, for a phone slow to answer.
  Future<void>? tasksGate;

  @override
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target) async =>
      support;

  @override
  Future<List<PhoneApp>> apps(MirrorTarget target) async {
    if (failApps case final error?) {
      failApps = null;
      throw error;
    }

    return phoneApps;
  }

  /// How many times [tasks] was asked.
  int tasksAsked = 0;

  /// The apps brought to the phone's front, with how many times their
  /// display had been asked to stop by then.
  final List<(String, int)> shownOnPhone = [];

  /// Whether the phone is locked.
  bool locked = false;

  @override
  Future<bool> isLocked(MirrorTarget target) async => locked;

  /// Whether the phone brings an app to its front when asked.
  bool showsOnPhone = true;

  @override
  Future<bool> showOnPhone(MirrorTarget target, String packageName) async {
    shownOnPhone.add((packageName, appFeeds.last.stops));
    return showsOnPhone;
  }

  /// What was closed on the phone, as the adb shell would be asked:
  /// `close <package>` with how many times its display had been asked to
  /// stop by then, `task <root>`, `force-stop <package>`.
  final List<String> closed = [];

  @override
  Future<bool> closeApp(MirrorTarget target, String packageName) async {
    final stops = switch (appFeeds) {
      [..., final last] => last.stops,
      _ => 0,
    };
    closed.add('close $packageName after $stops stops');
    return true;
  }

  @override
  Future<bool> closeTask(MirrorTarget target, PhoneTask task) async {
    closed.add('task ${task.rootTaskId}');
    openTasks = [
      for (final open in openTasks)
        if (open.rootTaskId != task.rootTaskId) open,
    ];
    return true;
  }

  @override
  Future<bool> forceStop(MirrorTarget target, String packageName) async {
    closed.add('force-stop $packageName');
    return true;
  }

  @override
  Future<Set<String>> launcherPackages(MirrorTarget target) async => {
    for (final app in phoneApps) app.packageName,
  };

  @override
  Future<List<PhoneTask>> tasks(MirrorTarget target) async {
    tasksAsked++;
    await tasksGate;
    return openTasks;
  }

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
