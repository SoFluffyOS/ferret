import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/bytes.dart';

const _target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9');

AppDisplayOptions _options(AppToShow app) => AppDisplayOptions(
  app: app,
  width: 2400,
  height: 1600,
  dpi: 320,
  codecs: const [.h264],
);

void main() {
  late Directory tools;
  late ScrcpyServerBundle bundle;

  setUp(() async {
    tools = await Directory.systemTemp.createTemp('scrcpy_app');
    final asset = File('assets/${ScrcpyRelease.serverFileName}');
    bundle = ScrcpyServerBundle(
      directory: () async => tools,
      load: () async => ByteData.sublistView(await asset.readAsBytes()),
    );
  });

  tearDown(() => tools.delete(recursive: true));

  group('ScrcpyServerOptions.forApp', () {
    test('makes a display of the window\'s size that gives the app back', () {
      final options = ScrcpyServerOptions.forApp(
        _options(const OpenApp('com.android.chrome')),
        scid: 0x1234,
      );

      expect(
        options.shellCommand,
        containsAll([
          'new_display=2400x1600/320',
          'flex_display=true',
          'vd_destroy_content=false',
          'vd_system_decorations=false',
          'vd_name=ferret-00001234',
          'keep_active=true',
          'log_level=warn',
          'display_ime_policy=hide',
          'audio=false',
        ]),
      );
    });

    test('lists apps without opening any socket', () {
      const options = ScrcpyServerOptions(scid: 1);

      expect(
        options.listAppsCommand,
        containsAll(['list_apps=true', 'video=false', 'control=false']),
      );
    });

    test('logs nothing that names an app on the phone', () {
      final app = ScrcpyServerOptions.forApp(
        _options(const OpenApp('com.android.chrome')),
        scid: 1,
      );
      const screen = ScrcpyServerOptions(scid: 1);

      expect(app.shellCommand, isNot(contains('log_level=info')));
      expect(app.listAppsCommand, isNot(contains('log_level=info')));
      expect(screen.shellCommand, contains('log_level=info'));
    });
  });

  group('ScrcpyFeed.app', () {
    late _AppAdb adb;
    late List<PhoneTask> open;

    /// What a look at the phone does instead of answering [open].
    Future<List<PhoneTask>> Function()? look;

    /// Whether each look asked the phone itself.
    late List<bool> freshLooks;

    /// When each look says the phone was asked, instead of when it was.
    DateTime? lookedAt;

    const chromeAlone = PhoneTask(
      taskId: 41,
      packageName: 'com.android.chrome',
      displayId: 0,
    );

    ScrcpyFeed feedFor(AppToShow app) => _stoppedAfter(
      ScrcpyFeed.app(
        target: _target,
        adb: adb,
        serverBundle: bundle,
        app: _options(app),
        tasks: ({required fresh}) async {
          freshLooks.add(fresh);
          final at = lookedAt ?? DateTime.now();
          final tasks = switch (look) {
            final answer? => await answer(),
            null => open,
          };
          return TaskLook(at: at, tasks: tasks);
        },
        appPollInterval: const Duration(milliseconds: 10),
        appArrivalTimeout: const Duration(milliseconds: 60),
        displayPoll: const Duration(milliseconds: 5),
        displayWait: const Duration(milliseconds: 500),
      ),
    );

    setUp(() {
      adb = _AppAdb();
      open = [];
      look = null;
      freshLooks = [];
      lookedAt = null;
    });

    test('opens the app on the display the server made', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.places.isNotEmpty);

      expect(feed.displayId, 7);
      expect(adb.control, ControlMessage.startApp('com.android.chrome'));
      expect(recorder.places, [AppPlace.opening]);

      open = [
        const PhoneTask(
          taskId: 41,
          packageName: 'com.android.chrome',
          displayId: 7,
        ),
      ];
      await _until(() => recorder.places.length == 2);
      expect(recorder.places.last, AppPlace.shown);

      open = [];
      await _until(() => recorder.places.length == 3);
      expect(recorder.places.last, AppPlace.left);

      await feed.stop();
    });

    test('moves a task that is open on the phone', () async {
      open = [chromeAlone];
      final feed = feedFor(const MoveTask(41, 'com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(
        () => adb.commands.any((command) => command.contains('move-stack')),
      );

      expect(adb.commands, contains('am display move-stack 41 7'));
      expect(adb.control, isEmpty);

      await feed.stop();
    });

    test('says when the app stayed on the phone', () async {
      final feed = feedFor(const OpenApp('com.example.phone_only'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.places.length == 2);

      expect(recorder.places, [AppPlace.opening, AppPlace.stayedOnPhone]);

      await feed.stop();
    });

    test('ends as busy when the phone\'s encoder could not start', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb
        ..say(
          r'[server] ERROR: Capture/encoding error: android.media.MediaCodec$CodecException: Error 0xfffffff4 (NO_MEMORY)',
        )
        ..endServer();

      await _until(() => recorder.end != null);
      expect(recorder.end, FeedEnd.busy);
    });

    test('ends as busy when the pictures stop before the server says its '
        'encoder had no room', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.closeVideo();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      adb
        ..say(
          r'[server] ERROR: Capture/encoding error: android.media.MediaCodec$CodecException: Error 0xfffffff4 (NO_MEMORY)',
        )
        ..endServer();

      await _until(() => recorder.end != null);
      expect(recorder.end, FeedEnd.busy);
    });

    test('another app on the display isn\'t the one asked for', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);
      open = [
        const PhoneTask(
          taskId: 50,
          packageName: 'com.example.other',
          displayId: 7,
        ),
      ];

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.places.length == 2);

      expect(recorder.places, [AppPlace.opening, AppPlace.stayedOnPhone]);
      await feed.stop();
    });

    test('a name that isn\'t a package never starts anything', () async {
      final feed = feedFor(const OpenApp('+com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.end != null);

      expect(recorder.end, FeedEnd.failed);
      expect(adb.control, isEmpty);
    });

    test('every stop waits for the same ending, move and clean-up '
        'included', () async {
      open = [chromeAlone];
      final feed = feedFor(const MoveTask(41, 'com.android.chrome'));
      _Recorder(feed);
      await _until(() => adb.connected);
      adb.display = 7;
      await _until(
        () => adb.commands.any((command) => command.contains('move-stack')),
      );

      final first = feed.stop();
      final second = feed.stop();
      await Future.wait([first, second]);

      expect(identical(first, second), isTrue);
      expect(adb.commands.last, startsWith('rm -f'));
    });

    test('a look that answers late can\'t say the app stayed', () async {
      final slow = Completer<List<PhoneTask>>();
      var looks = 0;
      look = () {
        looks++;
        return switch (looks) {
          1 => slow.future,
          _ => Future.value(const [
            PhoneTask(
              taskId: 41,
              packageName: 'com.android.chrome',
              displayId: 7,
            ),
          ]),
        };
      };
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => looks == 1);
      // Asked before the deadline, answered after it, with nothing there.
      await Future<void>.delayed(const Duration(milliseconds: 100));
      slow.complete(const []);
      await _until(() => recorder.places.length == 2);

      expect(recorder.places, [AppPlace.opening, AppPlace.shown]);
      await feed.stop();
    });

    test('a look shared from before the deadline can\'t say the app '
        'stayed', () async {
      lookedAt = DateTime.now();
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => freshLooks.isNotEmpty);
      // Asked well after the deadline, each answer still says it is a look
      // from before it.
      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(recorder.places, [AppPlace.opening]);

      lookedAt = null;
      open = const [
        PhoneTask(taskId: 41, packageName: 'com.android.chrome', displayId: 7),
      ];
      await _until(() => recorder.places.length == 2);

      expect(recorder.places, [AppPlace.opening, AppPlace.shown]);
      await feed.stop();
    });

    test('asks the phone itself before moving a task, then follows it with '
        'ordinary looks', () async {
      open = [chromeAlone];
      final feed = feedFor(const MoveTask(41, 'com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => freshLooks.length >= 2);

      expect(freshLooks.first, isTrue);
      expect(freshLooks.skip(1), everyElement(isFalse));
      await feed.stop();
    });

    test('a phone that keeps not saying what is open ends the feed', () async {
      look = () => Future.error(const AdbException('device offline'));
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.end != null);

      expect(recorder.end, FeedEnd.failed);
      expect(recorder.places, [AppPlace.opening]);
    });

    test('a task that shares its root by now isn\'t moved', () async {
      open = const [
        PhoneTask(
          taskId: 41,
          packageName: 'com.android.chrome',
          displayId: 0,
          sharesRoot: true,
        ),
        PhoneTask(
          taskId: 42,
          rootTaskId: 41,
          packageName: 'com.google.maps',
          displayId: 0,
          sharesRoot: true,
        ),
      ];
      final feed = feedFor(const MoveTask(41, 'com.android.chrome'));
      final recorder = _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => recorder.places.length == 2);

      expect(recorder.places, [AppPlace.opening, AppPlace.stayedOnPhone]);
      expect(
        adb.commands.any((command) => command.contains('move-stack')),
        isFalse,
      );
      await feed.stop();
    });

    test('a feed stopped while the task is looked at moves nothing', () async {
      final answer = Completer<List<PhoneTask>>();
      var looks = 0;
      look = () {
        looks++;
        return answer.future;
      };
      final feed = feedFor(const MoveTask(41, 'com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      await _until(() => looks == 1);
      final stopping = feed.stop();
      answer.complete([chromeAlone]);
      await stopping;

      expect(
        adb.commands.any((command) => command.contains('move-stack')),
        isFalse,
      );
    });

    test('keeps the window\'s size sent before the sockets, and lets go of '
        'input from then', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);
      (feed.control as DisplayResizing).resizeDisplay(1200, 800);
      feed.control?.press(.back);
      (feed.control as DisplayPowerControl).setDisplayPower(on: false);

      await _until(() => adb.connected);
      await pumpEventQueue();

      expect(adb.control, [
        ...ControlMessage.resizeDisplay(1200, 800),
        ...ControlMessage.setDisplayPower(on: false),
      ]);

      await feed.stop();
    });

    test('a new density waits for the display, names its dpi each time, '
        'and is taken off before the display goes', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      feed.setDisplayDensity(320);
      feed.setDisplayDensity(160);
      await pumpEventQueue();
      expect(adb.commands.where((line) => line.startsWith('wm ')), isEmpty);

      adb.display = 7;
      await _until(() => adb.commands.contains('wm density 160 -d 7'));

      // Back on the first screen: its dpi again, by name, as a resize
      // may have moved what a reset would go back to.
      (feed.control as DisplayResizing).resizeDisplay(1200, 800);
      feed.setDisplayDensity(320);
      await _until(() => adb.commands.contains('wm density 320 -d 7'));
      await feed.stop();

      expect(adb.commands.where((line) => line.startsWith('wm ')), [
        'wm density 160 -d 7',
        'wm density 320 -d 7',
        'wm density reset -d 7',
      ]);
    });

    test('a density change the phone fails is tried again', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);
      adb.failingWm = 1;

      await _until(() => adb.connected);
      adb.display = 7;
      feed.setDisplayDensity(160);
      await _until(
        () =>
            adb.commands
                .where((line) => line == 'wm density 160 -d 7')
                .length ==
            2,
      );

      // Taken now: asked again, it isn't sent again.
      feed.setDisplayDensity(160);
      await pumpEventQueue();
      expect(
        adb.commands.where((line) => line == 'wm density 160 -d 7'),
        hasLength(2),
      );
      await feed.stop();
    });

    test('a density change that may have gone is sent again when asked '
        'back', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      feed.setDisplayDensity(160);
      await _until(() => adb.commands.contains('wm density 160 -d 7'));

      // 320 times out every time: the phone may have taken it.
      adb.failingWm = ScrcpyFeed.densityAttempts;
      feed.setDisplayDensity(320);
      await _until(
        () =>
            adb.commands
                .where((line) => line == 'wm density 320 -d 7')
                .length ==
            ScrcpyFeed.densityAttempts,
      );

      feed.setDisplayDensity(160);
      await _until(
        () =>
            adb.commands
                .where((line) => line == 'wm density 160 -d 7')
                .length ==
            2,
      );
      await feed.stop();

      expect(
        adb.commands.where((line) => line.startsWith('wm ')).last,
        'wm density reset -d 7',
      );
    });

    test('a density that may have gone is taken off when the display '
        'goes', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      adb.failingWm = ScrcpyFeed.densityAttempts;
      feed.setDisplayDensity(160);
      await _until(
        () =>
            adb.commands
                .where((line) => line == 'wm density 160 -d 7')
                .length ==
            ScrcpyFeed.densityAttempts,
      );
      await feed.stop();

      expect(
        adb.commands.where((line) => line.startsWith('wm ')).last,
        'wm density reset -d 7',
      );
    });

    test('a phone that never answers about density keeps no window from '
        'closing for long', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      adb.display = 7;
      feed.setDisplayDensity(160);
      await _until(() => adb.commands.contains('wm density 160 -d 7'));
      adb.hangingWm = true;
      feed.setDisplayDensity(240);
      await _until(() => adb.commands.contains('wm density 240 -d 7'));

      final closing = Stopwatch()..start();
      await feed.stop();

      expect(closing.elapsed, lessThan(const Duration(seconds: 4)));
    });

    test('a locked phone ends it before anything starts', () async {
      adb.lockShowing = true;
      final feed = feedFor(const OpenApp('com.android.chrome'));
      final events = _Recorder(feed);

      await _until(() => events.end != null);
      expect(events.end, FeedEnd.phoneLocked);
      expect(adb.started, isFalse);
    });

    test('resizes its display with the window', () async {
      final feed = feedFor(const OpenApp('com.android.chrome'));
      _Recorder(feed);

      await _until(() => adb.connected);
      (feed.control as DisplayResizing).resizeDisplay(1200, 800);
      await pumpEventQueue();

      expect(adb.control, ControlMessage.resizeDisplay(1200, 800));

      await feed.stop();
    });
  });
}

/// Every event of [feed], kept: a feed is listened to once.
class _Recorder {
  _Recorder(MirrorFeed feed) {
    feed.events.listen(_events.add);
  }

  final List<FeedEvent> _events = [];

  List<AppPlace> get places => [
    for (final event in _events)
      if (event case FeedAppChanged(:final place)) place,
  ];

  FeedEnd? get end {
    for (final event in _events) {
      if (event case FeedEnded(:final reason)) {
        return reason;
      }
    }

    return null;
  }
}

Future<void> _until(bool Function() isTrue) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!isTrue()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Waited too long');
    }

    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

/// adb with a scrcpy server that answers: the video socket starts the way
/// an emulator's did, and what is written on the control socket is kept.
class _AppAdb implements AdbBridge {
  final StreamController<String> _lines = .new();
  final Completer<void> _done = .new();
  final List<String> commands = [];
  List<int> control = [];

  /// The display the server made, once it made it.
  int? display;
  String _displayName = '';
  int _dialed = 0;
  bool connected = false;

  void say(String line) => _lines.add(line);

  /// How many `wm` commands fail before one goes.
  int failingWm = 0;

  /// Every `wm` command from now on waits out its timeout.
  bool hangingWm = false;

  /// Whether the phone's lock screen shows.
  bool lockShowing = false;

  /// Whether the server was started at all.
  bool started = false;

  final StreamController<Uint8List> _video = .new();

  /// The video socket closes while the server goes on, for a moment.
  void closeVideo() => unawaited(_video.close());

  void endServer() {
    if (!_done.isCompleted) {
      _done.complete();
      unawaited(_video.close());
    }
  }

  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    bool Function()? isCancelled,
    CopyProgress? onProgress,
  }) async {}

  @override
  Future<AdbShell> startShell(String serial, List<String> command) async {
    started = true;
    for (final option in command) {
      if (option.startsWith('vd_name=')) {
        _displayName = option.substring('vd_name='.length);
      }
    }

    return AdbShell(lines: _lines.stream, done: _done.future, kill: endServer);
  }

  @override
  Future<AdbConnection?> open(String serial, String socketName) async {
    _dialed++;
    if (_dialed == 1) {
      _video.add(emulatorHandshake);
      return _Connection(_video.stream, (_) {});
    }

    connected = true;
    return _Connection(const Stream.empty(), (bytes) {
      control = [...control, ...bytes];
    });
  }

  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) async {
    commands.add(command.join(' '));
    if (command.first == 'wm' && hangingWm) {
      await Future<void>.delayed(timeout ?? const Duration(seconds: 20));
      throw const AdbException('timed out');
    }

    if (command.first == 'wm' && failingWm > 0) {
      failingWm--;
      throw const AdbException('wm failed');
    }

    if (command.join(' ') == 'dumpsys window policy') {
      return 'KeyguardServiceDelegate\n  showing=$lockShowing\n';
    }

    if (command.join(' ') == 'dumpsys display') {
      return switch (display) {
        final id? =>
          'mBaseDisplayInfo=DisplayInfo{"$_displayName", '
              'displayId $id, FLAG_PRESENTATION}',
        null => 'mBaseDisplayInfo=DisplayInfo{"Built-in Screen", displayId 0}',
      };
    }

    return '';
  }

  @override
  Future<void> release(String serial, String socketName) async {}

  @override
  Future<List<AdbDevice>> devices() async => const [];

  @override
  Future<AdbResult> pair(String address, String code) async =>
      const AdbResult(succeeded: false, message: '');

  @override
  Future<AdbResult> connect(String address) async =>
      const AdbResult(succeeded: false, message: '');

  @override
  Future<void> disconnect(String address) async {}
}

class _Connection implements AdbConnection {
  _Connection(Stream<Uint8List> input, this._onAdd)
    : input = input.asBroadcastStream();

  @override
  final Stream<Uint8List> input;
  final void Function(List<int> bytes) _onAdd;

  @override
  void add(List<int> bytes) => _onAdd(bytes);

  @override
  void close() {}
}

/// Stops [feed] when its test ends, even one that fails first.
ScrcpyFeed _stoppedAfter(ScrcpyFeed feed) {
  addTearDown(feed.stop);
  return feed;
}
