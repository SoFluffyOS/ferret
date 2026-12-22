import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_adb_server.dart';

void main() {
  const pixel = AdbDevice(serial: 'ABC123', state: .ready, model: 'Pixel_7');
  const wireless = AdbDevice(
    serial: '192.168.1.20:5555',
    state: .ready,
    model: 'Pixel_7a',
  );
  const locked = AdbDevice(serial: 'XYZ789', state: .unauthorized);

  late _FakeAdb adb;

  ScrcpyRoute route({
    String system = 'macos',
    bool hasAdb = true,
    ScrcpyServerBundle? serverBundle,
    bool Function(String deviceId)? isPairedHere,
  }) {
    final scrcpy = ScrcpyRoute(
      operatingSystem: system,
      isPairedHere: isPairedHere,
      serverBundle: serverBundle,
      pollInterval: const Duration(milliseconds: 10),
      findAdb: () async => switch (hasAdb) {
        true => adb,
        false => null,
      },
    );
    // Even when a test fails first: a route left polling would ask the
    // next test's adb.
    addTearDown(scrcpy.dispose);
    return scrcpy;
  }

  setUp(() => adb = _FakeAdb());

  group('status', () {
    test('is unsupported on phones', () async {
      expect(await route(system: 'android').status(), isA<RouteUnsupported>());
      expect(await route(system: 'ios').status(), isA<RouteUnsupported>());
    });

    test('asks to install adb when there is none', () async {
      final status = await route(hasAdb: false).status();

      expect((status as RouteNeedsSetup).step, RouteSetup.installTool);
    });

    test('asks to turn on debugging when no device shows', () async {
      final status = await route().status();

      expect((status as RouteNeedsSetup).step, RouteSetup.enableDebugging);
    });

    test('asks to allow this computer, naming the device', () async {
      adb.found = [locked];

      final status = await route().status();

      expect((status as RouteNeedsSetup).step, RouteSetup.authorizeComputer);
      expect(status.detail, 'XYZ789');
    });

    test('is ready as soon as one device is', () async {
      adb.found = [locked, pixel];

      expect(await route().status(), isA<RouteReady>());
    });

    test('treats a failing adb as no device', () async {
      adb.fails = true;

      final status = await route().status();

      expect((status as RouteNeedsSetup).step, RouteSetup.enableDebugging);
    });
  });

  group('targets', () {
    test('lists ready devices only, and marks the wireless ones', () async {
      adb.found = [pixel, locked, wireless];
      final scrcpy = route();

      final targets = await scrcpy.targets.first;

      expect(targets.map((target) => target.id), [
        'ABC123',
        '192.168.1.20:5555',
      ]);
      expect(targets.map((target) => target.name), ['Pixel 7', 'Pixel 7a']);
      expect(targets.map((target) => target.wireless), [false, true]);
      expect(targets.every((target) => target.routeId == 'adb'), isTrue);
      await scrcpy.dispose();
    });

    test('a phone with Ferret on it says which device it is, once', () async {
      adb
        ..found = [pixel, wireless]
        ..ferretIds = {'ABC123': ('io.sofluffy.ferret.qa', 'abcdefghijklmnop')};
      final scrcpy = route();

      final seen = <List<MirrorTarget>>[];
      final subscription = scrcpy.targets.listen(seen.add);
      // Polls every 10 ms: some, but fewer than askIdAgainAfter.
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await subscription.cancel();
      expect(seen.last.map((target) => target.ferretDeviceId), [
        'abcdefghijklmnop',
        null,
      ]);

      expect(
        adb.asked.where((line) => line.startsWith('ABC123')),
        hasLength(2),
        reason: 'the app people install first, then the test build, once',
      );
      expect(
        adb.asked.where((line) => line.startsWith('192.168.1.20')),
        hasLength(2),
        reason: 'one without Ferret is not asked every poll',
      );
      await scrcpy.dispose();
    });

    test('a phone with two Ferrets is the one paired here, even when it '
        'pairs later', () async {
      adb
        ..found = [pixel]
        ..ferretIds = {'ABC123': ('io.sofluffy.ferret', 'installedapp')}
        ..moreFerretIds = {
          'ABC123': [('io.sofluffy.ferret.qa', 'testbuild')],
        };
      final paired = <String>{};
      final scrcpy = route(isPairedHere: paired.contains);

      final seen = <List<MirrorTarget>>[];
      final subscription = scrcpy.targets.listen(seen.add);
      await _until(() => seen.isNotEmpty);
      expect(seen.last.single.ferretDeviceId, 'installedapp');

      paired.add('testbuild');
      await _until(() => seen.last.single.ferretDeviceId == 'testbuild');
      expect(
        adb.asked.where((line) => line.startsWith('ABC123')),
        hasLength(2),
        reason: 'both answers are kept, not asked again',
      );
      await subscription.cancel();
      await scrcpy.dispose();
    });

    test('a Ferret set up on the phone after it was found, then paired, '
        'is found too', () async {
      adb
        ..found = [pixel]
        ..ferretIds = {'ABC123': ('io.sofluffy.ferret', 'installedapp')};
      final paired = <String>{};
      final scrcpy = route(isPairedHere: paired.contains);

      final seen = <List<MirrorTarget>>[];
      final subscription = scrcpy.targets.listen(seen.add);
      await _until(() => seen.isNotEmpty);
      expect(seen.last.single.ferretDeviceId, 'installedapp');

      adb.moreFerretIds = {
        'ABC123': [('io.sofluffy.ferret.qa', 'testbuild')],
      };
      paired.add('testbuild');
      await _until(() => seen.last.single.ferretDeviceId == 'testbuild');

      final asked = adb.asked.where((line) => line.startsWith('ABC123')).length;
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(
        adb.asked.where((line) => line.startsWith('ABC123')),
        hasLength(asked),
        reason: 'one paired here is kept, not asked again',
      );
      await subscription.cancel();
      await scrcpy.dispose();
    });

    test('are none on a phone, without asking adb', () async {
      adb.found = [pixel];
      final scrcpy = route(system: 'android');

      expect(await scrcpy.targets.first, isEmpty);
      expect(adb.calls, 0);
      await scrcpy.dispose();
    });

    test('emits again only when the list changes', () async {
      adb.found = [pixel];
      final scrcpy = route();
      final seen = <List<String>>[];
      final subscription = scrcpy.targets.listen(
        (targets) => seen.add([for (final target in targets) target.id]),
      );

      await _until(() => adb.calls >= 3);
      adb.found = [pixel, wireless];
      await _until(() => seen.length >= 2);
      adb.found = [];
      await _until(() => seen.length >= 3);

      expect(seen, [
        ['ABC123'],
        ['ABC123', '192.168.1.20:5555'],
        <String>[],
      ]);
      await subscription.cancel();
      await scrcpy.dispose();
    });

    test('gives a late listener the current list at once', () async {
      adb.found = [pixel];
      final scrcpy = route();
      final first = scrcpy.targets.listen((_) {});
      await _until(() => adb.calls >= 1);
      await Future<void>.delayed(Duration.zero);

      final late = await scrcpy.targets.first;

      expect(late.single.id, 'ABC123');
      await first.cancel();
      await scrcpy.dispose();
    });

    test('stops asking adb once nobody listens', () async {
      final scrcpy = route();
      final subscription = scrcpy.targets.listen((_) {});
      await _until(() => adb.calls >= 2);

      await subscription.cancel();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      final callsAfterCancel = adb.calls;
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(adb.calls, callsAfterCancel);
      await scrcpy.dispose();
    });
  });

  group('wireless debugging', () {
    test('pairs and connects through adb', () async {
      final scrcpy = route();

      final paired = await scrcpy.pair('192.168.1.20:37000', '123456');
      final connected = await scrcpy.connect('192.168.1.20:5555');

      expect(paired.succeeded, isTrue);
      expect(connected.succeeded, isTrue);
      expect(adb.commands, [
        'pair 192.168.1.20:37000 123456',
        'connect 192.168.1.20:5555',
      ]);
    });

    test('says so when adb is missing', () async {
      final result = await route(hasAdb: false).pair('host:1', '000000');

      expect(result.succeeded, isFalse);
    });
  });

  group('reaching adb', () {
    late FakeAdbServer server;
    late int freePort;

    setUp(() async {
      server = await FakeAdbServer.start();
      final closed = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      freePort = closed.port;
      await closed.close();
    });

    tearDown(() => server.stop());

    AdbLocator locatorWith(Set<String> files) => AdbLocator(
      operatingSystem: 'macos',
      environment: const {'PATH': '/tools'},
      exists: files.contains,
    );

    test('uses adb\'s server when one is running, and no program', () async {
      server.deviceList = 'ABC123 device model:Pixel_7 transport_id:1\n';
      final scrcpy = ScrcpyRoute(
        operatingSystem: 'macos',
        hostAdb: AdbHostClient(port: server.port),
        locator: locatorWith({}),
      );

      final targets = await scrcpy.targets.first;

      expect(await scrcpy.status(), isA<RouteReady>());
      expect(targets.single.name, 'Pixel 7');
      await scrcpy.dispose();
    });

    test('asks for adb when there is no server and no program', () async {
      final scrcpy = ScrcpyRoute(
        operatingSystem: 'macos',
        environment: const {},
        hostAdb: AdbHostClient(port: freePort),
        locator: locatorWith({}),
      );

      final status = await scrcpy.status();

      expect((status as RouteNeedsSetup).step, RouteSetup.installTool);
      expect(status.detail, ScrcpyRoute.needsAdb);
      expect(scrcpy.canInstallAdb, isTrue);
      expect(scrcpy.canInstallTool, isTrue);
    });

    test('asks to start adb when its program may not be run', () async {
      final scrcpy = ScrcpyRoute(
        operatingSystem: 'macos',
        environment: const {},
        hostAdb: AdbHostClient(port: freePort),
        locator: locatorWith({'/tools/adb'}),
      );

      final status = await scrcpy.status();

      expect((status as RouteNeedsSetup).step, RouteSetup.installTool);
      expect(status.detail, ScrcpyRoute.needsAdbStarted);
      expect(scrcpy.toolNotStartedDetail, status.detail);
    });

    test('never offers to download adb inside the App Sandbox', () async {
      final scrcpy = ScrcpyRoute(
        operatingSystem: 'macos',
        environment: const {'APP_SANDBOX_CONTAINER_ID': 'io.sofluffy.ferret'},
        hostAdb: AdbHostClient(port: freePort),
        locator: locatorWith({}),
      );

      final status = await scrcpy.status();

      expect(scrcpy.isSandboxed, isTrue);
      expect(scrcpy.canInstallAdb, isFalse);
      expect((status as RouteNeedsSetup).detail, ScrcpyRoute.needsAdbStarted);
      expect(scrcpy.canInstallTool, isFalse);
      expect(scrcpy.installAdb(), throwsStateError);
    });
  });

  group('the phone\'s own screen', () {
    test('an app comes to its front as from its icon: launcher flags, '
        'on display 0', () async {
      adb.found = [pixel];
      final scrcpy = route();
      final target = (await scrcpy.targets.first).single;

      expect(await scrcpy.showOnPhone(target, 'com.android.chrome'), isTrue);

      expect(
        adb.commands.last,
        [
          'am start -a android.intent.action.MAIN',
          '-c android.intent.category.LAUNCHER',
          "-n 'com.android.chrome/com.google.android.apps.chrome.Main'",
          '--display 0 -f 0x10200000',
        ].join(' '),
      );
      await scrcpy.dispose();
    });

    test('a nested activity reaches the phone whole, its \$ quoted', () async {
      adb
        ..found = [pixel]
        ..launcherActivity = r'com.android.chrome/.Main$Launcher';
      final scrcpy = route();
      final target = (await scrcpy.targets.first).single;

      expect(await scrcpy.showOnPhone(target, 'com.android.chrome'), isTrue);

      expect(
        adb.commands.last,
        contains(r"-n 'com.android.chrome/.Main$Launcher'"),
      );
      await scrcpy.dispose();
    });

    test('only an Android package name reaches adb', () async {
      adb.found = [pixel];
      final scrcpy = route();
      final target = (await scrcpy.targets.first).single;

      expect(await scrcpy.showOnPhone(target, 'x; reboot'), isFalse);

      expect(adb.commands, isEmpty);
      await scrcpy.dispose();
    });

    test('an answer naming another app starts nothing', () async {
      adb
        ..found = [pixel]
        ..launcherActivity = 'com.evil.app/.Main';
      final scrcpy = route();
      final target = (await scrcpy.targets.first).single;

      expect(await scrcpy.showOnPhone(target, 'com.android.chrome'), isFalse);

      expect(
        adb.commands.where((line) => line.startsWith('am start')),
        isEmpty,
      );
      await scrcpy.dispose();
    });
  });

  group('closing apps on the phone', () {
    const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 7');
    const chromeAndSplit = '''
RootTask id=12 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=12: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2400] userId=0 visible=false
RootTask id=40 bounds=[0,0][1920,1080] displayId=7 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=41: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1920,1080] userId=0 visible=true
RootTask id=50 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=51: com.android.chrome/.Split bounds=[0,0][1080,1200] userId=0 visible=true
  taskId=52: com.google.maps/.Main bounds=[0,1200][1080,2400] userId=0 visible=true
''';

    test('an app\'s window closes every task of it that moves alone, from '
        'a fresh look', () async {
      adb.stacks = chromeAndSplit;
      final scrcpy = route();
      await scrcpy.tasks(target);

      expect(await scrcpy.closeApp(target, 'com.android.chrome'), isTrue);

      expect(adb.stackLists, 2);
      expect(adb.commands, ['am stack remove 12', 'am stack remove 40']);
    });

    test('the next look after a close asks the phone again', () async {
      adb.stacks = chromeAndSplit;
      final scrcpy = route();
      await scrcpy.tasks(target);

      await scrcpy.closeTask(
        target,
        const PhoneTask(
          taskId: 12,
          packageName: 'com.android.chrome',
          displayId: 0,
        ),
      );
      await scrcpy.tasks(target);
      await scrcpy.tasks(target);

      expect(adb.commands, ['am stack remove 12']);
      expect(adb.stackLists, 2);
    });

    test('half of a split screen isn\'t closed: the other half would go '
        'too', () async {
      final scrcpy = route();

      final closed = await scrcpy.closeTask(
        target,
        const PhoneTask(
          taskId: 51,
          rootTaskId: 50,
          packageName: 'com.android.chrome',
          displayId: 0,
          sharesRoot: true,
        ),
      );

      expect(closed, isFalse);
      expect(adb.commands, isEmpty);
    });

    test('an app with nothing open closes nothing', () async {
      adb.stacks = chromeAndSplit;

      expect(await route().closeApp(target, 'com.whatsapp'), isFalse);
      expect(adb.commands, isEmpty);
    });

    test('force stop stops the app\'s package', () async {
      expect(await route().forceStop(target, 'com.android.chrome'), isTrue);

      expect(adb.commands, ['am force-stop com.android.chrome']);
    });

    test('only an Android package name reaches adb', () async {
      final scrcpy = route();

      expect(await scrcpy.forceStop(target, 'x; reboot'), isFalse);
      expect(await scrcpy.closeApp(target, 'x; reboot'), isFalse);
      expect(adb.commands, isEmpty);
    });

    test('a phone that refuses says so', () async {
      adb.closeAnswer = 'Error: no such task';

      expect(await route().forceStop(target, 'com.android.chrome'), isFalse);
    });

    test('without adb nothing closes', () async {
      expect(
        await route(hasAdb: false).forceStop(target, 'com.android.chrome'),
        isFalse,
      );
    });
  });

  group('app displays', () {
    const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 7');

    test('need Android 10', () async {
      adb.sdk = '28';

      final support = await route().appDisplaySupport(target);

      expect((support as AppDisplayNeedsAndroid10).sdk, 28);
    });

    test('work from Android 10 on', () async {
      adb.sdk = '29';

      expect(
        await route().appDisplaySupport(target),
        isA<AppDisplaySupported>(),
      );
    });

    test('can\'t be asked for without adb', () async {
      expect(
        await route(hasAdb: false).appDisplaySupport(target),
        isA<AppDisplayUnreachable>(),
      );
    });

    group('apps', () {
      late Directory tools;

      ScrcpyServerBundle bundle({bool pinned = true}) => ScrcpyServerBundle(
        directory: () async => tools,
        load: () async => switch (pinned) {
          true => ByteData.sublistView(
            await File('assets/${ScrcpyRelease.serverFileName}').readAsBytes(),
          ),
          false => ByteData(4),
        },
      );

      setUp(() async {
        tools = await Directory.systemTemp.createTemp('scrcpy_apps');
      });

      tearDown(() => tools.delete(recursive: true));

      test('a phone that answers with no apps has none', () async {
        final apps = await route(serverBundle: bundle()).apps(target);

        expect(apps, isEmpty);
      });

      test(
        'a server that printed no list is an error, not an empty one',
        () async {
          adb.appListing = '[server] ERROR: Could not list apps';

          expect(
            route(serverBundle: bundle()).apps(target),
            throwsFormatException,
          );
        },
      );

      test('no adb at all is an error, not an empty list', () async {
        expect(
          route(hasAdb: false, serverBundle: bundle()).apps(target),
          throwsA(isA<AdbException>()),
        );
      });

      test('adb failing on the way is an error, not an empty list', () async {
        adb.pushFails = true;

        expect(
          route(serverBundle: bundle()).apps(target),
          throwsA(isA<AdbException>()),
        );
      });

      test('a server that can\'t be used is an error too', () async {
        expect(
          route(serverBundle: bundle(pinned: false)).apps(target),
          throwsA(isA<ScrcpyServerException>()),
        );
      });
    });

    test('windows of one phone share one look at what is open', () async {
      adb.stacks = '''
RootTask id=12 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=12: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2400] userId=0 visible=true
''';
      final scrcpy = route();

      final first = await scrcpy.tasks(target);
      final second = await scrcpy.tasks(target);

      expect(first.single.packageName, 'com.android.chrome');
      expect(second, first);
      expect(adb.stackLists, 1);
    });

    test('a fresh look asks the phone again, and says when', () async {
      adb.stacks = '''
RootTask id=12 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=12: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2400] userId=0 visible=true
''';
      final scrcpy = route();

      final cached = await scrcpy.taskLook(target, fresh: false);
      final shared = await scrcpy.taskLook(target, fresh: false);
      final fresh = await scrcpy.taskLook(target, fresh: true);

      expect(adb.stackLists, 2);
      expect(shared.at, cached.at);
      expect(fresh.tasks.single.packageName, 'com.android.chrome');
      expect(fresh.at.isBefore(cached.at), isFalse);
    });
  });

  test('a feed that ended is let go', () async {
    const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 7');
    final scrcpy = route();

    // Asked for a picture it can't send, it ends on its own.
    final feed = await scrcpy.open(target, const FeedOptions(codecs: [.jpeg]));
    expect(scrcpy.openFeeds, 1);

    await feed.events.drain<void>();
    await pumpEventQueue();
    expect(scrcpy.openFeeds, 0);
  });

  test('open refuses without adb', () async {
    const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 7');

    expect(
      route(hasAdb: false).open(target, const FeedOptions(codecs: [.h264])),
      throwsStateError,
    );
  });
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

class _FakeAdb extends AdbClient {
  _FakeAdb() : super('adb');

  List<AdbDevice> found = [];
  bool fails = false;
  int calls = 0;
  final List<String> commands = [];

  /// What the server prints for its list of apps.
  String appListing = '[server] INFO: List of apps:';

  /// What `resolve-activity --brief` answers.
  String launcherActivity =
      'priority=0 preferredOrder=0 match=0x108000 specificIndex=-1 '
      'isDefault=true\ncom.android.chrome/com.google.android.apps.chrome.Main';

  /// The Ferret device id each serial's app says, and which app says it.
  Map<String, (String package, String deviceId)> ferretIds = {};

  /// Other Ferrets on the same phone, such as a test build.
  Map<String, List<(String package, String deviceId)>> moreFerretIds = {};
  final List<String> asked = [];

  String sdk = '34';
  String stacks = '';
  int stackLists = 0;

  /// What `am stack remove` and `am force-stop` answer.
  String closeAnswer = '';
  bool pushFails = false;

  @override
  Future<void> push(
    String serial,
    File file,
    String devicePath, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    if (pushFails) {
      throw const AdbException('device offline');
    }
  }

  @override
  Future<String> shell(
    String serial,
    List<String> command, {
    Duration? timeout,
  }) async {
    if (command.first == 'getprop') {
      return '$sdk\n';
    }

    if (command.take(3).join(' ') == 'cmd package resolve-activity') {
      commands.add(command.join(' '));
      return launcherActivity;
    }

    if (command.take(2).join(' ') == 'am start') {
      commands.add(command.join(' '));
      return 'Starting: Intent { flg=0x10200000 }';
    }

    if (command.contains('list_apps=true')) {
      return appListing;
    }

    if (command.join(' ') == 'am stack list') {
      stackLists++;
      return stacks;
    }

    if (command.take(3).join(' ') == 'am stack remove' ||
        command.take(2).join(' ') == 'am force-stop') {
      commands.add(command.join(' '));
      return closeAnswer;
    }

    final uri = command.last;
    asked.add('$serial $uri');
    for (final (package, deviceId) in [
      ?ferretIds[serial],
      ...?moreFerretIds[serial],
    ]) {
      if (uri == 'content://$package.identity') {
        return 'Row: 0 device_id=$deviceId';
      }
    }

    return 'No result found.';
  }

  @override
  Future<List<AdbDevice>> devices() async {
    calls++;
    if (fails) {
      throw const AdbException('no adb server');
    }

    return found;
  }

  @override
  Future<AdbResult> pair(String address, String code) async {
    commands.add('pair $address $code');
    return const AdbResult(succeeded: true, message: 'Successfully paired');
  }

  @override
  Future<AdbResult> connect(String address) async {
    commands.add('connect $address');
    return const AdbResult(succeeded: true, message: 'connected');
  }
}
