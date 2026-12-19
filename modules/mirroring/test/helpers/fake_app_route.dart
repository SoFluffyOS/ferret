import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';

import 'fakes.dart';

/// A cable that can open a phone's apps on displays of their own, and
/// put files and apps on it.
class FakeAppRoute extends FakeRoute
    implements AppDisplayRoute, DeviceFilesRoute {
  FakeAppRoute() : super('adb');

  final files = FakeDeviceFiles();

  @override
  DeviceFiles? filesFor(MirrorTarget target) => files;

  AppDisplaySupport support = const AppDisplaySupported();
  List<PhoneApp> phoneApps = const [];
  List<PhoneTask> openTasks = const [];
  final List<AppDisplayOptions> opened = [];
  final List<FakeFeed> appFeeds = [];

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

  /// Whether the phone brings an app to its front when asked.
  bool showsOnPhone = true;

  @override
  Future<bool> showOnPhone(MirrorTarget target, String packageName) async {
    shownOnPhone.add((packageName, appFeeds.last.stops));
    return showsOnPhone;
  }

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
