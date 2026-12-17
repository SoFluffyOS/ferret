import 'package:ferret_mirror_scrcpy/src/apps/apps.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';

/// What an Android 16 emulator printed for `am stack list` with Settings
/// moved onto Ferret's display 4, its configuration lines cut short.
const _android16 = '''
RootTask id=8 bounds=[0,0][1600,1000] displayId=4 userId=0
 configuration={1.0 310mcc260mnc [en_US] ldltr sw500dp winConfig={ mWindowingMode=fullscreen mActivityType=standard mAlwaysOnTop=undefined mRotation=ROTATION_0} as.3 s.43}
  taskId=8: com.android.settings/com.android.settings.homepage.SettingsHomepageActivity bounds=[0,0][1600,1000] userId=0 visible=true topActivity=ComponentInfo{com.android.settings/com.android.settings.homepage.SettingsHomepageActivity}

RootTask id=1 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={1.0 310mcc260mnc [en_US] ldltr sw411dp winConfig={ mWindowingMode=fullscreen mActivityType=home mAlwaysOnTop=undefined mRotation=ROTATION_0} as.3 s.43}
  taskId=2: com.google.android.apps.nexuslauncher/com.google.android.apps.nexuslauncher.NexusLauncherActivity bounds=[0,0][1080,2400] userId=0 visible=false topActivity=ComponentInfo{com.google.android.apps.nexuslauncher/com.google.android.apps.nexuslauncher.NexusLauncherActivity}

RootTask id=12 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={1.0 310mcc260mnc [en_US] ldltr sw411dp winConfig={ mWindowingMode=fullscreen mActivityType=standard mAlwaysOnTop=undefined mRotation=ROTATION_0} as.3 s.43}
  taskId=12: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2400] userId=0 visible=false topActivity=ComponentInfo{com.android.chrome/org.chromium.chrome.browser.ChromeTabbedActivity}

RootTask id=3 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={1.0 310mcc260mnc [en_US] ldltr sw411dp winConfig={ mWindowingMode=fullscreen mActivityType=undefined mAlwaysOnTop=undefined mRotation=ROTATION_0} as.3 s.43}
  taskId=4: unknown bounds=[0,0][1080,2400] userId=0 visible=false
  taskId=5: unknown bounds=[0,2400][1080,3600] userId=0 visible=false
''';

/// Android 10 and 11 say `Stack` where later versions say `RootTask`.
const _android11 = '''
Stack id=31 bounds=[0,0][1080,2340] displayId=0 userId=0
 configuration={1.0 ?mcc?mnc [en_US] winConfig={ mActivityType=standard }}
  taskId=345: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2340] userId=0 visible=true topActivity=ComponentInfo{com.android.chrome/org.chromium.chrome.browser.ChromeTabbedActivity}
''';

/// What scrcpy 5.1's server printed for `list_apps=true` on the same
/// emulator, with one long name added the way the server wraps it.
const _apps = '''
[server] INFO: Device: [Google] google sdk_gphone64_arm64 (Android 16)
[server] INFO: Processing Android apps... (this may take some time)
[server] List of apps:
 * Chrome                         com.android.chrome
 * Google Play Store              com.android.vending
 * Google Play services for AR v1.2
                                  com.google.ar.core
 - Ferret                         io.sofluffy.ferret.qa
''';

void main() {
  group('StackList', () {
    test('lists the apps open on each display, by root task', () {
      expect(StackList.parse(_android16), const [
        PhoneTask(
          taskId: 8,
          packageName: 'com.android.settings',
          displayId: 4,
          visible: true,
        ),
        PhoneTask(
          taskId: 12,
          packageName: 'com.android.chrome',
          displayId: 0,
        ),
      ]);
    });

    test('keeps every task of a split screen, each knowing its root', () {
      const split = '''
RootTask id=20 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=21: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,1200] userId=0 visible=true
  taskId=22: com.google.maps/com.google.maps.Main bounds=[0,1200][1080,2400] userId=0 visible=true
''';

      expect(StackList.parse(split), const [
        PhoneTask(
          taskId: 21,
          rootTaskId: 20,
          packageName: 'com.android.chrome',
          displayId: 0,
          visible: true,
          sharesRoot: true,
        ),
        PhoneTask(
          taskId: 22,
          rootTaskId: 20,
          packageName: 'com.google.maps',
          displayId: 0,
          visible: true,
          sharesRoot: true,
        ),
      ]);
    });

    test('a root with an unnamed task besides is shared: a move would take '
        'both', () {
      const mixed = '''
RootTask id=30 bounds=[0,0][1080,2400] displayId=0 userId=0
 configuration={winConfig={ mActivityType=standard }}
  taskId=31: com.android.chrome/com.google.android.apps.chrome.Main bounds=[0,0][1080,2400] userId=0 visible=true
  taskId=32: unknown bounds=[0,0][1080,2400] userId=0 visible=false
''';

      expect(StackList.parse(mixed).single.sharesRoot, isTrue);
    });

    test('leaves out the home screen and tasks of no standard type', () {
      final packages = [
        for (final task in StackList.parse(_android16)) task.packageName,
      ];

      expect(
        packages,
        isNot(contains('com.google.android.apps.nexuslauncher')),
      );
      expect(packages, isNot(contains('unknown')));
    });

    test('reads Android 10 and 11, which say Stack', () {
      expect(StackList.parse(_android11), const [
        PhoneTask(
          taskId: 345,
          rootTaskId: 31,
          packageName: 'com.android.chrome',
          displayId: 0,
          visible: true,
        ),
      ]);
    });

    test('has nothing to say for nothing', () {
      expect(StackList.parse(''), isEmpty);
    });
  });

  group('AppList', () {
    test('reads names and packages, system apps marked', () {
      expect(AppList.parse(_apps), const [
        PhoneApp(
          packageName: 'com.android.chrome',
          label: 'Chrome',
          system: true,
        ),
        PhoneApp(
          packageName: 'com.android.vending',
          label: 'Google Play Store',
          system: true,
        ),
        PhoneApp(
          packageName: 'com.google.ar.core',
          label: 'Google Play services for AR v1.2',
          system: true,
        ),
        PhoneApp(packageName: 'io.sofluffy.ferret.qa', label: 'Ferret'),
      ]);
    });

    test('keeps an app whose name has line breaks, even a first one', () {
      const output = '''
[server] List of apps:
 *
Fake                           com.example.fake
 - Two
Lines                          com.example.two
 - Chrome                         com.android.chrome
''';

      expect(AppList.parse(output), const [
        PhoneApp(packageName: 'com.example.fake', label: 'Fake', system: true),
        PhoneApp(packageName: 'com.example.two', label: 'Two Lines'),
        PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      ]);
    });

    test('a long name that ends like a package keeps its package on the '
        'next line', () {
      const output = '''
[server] List of apps:
 - A sufficiently long launcher name tv.beta
                                  com.example.real
''';

      expect(AppList.parse(output), const [
        PhoneApp(
          packageName: 'com.example.real',
          label: 'A sufficiently long launcher name tv.beta',
        ),
      ]);
    });

    test('keeps an app whose name goes on over five lines', () {
      const output = '''
[server] List of apps:
 - A
B
C
D
E                              com.example.five
 - Chrome                         com.android.chrome
''';

      expect(AppList.parse(output), const [
        PhoneApp(packageName: 'com.example.five', label: 'A B C D E'),
        PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      ]);
    });

    test('a name line that ends like a package, then more name, keeps the '
        'real package', () {
      const output = '''
[server] List of apps:
 - hello tv.beta
second                         com.example.real
''';

      expect(AppList.parse(output), const [
        PhoneApp(
          packageName: 'com.example.real',
          label: 'hello tv.beta second',
        ),
      ]);
    });

    test('a server that never started its list is an error, not a phone '
        'with no apps', () {
      expect(
        () => AppList.parse('[server] INFO: Device: Pixel 9'),
        throwsFormatException,
      );
    });

    test('an empty list is a phone with no apps', () {
      expect(AppList.parse('[server] INFO: List of apps:'), isEmpty);
    });

    test('keeps an app whose name holds a carriage return', () {
      expect(
        AppList.parse(
          '[server] INFO: List of apps:\n'
          ' - Foo\rBar                        com.example.foo',
        ),
        [const PhoneApp(packageName: 'com.example.foo', label: 'Foo\rBar')],
      );
    });
  });

  group('ServerLog', () {
    test('finds the display by its name, as Android 10, 12 and 17 write '
        'it', () {
      const name = 'ferret-0000abcd';

      expect(
        ServerLog.displayIdIn('DisplayInfo{"$name, displayId 4", ...', name),
        4,
      );
      expect(
        ServerLog.displayIdIn('DisplayInfo{"$name", displayId 5", ...', name),
        5,
      );
      expect(
        ServerLog.displayIdIn('DisplayInfo{"$name", displayId 6, ...', name),
        6,
      );
      expect(
        ServerLog.displayIdIn('DisplayInfo{"scrcpy", displayId 2, ...', name),
        isNull,
      );
    });

    test('knows an encoder with no room, and only that', () {
      expect(
        ServerLog.isEncoderExhausted(
          r'[server] ERROR: Capture/encoding error: android.media.MediaCodec$CodecException: Error 0xfffffff4',
        ),
        isTrue,
      );
      expect(
        ServerLog.isEncoderExhausted(
          'Failed to initialize video/avc, error 0xfffffff4 (NO_MEMORY)',
        ),
        isTrue,
      );
      expect(
        ServerLog.isEncoderExhausted(
          r'[server] ERROR: Capture/encoding error: android.media.MediaCodec$CodecException: Error 0x80001001',
        ),
        isFalse,
      );
      expect(
        ServerLog.isEncoderExhausted('[server] INFO: Starting app'),
        isFalse,
      );
    });
  });
}
