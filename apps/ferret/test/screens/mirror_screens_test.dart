// Renders every state of the mirror stage to temp/screens for review, at a
// narrow window, the popover and a wide window. Run from apps/ferret:
//
//   flutter test test/screens/mirror_screens_test.dart
//
// The harness may only touch test/screens, so packages the app gets through
// its modules are imported without listing them in pubspec.yaml.
// ignore_for_file: depend_on_referenced_packages
@Tags(['screens'])
library;

import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/mirroring.dart';
import 'package:provider/provider.dart';
import 'package:shell/ui/widgets/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

import 'support/app_icons.dart';
import 'support/mirror_fakes.dart';
import 'support/screen_fonts.dart';

const _ferretBlue = Color(0xFF0A66D6);
const _pixelRatio = 2.0;
final _directory = Directory('../../temp/screens');

/// A window the stage is rendered in.
class _Window {
  const _Window(
    this.name,
    this.width,
    this.height, {
    this.platform = .macOS,
  });

  final String name;
  final double width;
  final double height;

  /// What it renders as: a Mac, or an Android phone or tablet.
  final TargetPlatform platform;
}

const _windows = [
  _Window('narrow', 390, 844),
  _Window('popover', 380, 560),
  _Window('window', 1000, 700),
];

/// Everything one screen needs: a computer with a paired Pixel, a cable
/// and a receiver, all in memory.
class _Rig {
  _Rig({
    required this.host,
    required this.pixel,
    required this.cable,
    required this.receiver,
    required this.feature,
    required this.viewModel,
  });

  final MirrorHost host;
  final MirrorSession pixel;
  final CableRoute cable;
  final AirReceiver receiver;
  final MirroringFeature feature;
  final ViewerViewModel viewModel;

  /// The stage's own window, as on a Mac.
  /// The app window a screen shows, once opened.
  AppWindowSession? gmail;

  /// Ferret Desktop, whose windows open as the screen asks.
  late final DesktopViewModel desktop =
      DesktopViewModel(
          feature,
          taskPoll: const Duration(hours: 1),
        )
        ..openWindow = ((id, session) async => true)
        ..closeWindow = ((id) => desktop.windowClosed(id))
        ..showLauncher = ((deviceId, deviceName) {});

  late final StageWindowViewModel stageWindow = StageWindowViewModel(viewModel)
    ..attach(_Windows());

  DateTime now = DateTime(2026, 11, 19, 21, 10);

  FerretRoute get ferret {
    final route = feature.routes?.ferret;
    if (route == null) {
      throw StateError('The computer should be able to view.');
    }

    return route;
  }

  Future<void> ask() => viewModel.show('pixel', 'Pixel 9');

  /// A MacBook Pro that can lend its desktop.
  final MirrorSession pro = MirrorSession(
    'pro',
    name: 'MacBook Pro',
    answer: (_) => StartPending(),
    flags: const [MirrorProtocol.extendFlag],
  );

  /// The owner said yes to being the MacBook Pro's display: asking it.
  Future<void> showDisplay() async {
    host.setSessions([...host.sessions, pro]);
    await feature.viewer?.showDisplay('pro');
  }

  /// The MacBook Pro's display shows, and takes the mouse.
  Future<void> streamDisplay() async {
    await showDisplay();
    ferret
      ..onAccept(pro, StartAccept(version: 1, codec: .CODEC_H264))
      ..onControlState(
        pro,
        ControlState(
          status: .CONTROL_STATUS_ALLOWED,
          kinds: const [
            .CONTROL_KIND_POINTER,
            .CONTROL_KIND_KEYS,
            .CONTROL_KIND_TEXT,
            .CONTROL_KIND_MOUSE,
          ],
        ),
      )
      ..onConfig(
        pro,
        StreamConfig(
          configId: 1,
          codec: .CODEC_H264,
          width: 2560,
          height: 1664,
          sps: [0x67],
          pps: [0x68],
        ),
      )
      ..onFrame(
        pro,
        Frame(configId: 1, sequence: Int64(0), keyframe: true, data: [1]),
      );
  }

  /// Ends what runs and every timer with it, so the test can finish.
  Future<void> letGo() async {
    final routes = feature.routes;
    for (final request in routes?.requests ?? const <IncomingRequest>[]) {
      routes?.answer(request, allow: false);
    }

    await viewModel.leaveStage('pixel');
    await feature.viewer?.stop();
    await routes?.disarmReceivers();
    stageWindow.dispose();
    for (final launcher in _launchers) {
      launcher.dispose();
    }

    desktop.dispose();
    viewModel.dispose();
  }

  /// The owner said yes and the first picture arrived over Ferret.
  Future<void> streamOverFerret({
    AudioAnswer sound = .AUDIO_ANSWER_UNSPECIFIED,
  }) async {
    await ask();
    ferret
      ..onAccept(
        pixel,
        StartAccept(version: 1, codec: .CODEC_H264, audio: sound),
      )
      ..onConfig(
        pixel,
        StreamConfig(
          configId: 1,
          codec: .CODEC_H264,
          width: 1080,
          height: 2400,
          sps: [0x67],
          pps: [0x68],
        ),
      )
      ..onFrame(
        pixel,
        Frame(configId: 1, sequence: Int64(0), keyframe: true, data: [1]),
      );
  }

  /// The owner said yes to the camera, held on its side: the picture
  /// comes as it shows, with the back and front lenses to switch.
  Future<void> streamCamera() async {
    await viewModel.showCamera('pixel', 'Pixel 9');
    ferret
      ..onAccept(
        pixel,
        StartAccept(
          version: 1,
          codec: .CODEC_H264,
          audio: .AUDIO_ANSWER_SENDING,
        ),
      )
      ..onCameraState(
        pixel,
        CameraState(
          lens: .CAMERA_LENS_BACK,
          lenses: const [.CAMERA_LENS_BACK, .CAMERA_LENS_FRONT],
        ),
      )
      ..onConfig(
        pixel,
        StreamConfig(
          configId: 1,
          codec: .CODEC_H264,
          width: 1200,
          height: 540,
          sps: [0x67],
          pps: [0x68],
        ),
      )
      ..onFrame(
        pixel,
        Frame(configId: 1, sequence: Int64(0), keyframe: true, data: [1]),
      );
  }

  /// Simon's iPhone starts mirroring over AirPlay: its screen comes as
  /// H.264, with a first keyframe.
  Future<void> mirrorIphone() async {
    final feed = CableFeed(
      const MirrorTarget(
        routeId: 'airplay',
        id: 'iphone-airplay',
        name: 'Simon’s iPhone',
        ferretDeviceId: 'iphone',
      ),
    );
    receiver.receive(feed);
    await Future<void>.microtask(() {});
    feed.play(width: 1170, height: 2532);
  }

  /// Pixel 9 plugged in with debugging allowed, shown over the cable.
  Future<void> streamOverCable() async {
    host.setSessions([]);
    cable.find([cable.target('2A13', 'Pixel 9')]);
    await Future<void>.microtask(() {});
    await ask();
    cable.feeds.last.play();
  }

  /// Pixel 9 on a cable with its apps, Maps and Chrome open on it, a
  /// favourite and two recent ones: Ferret Desktop's launcher, filled.
  Future<void> plugInWithApps() async {
    // Paired, so Ferret on the phone sends each app's icon.
    cable
      ..find([cable.target('2A13', 'Pixel 9', ferretDeviceId: 'pixel')])
      ..phoneApps = [
        for (final app in _phoneApps)
          PhoneApp(
            packageName: app.packageName,
            label: app.label,
            icon: sampleAppIcons[app.packageName],
          ),
      ]
      ..openTasks = const [
        PhoneTask(taskId: 41, packageName: 'com.google.maps', displayId: 0),
        PhoneTask(taskId: 12, packageName: 'com.android.chrome', displayId: 0),
      ];
    final settings = feature.settings;
    await settings.setDesktopFavourite('pixel', 'com.slack', favourite: true);
    await settings.setDesktopFavourite(
      'pixel',
      'com.spotify.music',
      favourite: true,
    );
    await settings.addDesktopRecent('pixel', 'com.notion');
    await settings.addDesktopRecent('pixel', 'com.google.gmail');
    await Future<void>.microtask(() {});
  }

  final List<DesktopLauncher> _launchers = [];

  /// A launcher for Pixel 9, as a launcher page has, with what the phone
  /// said.
  Future<DesktopLauncher> launcher() async {
    final launcher = desktop.launcherFor('pixel', 'Pixel 9');
    _launchers.add(launcher);
    await launcher.refresh();
    return launcher;
  }

  /// Gmail opened in a window of its own, the window not drawn yet.
  Future<AppWindowSession> openGmail() async {
    await plugInWithApps();
    final launcher = await this.launcher();
    await launcher.open(_gmail);
    final session = desktop.sessionFor(
      DesktopViewModel.windowId('pixel', _gmail.packageName),
    );
    if (session == null) {
      throw StateError('Gmail should have a window.');
    }

    return session;
  }
}

const _gmail = PhoneApp(packageName: 'com.google.gmail', label: 'Gmail');

/// What the phone lists, by name. A paired phone adds its icons
/// ([sampleAppIcons]).
const _phoneApps = [
  PhoneApp(packageName: 'com.google.calendar', label: 'Calendar'),
  PhoneApp(packageName: 'com.android.camera', label: 'Camera'),
  PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
  PhoneApp(packageName: 'com.google.drive', label: 'Drive'),
  _gmail,
  PhoneApp(packageName: 'com.google.maps', label: 'Maps'),
  PhoneApp(packageName: 'com.notion', label: 'Notion'),
  PhoneApp(packageName: 'com.google.photos', label: 'Photos'),
  PhoneApp(packageName: 'com.android.settings', label: 'Settings'),
  PhoneApp(packageName: 'com.slack', label: 'Slack'),
  PhoneApp(packageName: 'com.spotify.music', label: 'Spotify'),
  PhoneApp(packageName: 'com.google.youtube', label: 'YouTube'),
];

/// A computer's own sizes: Desktop isn't offered on a phone.
const _computerWindows = [
  _Window('popover', 380, 560),
  _Window('window', 1000, 700),
];

/// Ferret Desktop's own window, once the phone's apps are there.
const _desktopWindows = [_Window('desktop', 1280, 800)];

/// Pixel 9's Ferret Desktop: what the launcher says until the phone's
/// apps came, then the desktop.
Widget _desktopPage() => const PhoneDesktopPage(
  deviceId: 'pixel',
  deviceName: 'Pixel 9',
  onHowCable: _nothing,
);

void _nothing() {}

/// Runs [action] for real and lets what it set off settle.
Future<void> _settle(
  WidgetTester tester,
  Future<void> Function() action,
) async {
  await tester.runAsync(() async {
    await action();
    for (var i = 0; i < 20; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
  });
  for (var frame = 0; frame < 3; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The window an app opens in.
const _appWindows = [_Window('app', 1000, 640)];

/// One state of the stage: how to get there before the page shows, and
/// what to click once it does.
class _Screen {
  const _Screen(
    this.name, {
    this.before,
    this.after,
    this.deviceId = 'pixel',
    this.deviceName = 'Pixel 9',
    this.connected = true,
    this.systemMirrors = false,
    this.body,
    this.windows = _windows,
    this.turned = false,
    this.desktop = false,
    this.missing,
  });

  final String name;
  final Future<void> Function(_Rig rig)? before;
  final Future<void> Function(WidgetTester tester, _Rig rig)? after;
  final String deviceId;
  final String deviceName;
  final bool connected;
  final bool systemMirrors;

  /// Shown in place of the mirror page, such as the settings.
  final Widget Function(_Rig rig)? body;

  /// The windows it is rendered in.
  final List<_Window> windows;

  /// The phone is turned on its side.
  final bool turned;

  /// A Mac's desktop instead of a phone's screen.
  final bool desktop;

  /// What the decoder throws when set up, as on a computer without one.
  final Object? missing;
}

Finder _tool(IconData icon) => find.widgetWithIcon(ToolbarButton, icon);

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder.first, warnIfMissed: false);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

final _screens = <_Screen>[
  _Screen(
    'mirror_01_asking',
    before: (rig) async {
      rig.pixel.answer = (_) => Completer<StartPending>().future;
      unawaited(rig.ask());
    },
  ),
  _Screen('mirror_02_waiting', before: (rig) => rig.ask()),
  _Screen(
    'mirror_03_waiting_quiet',
    before: (rig) => rig.ask(),
    after: (tester, rig) async {
      rig.now = rig.now.add(const Duration(seconds: 12));
      await tester.pump(const Duration(seconds: 12));
    },
  ),
  _Screen(
    'mirror_04_said_yes',
    before: (rig) async {
      await rig.ask();
      rig.ferret.onAccept(
        rig.pixel,
        StartAccept(version: 1, codec: .CODEC_H264),
      );
    },
  ),
  _Screen('mirror_05_view_only', before: (rig) => rig.streamOverFerret()),
  _Screen(
    'mirror_06_view_only_why',
    before: (rig) => rig.streamOverFerret(),
    after: (tester, rig) => _tap(tester, find.text('View only')),
  ),
  _Screen(
    'mirror_07_view_only_cable_offer',
    before: (rig) async {
      rig.cable.find([rig.cable.target('2A13', 'Pixel 9')]);
      await rig.streamOverFerret();
    },
    after: (tester, rig) async {
      await _tap(tester, find.byType(RawImage));
    },
  ),
  _Screen('mirror_08_control', before: (rig) => rig.streamOverCable()),
  _Screen(
    'mirror_09_more',
    before: (rig) => rig.streamOverCable(),
    after: (tester, rig) => _tap(tester, _tool(LucideIcons.ellipsis)),
  ),
  _Screen(
    'mirror_09_more_phone_screen_off',
    before: (rig) async {
      await rig.streamOverCable();
      rig.viewModel.setPhoneScreenOff(true);
    },
    after: (tester, rig) => _tap(tester, _tool(LucideIcons.ellipsis)),
  ),
  _Screen(
    'mirror_10_quality',
    before: (rig) => rig.streamOverCable(),
    after: (tester, rig) async {
      final mark = find.byType(QualityMark);
      if (mark.evaluate().isEmpty) {
        await _tap(tester, _tool(LucideIcons.ellipsis));
        await _tap(tester, find.text('Picture'));
        return;
      }

      await _tap(tester, mark);
    },
  ),
  _Screen(
    'mirror_11_keyboard',
    before: (rig) async {
      await rig.streamOverCable();
      rig.viewModel.openTextField();
    },
    after: (tester, rig) async {
      await tester.enterText(find.byType(EditableText), 'Voilà 🦊');
      await tester.pump();
    },
  ),
  _Screen(
    'mirror_12_pinned',
    before: (rig) async {
      await rig.feature.settings.setToolbarPinned(true);
      await rig.streamOverCable();
    },
  ),
  _Screen(
    'mirror_13_screen_off',
    before: (rig) async {
      await rig.streamOverCable();
      rig.cable.feeds.last.emit(const FeedSourceState(screenOff: true));
    },
  ),
  _Screen(
    'mirror_14_reconnecting',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.host.setSessions([]);
      rig.ferret.onSessionClosed('pixel');
    },
  ),
  _Screen(
    'mirror_15_lost',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.host.setSessions([]);
      rig.ferret.onSessionClosed('pixel');
    },
    after: (tester, rig) async {
      rig.now = rig.now.add(const Duration(seconds: 21));
      await tester.pump(const Duration(seconds: 21));
    },
  ),
  _Screen(
    'mirror_16_slow',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onStats(
        rig.pixel,
        Stats(
          echoSentAtMs: Int64(
            rig.now
                .subtract(const Duration(milliseconds: 620))
                .millisecondsSinceEpoch,
          ),
          bitrateKbps: 2000,
          droppedFrames: 14,
        ),
      );
    },
    after: (tester, rig) async {
      rig.now = rig.now.add(const Duration(seconds: 6));
      rig.ferret.onStats(
        rig.pixel,
        Stats(
          echoSentAtMs: Int64(
            rig.now
                .subtract(const Duration(milliseconds: 620))
                .millisecondsSinceEpoch,
          ),
          bitrateKbps: 2000,
          droppedFrames: 14,
        ),
      );
      await tester.pump();
    },
  ),
  _Screen(
    'mirror_17_cable_first_time',
    before: (rig) async {
      rig.host.setSessions([]);
      final tablet = rig.cable.target('R58', 'Galaxy S24');
      rig.cable.find([tablet]);
      await Future<void>.microtask(() {});
      await rig.viewModel.showTarget(tablet);
      rig.cable.feeds.last.play();
    },
    deviceId: 'adb:R58',
    deviceName: 'Galaxy S24',
  ),
  _Screen(
    'mirror_18_said_no',
    before: (rig) async {
      await rig.ask();
      rig.ferret.onDeny(rig.pixel, StartDeny(reason: .DENY_REASON_DENIED));
    },
    after: (tester, rig) async {
      rig.now = rig.now.add(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 6));
    },
  ),
  _Screen(
    'mirror_19_stopped_on_phone',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onStop(
        rig.pixel,
        Stop(reason: .STOP_REASON_STOPPED_ON_SOURCE),
      );
    },
  ),
  _Screen(
    'mirror_20_failed',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onStop(rig.pixel, Stop(reason: .STOP_REASON_FAILED));
    },
  ),
  _Screen(
    'mirror_65_no_decoder',
    missing: const DecoderMissing(package: 'gstreamer1.0-libav'),
    deviceId: 'iphone',
    deviceName: 'Simon’s iPhone',
    before: (rig) => rig.mirrorIphone(),
  ),
  _Screen(
    'mirror_66_no_decoder_windows',
    missing: const DecoderMissing(),
    deviceId: 'iphone',
    deviceName: 'Simon’s iPhone',
    before: (rig) => rig.mirrorIphone(),
  ),
  _Screen(
    'mirror_21_not_connected',
    connected: false,
    before: (rig) => rig.ask(),
  ),
  _Screen(
    'mirror_22_setup_debugging',
    connected: false,
    before: (rig) async {
      rig.cable.statusNow = const RouteNeedsSetup(.enableDebugging);
      rig.viewModel.openCableGuide('pixel');
    },
  ),
  _Screen(
    'mirror_23_setup_brands',
    connected: false,
    before: (rig) async {
      rig.cable.statusNow = const RouteNeedsSetup(.enableDebugging);
      rig.viewModel.openCableGuide('pixel');
    },
    after: (tester, rig) async {
      rig.now = rig.now.add(const Duration(seconds: 22));
      await tester.pump(const Duration(seconds: 2));
      await _tap(tester, find.text('Samsung, Xiaomi, others'));
    },
  ),
  _Screen(
    'mirror_24_setup_allow',
    connected: false,
    before: (rig) async {
      rig.cable.statusNow = const RouteNeedsSetup(
        .authorizeComputer,
        detail: 'Pixel 9',
      );
      rig.viewModel.openCableGuide('pixel');
    },
  ),
  _Screen(
    'mirror_25_setup_tool',
    connected: false,
    before: (rig) async {
      rig.cable.statusNow = const RouteNeedsSetup(.installTool, detail: 'adb');
      rig.viewModel.openCableGuide('pixel');
    },
  ),
  _Screen(
    'mirror_26_iphone_steps',
    deviceId: 'iphone',
    deviceName: 'Simon’s iPhone',
    before: (rig) => rig.viewModel.openAirplayGuide('iphone'),
  ),
  _Screen(
    'mirror_27_iphone_connecting',
    deviceId: 'iphone',
    deviceName: 'Simon’s iPhone',
    before: (rig) async {
      await rig.viewModel.openAirplayGuide('iphone');
      unawaited(rig.receiver.ask('Simon’s iPhone'));
    },
  ),
  _Screen(
    'mirror_28_iphone_on_mac',
    deviceId: 'iphone',
    deviceName: 'Simon’s iPhone',
    systemMirrors: true,
    before: (rig) => rig.viewModel.openAirplayGuide('iphone'),
  ),
  _Screen(
    'mirror_29_replace',
    deviceId: 'adb:R58',
    deviceName: 'Galaxy S24',
    before: (rig) async {
      await rig.streamOverFerret();
      final galaxy = rig.cable.target('R58', 'Galaxy S24');
      rig.cable.find([galaxy]);
      await Future<void>.microtask(() {});
      await rig.viewModel.showTarget(galaxy);
    },
  ),
  _Screen(
    'mirror_30_settings',
    body: (rig) => const _Listed(child: ViewerSettingsFrame()),
    before: (rig) async {
      await rig.feature.settings.addRecord(
        MirrorRecord(
          deviceId: 'pixel',
          deviceName: 'Pixel 9',
          role: .viewed,
          startedAt: rig.now.subtract(const Duration(minutes: 40)),
          endedAt: rig.now.subtract(const Duration(minutes: 28)),
          end: .viewerDone,
        ),
      );
    },
  ),
  _Screen(
    'mirror_31_launcher',
    body: (rig) => ScreenSectionPage(
      deviceId: 'pixel',
      deviceName: 'Pixel 9',
      onShow: () {},
      onDesktop: () {},
    ),
  ),
  _Screen(
    'desktop_01_desktop',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
  ),
  _Screen(
    'desktop_02_search',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
    after: (tester, rig) async {
      await tester.tap(find.byIcon(LucideIcons.search).last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.enterText(find.byType(EditableText).last, 'g');
      await tester.pump(const Duration(milliseconds: 300));
    },
  ),
  _Screen(
    'desktop_17_settings',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
    after: (tester, rig) async {
      await tester.tap(find.byIcon(LucideIcons.settings).last);
      await tester.pump(const Duration(milliseconds: 300));
    },
  ),
  _Screen(
    'desktop_18_open_on_phone',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
    // The apps open on the phone head the launcher.
    after: (tester, rig) async {
      await tester.tap(find.byIcon(LucideIcons.search).last);
      await tester.pump(const Duration(milliseconds: 300));
    },
  ),
  _Screen(
    'desktop_03_limit',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
    after: (tester, rig) async {
      await _settle(tester, () async {
        final launcher = await rig.launcher();
        await launcher.open(_gmail);
        await launcher.open(_phoneApps[5]);
      });
      await _settle(tester, () async {
        for (final app in [_gmail, _phoneApps[5]]) {
          await rig.desktop
              .sessionFor(DesktopViewModel.windowId('pixel', app.packageName))
              ?.start(width: 2000, height: 1280, dpi: 320);
        }
      });
      // Gmail is on its way; Maps finds the encoder full, and its window
      // says so.
      rig.cable.appFeeds.first.emit(const FeedAppChanged(.opening));
      rig.cable.appFeeds.last.emit(const FeedEnded(.busy));
      await tester.pump(const Duration(milliseconds: 300));
    },
  ),
  _Screen(
    'desktop_16_left_behind',
    windows: _desktopWindows,
    before: (rig) => rig.plugInWithApps(),
    body: (rig) => _desktopPage(),
    after: (tester, rig) async {
      await _settle(tester, () async {
        final launcher = await rig.launcher();
        await launcher.open(_gmail);
        rig.cable.showsOnPhone = false;
        await rig.desktop.moveToPhone(
          DesktopViewModel.windowId('pixel', _gmail.packageName),
        );
      });
    },
  ),
  _Screen(
    'desktop_11_unreachable',
    windows: _computerWindows,
    before: (rig) async {
      await rig.plugInWithApps();
      rig.cable.failApps = const FileSystemException('server file');
    },
    body: (rig) => _desktopPage(),
  ),
  _Screen(
    'desktop_04_needs_cable',
    windows: _computerWindows,
    body: (rig) => _desktopPage(),
  ),
  _Screen(
    'desktop_05_needs_android_10',
    windows: _computerWindows,
    before: (rig) async {
      await rig.plugInWithApps();
      rig.cable.support = const AppDisplayNeedsAndroid10(28);
    },
    body: (rig) => _desktopPage(),
  ),
  for (final (name, play) in <(String, void Function(CableFeed feed))>[
    (
      'desktop_06_app_opening',
      (feed) => feed.emit(const FeedAppChanged(.opening)),
    ),
    (
      'desktop_07_app_shown',
      (feed) => feed
        ..play(width: 2000, height: 1216)
        ..emit(const FeedAppChanged(.shown)),
    ),
    (
      'desktop_08_app_stayed_on_phone',
      (feed) => feed.emit(const FeedAppChanged(.stayedOnPhone)),
    ),
    ('desktop_09_app_failed', (feed) => feed.emit(const FeedEnded(.failed))),
    (
      'desktop_10_app_disconnected',
      (feed) => feed.emit(const FeedEnded(.lostConnection)),
    ),
  ])
    _Screen(
      name,
      windows: _appWindows,
      desktop: true,
      before: (rig) async => rig.gmail = await rig.openGmail(),
      body: (rig) => _AppWindow(rig),
      after: (tester, rig) async {
        await tester.pump();
        play(rig.cable.appFeeds.last);
        await tester.pump();
      },
    ),
  for (final (name, drop) in <(String, Future<void> Function(_Rig rig))>[
    (
      'desktop_13_app_drop_hover',
      (rig) async => rig.desktop
          .dropsFor(DesktopViewModel.windowId('pixel', _gmail.packageName))
          ?.hover(over: true),
    ),
    (
      'desktop_14_app_drop_copied',
      (rig) async {
        final folder = Directory.systemTemp.createTempSync('ferret_screens');
        final report = File('${folder.path}/report.pdf')
          ..writeAsStringSync('pdf');
        await rig.desktop
            .dropsFor(DesktopViewModel.windowId('pixel', _gmail.packageName))
            ?.takeFiles([report.path]);
        for (var i = 0; i < 100; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
      },
    ),
  ])
    _Screen(
      name,
      windows: _appWindows,
      desktop: true,
      before: (rig) async => rig.gmail = await rig.openGmail(),
      body: (rig) => _AppWindow(rig),
      after: (tester, rig) async {
        await tester.pump();
        rig.cable.appFeeds.last
          ..play(width: 2000, height: 1216)
          ..emit(const FeedAppChanged(.shown));
        await tester.pump();
        await tester.runAsync(() => drop(rig));
        await tester.pump();
      },
    ),
  _Screen(
    'desktop_15_app_more',
    windows: _appWindows,
    desktop: true,
    before: (rig) async {
      rig.desktop.keepWindowOnTop = (id, onTop) async {};
      rig.gmail = await rig.openGmail();
    },
    body: (rig) => _AppWindow(rig),
    after: (tester, rig) async {
      await tester.pump();
      rig.cable.appFeeds.last
        ..play(width: 2000, height: 1216)
        ..emit(const FeedAppChanged(.shown));
      await tester.pump();
      final id = DesktopViewModel.windowId('pixel', _gmail.packageName);
      await tester.runAsync(() => rig.desktop.setOnTop(id, onTop: true));
      await tester.pump();
      await tester.tap(find.byIcon(LucideIcons.ellipsis));
      await tester.pump();
    },
  ),
  _Screen(
    'desktop_12_app_screenshot',
    windows: _appWindows,
    desktop: true,
    before: (rig) async => rig.gmail = await rig.openGmail(),
    body: (rig) => _AppWindow(rig),
    after: (tester, rig) async {
      await tester.pump();
      rig.cable.appFeeds.last
        ..play(width: 2000, height: 1216)
        ..emit(const FeedAppChanged(.shown));
      await tester.pump();
      await tester.runAsync(() async => rig.gmail?.screenshot());
      await tester.pump();
    },
  ),
  _Screen(
    'mirror_34_nearby_cable',
    before: (rig) async =>
        rig.cable.find([rig.cable.target('2A13', 'Old tablet')]),
    body: (rig) => _Listed(
      child: Builder(
        builder: (context) {
          final l10n = context.mirroringL10n;
          final target = rig.cable.found.first;
          return NearbyFeatureTile(
            row: FeatureNearbyRow(
              id: 'mirroring.${target.id}',
              title: target.name,
              detail: l10n.targetLine(target),
              icon: LucideIcons.smartphone,
              actionLabel: l10n.showScreen,
              onAction: () {},
              secondLabel: l10n.desktop,
              onSecond: () {},
            ),
          );
        },
      ),
    ),
  ),
  _Screen(
    'mirror_32_section_while_in_window',
    body: (rig) => ScreenSectionPage(
      deviceId: 'pixel',
      deviceName: 'Pixel 9',
      onShow: () {},
    ),
    before: (rig) async {
      await rig.streamOverFerret();
      await rig.stageWindow.open(
        deviceId: 'pixel',
        title: 'Pixel 9 — Screen',
        builder: (_) => const SizedBox.shrink(),
      );
    },
  ),
  _Screen(
    'mirror_33_own_window',
    body: _ownWindow,
    before: (rig) => rig.streamOverFerret(),
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_34_own_window_control',
    body: _ownWindow,
    before: (rig) => rig.streamOverCable(),
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_35_own_window_turned',
    body: _ownWindow,
    before: (rig) => rig.streamOverCable(),
    windows: _turnedWindows,
    turned: true,
  ),
  _Screen(
    'mirror_36_own_window_quiet',
    body: _ownWindow,
    before: (rig) => rig.streamOverCable(),
    after: (tester, rig) => tester.pump(const Duration(seconds: 4)),
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_37_own_window_notice',
    body: _ownWindow,
    before: (rig) async {
      await rig.streamOverCable();
      await rig.viewModel.screenshot();
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_38_own_window_keyboard',
    body: _ownWindow,
    before: (rig) async {
      await rig.streamOverCable();
      rig.viewModel.openTextField();
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_39_own_window_more',
    body: _ownWindow,
    before: (rig) => rig.streamOverCable(),
    after: (tester, rig) => _tap(tester, _tool(LucideIcons.ellipsis)),
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_40_turned',
    before: (rig) => rig.streamOverCable(),
    turned: true,
  ),
  _Screen(
    'mirror_41_turned_view_only',
    before: (rig) => rig.streamOverFerret(),
    turned: true,
  ),
  _Screen(
    'mirror_42_sound_cable',
    before: (rig) async {
      await rig.streamOverCable();
      rig.cable.feeds.last.emit(
        const FeedAudioConfigured(MirrorAudioConfig(codec: .opus)),
      );
    },
    after: _openSound,
  ),
  _Screen(
    'mirror_43_sound_on_phone',
    before: (rig) async {
      await rig.feature.settings.setSound(false);
      await rig.streamOverCable();
    },
    after: _openSound,
  ),
  _Screen(
    'mirror_44_sound_wifi',
    before: (rig) async {
      await rig.streamOverFerret(sound: .AUDIO_ANSWER_SENDING);
      rig.ferret.onAudioConfig(
        rig.pixel,
        AudioConfig(
          codec: .AUDIO_CODEC_OPUS,
          sampleRate: 48000,
          channels: 2,
        ),
      );
    },
    after: _openSound,
  ),
  _Screen(
    'mirror_45_sound_wifi_not_sent',
    before: (rig) => rig.streamOverFerret(sound: .AUDIO_ANSWER_OFF),
    after: _openSound,
  ),
  _Screen(
    'mirror_46_sound_too_old',
    before: (rig) async {
      await rig.streamOverCable();
      rig.cable.feeds.last.emit(const FeedAudioUnavailable(.unsupported));
    },
    after: _openSound,
  ),
  _Screen(
    'mirror_47_sound_own_window',
    body: _ownWindow,
    before: (rig) async {
      await rig.streamOverCable();
      rig.cable.feeds.last.emit(
        const FeedAudioConfigured(MirrorAudioConfig(codec: .opus)),
      );
    },
    after: _openSound,
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_48_control_ask',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(status: .CONTROL_STATUS_CAN_ASK),
      );
    },
  ),
  _Screen(
    'mirror_49_control_asking',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(status: .CONTROL_STATUS_CAN_ASK),
      );
    },
    after: (tester, rig) async {
      await tester.pump();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(status: .CONTROL_STATUS_ASKING, timeoutSeconds: 60),
      );
      await tester.pump();
    },
  ),
  _Screen(
    'mirror_50_control_allowed',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(status: .CONTROL_STATUS_CAN_ASK),
      );
    },
    after: (tester, rig) async {
      await tester.pump();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(
          status: .CONTROL_STATUS_ALLOWED,
          kinds: const [
            .CONTROL_KIND_POINTER,
            .CONTROL_KIND_KEYS,
            .CONTROL_KIND_TEXT,
            .CONTROL_KIND_BUTTONS,
          ],
          buttons: const [
            .CONTROL_BUTTON_BACK,
            .CONTROL_BUTTON_HOME,
            .CONTROL_BUTTON_RECENTS,
            .CONTROL_BUTTON_NOTIFICATIONS,
            .CONTROL_BUTTON_POWER,
            .CONTROL_BUTTON_VOLUME_UP,
            .CONTROL_BUTTON_VOLUME_DOWN,
          ],
        ),
      );
      await tester.pump();
    },
  ),
  _Screen(
    'mirror_51_control_needs_setup',
    before: (rig) async {
      await rig.streamOverFerret();
      rig.ferret.onControlState(
        rig.pixel,
        ControlState(status: .CONTROL_STATUS_NEEDS_SETUP),
      );
    },
    after: (tester, rig) => _tap(tester, find.text('View only')),
  ),
  _Screen(
    'mirror_52_camera_asking',
    before: (rig) => rig.viewModel.showCamera('pixel', 'Pixel 9'),
  ),
  _Screen(
    'mirror_53_camera_on',
    before: (rig) => rig.streamCamera(),
    turned: true,
  ),
  _Screen(
    'mirror_54_camera_own_window',
    body: _ownWindow,
    before: (rig) => rig.streamCamera(),
    turned: true,
    windows: _turnedWindows,
  ),
  _Screen(
    'mirror_56_display_connecting',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _displayWindows,
    before: (rig) => rig.showDisplay(),
  ),
  _Screen(
    'mirror_57_display_live',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _displayWindows,
    desktop: true,
    before: (rig) => rig.streamDisplay(),
  ),
  _Screen(
    'mirror_58_display_bar',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _displayWindows,
    desktop: true,
    before: (rig) => rig.streamDisplay(),
    after: (tester, rig) async {
      final mouse = await tester.createGesture(kind: .mouse);
      await mouse.addPointer(location: const Offset(640, 400));
      await tester.pump();
      await mouse.moveTo(const Offset(640, 1));
      await tester.pump();
      await mouse.moveTo(const Offset(640, 24));
      await tester.pump(const Duration(milliseconds: 200));
    },
  ),
  _Screen(
    'mirror_59_display_stopped',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _displayWindows,
    desktop: true,
    before: (rig) async {
      await rig.streamDisplay();
      rig.ferret.onStop(rig.pro, Stop(reason: .STOP_REASON_STOPPED_ON_SOURCE));
    },
  ),
  _Screen(
    'mirror_60_display_phone_connecting',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _phoneDisplayWindows,
    before: (rig) => rig.showDisplay(),
  ),
  _Screen(
    'mirror_61_display_phone_live',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _phoneDisplayWindows,
    desktop: true,
    before: (rig) => rig.streamDisplay(),
  ),
  _Screen(
    'mirror_62_display_phone_bar',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _phoneDisplayWindows,
    desktop: true,
    before: (rig) => rig.streamDisplay(),
    after: (tester, rig) async {
      await tester.tap(
        find.bySemanticsLabel("Show the bar for MacBook Pro's display"),
      );
      await tester.pump(const Duration(milliseconds: 200));
    },
  ),
  _Screen(
    'mirror_63_display_phone_back',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _phoneDisplayWindows,
    desktop: true,
    before: (rig) => rig.streamDisplay(),
    after: (tester, rig) async {
      await tester.binding.handlePopRoute();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    },
  ),
  _Screen(
    'mirror_64_display_phone_stopped',
    deviceId: 'pro',
    deviceName: 'MacBook Pro',
    body: _displayWindow,
    windows: _phoneDisplayWindows,
    desktop: true,
    before: (rig) async {
      await rig.streamDisplay();
      rig.ferret.onStop(rig.pro, Stop(reason: .STOP_REASON_STOPPED_ON_SOURCE));
    },
  ),
  _Screen(
    'mirror_55_camera_stopped',
    before: (rig) async {
      await rig.streamCamera();
      rig.ferret.onStop(
        rig.pixel,
        Stop(reason: .STOP_REASON_STOPPED_ON_SOURCE),
      );
    },
    turned: true,
  ),
  _Screen(
    'mirror_65_drop_hover_cable',
    body: _ownWindow,
    before: (rig) async {
      await rig.streamOverCable();
      rig.viewModel.drops.hover(over: true);
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_66_drop_hover_wifi',
    body: _ownWindow,
    before: (rig) async {
      rig.viewModel.drops.sendWithDrop = (_, _) async => null;
      await rig.streamOverFerret();
      rig.viewModel.drops.hover(over: true);
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_67_drop_copying',
    body: _ownWindow,
    before: (rig) async {
      rig.cable.files.copyStopsAt = 0.45;
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      unawaited(rig.viewModel.drops.takeFiles([_apk]));
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_68_drop_installing',
    body: _ownWindow,
    before: (rig) async {
      rig.cable.files.installHangs = true;
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      unawaited(rig.viewModel.drops.takeFiles([_apk]));
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_69_drop_check_phone',
    body: _ownWindow,
    before: (rig) async {
      rig.cable.files.installHangs = true;
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      unawaited(rig.viewModel.drops.takeFiles([_apk]));
    },
    after: (tester, rig) => tester.pump(const Duration(seconds: 5)),
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_70_drop_installed',
    body: _ownWindow,
    before: (rig) async {
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      await rig.viewModel.drops.takeFiles([_apk]);
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_71_drop_newer_there',
    body: _ownWindow,
    before: (rig) async {
      rig.cable.files.result = const InstallResult.failed(
        .versionDowngrade,
        code: 'INSTALL_FAILED_VERSION_DOWNGRADE',
      );
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      await rig.viewModel.drops.takeFiles([_apk]);
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_72_drop_blocked',
    body: _ownWindow,
    before: (rig) async {
      rig.cable.files.result = const InstallResult.failed(
        .userRestricted,
        code: 'INSTALL_FAILED_USER_RESTRICTED',
      );
      await rig.streamOverCable();
      rig.viewModel.openStage('pixel');
      await rig.viewModel.drops.takeFiles([_apk]);
    },
    windows: _uprightWindows,
  ),
  _Screen(
    'mirror_73_drop_apk_over_wifi',
    body: _ownWindow,
    before: (rig) async {
      rig.viewModel.drops.sendWithDrop = (_, _) async =>
          FilesSend.over(const FilesSent());
      await rig.streamOverFerret();
      rig.viewModel.openStage('pixel');
      await rig.viewModel.drops.takeFiles([_apk]);
    },
    windows: _uprightWindows,
  ),
];

/// More, then Sound.
Future<void> _openSound(WidgetTester tester, _Rig rig) async {
  await _tap(tester, _tool(LucideIcons.ellipsis));
  await _tap(tester, find.text('Sound'));
}

/// Another Mac's extra display, filling this Mac's screen.
Widget _displayWindow(_Rig rig) => DisplayWindowPage(
  deviceId: 'pro',
  deviceName: 'MacBook Pro',
  onClose: () {},
);

/// The phone's own window as a Mac draws it: the bar on top, the picture
/// in its own shape under it.
Widget _ownWindow(_Rig rig) => MirrorWindowPage(
  deviceId: 'pixel',
  deviceName: 'Pixel 9',
  onClose: () {},
  clock: () => rig.now,
);

const _bar = 32.0;

/// An app on this computer, dropped on the phone.
const _apk = '/Users/me/Downloads/Notes-2.1.0.apk';

/// The phone's window at the size it opens at, and at its smallest.
const _uprightWindows = [
  _Window('upright', 360, 360 * 2400 / 1080 + _bar),
  _Window('upright_small', 240, 240 * 2400 / 1080 + _bar),
];

/// A Mac's screen, full of another Mac's extra display.
const _displayWindows = [_Window('display', 1280, 832)];

/// An Android phone held either way and a tablet, full of a Mac's display.
const _phoneDisplayWindows = [
  _Window('phone', 390, 844, platform: .android),
  _Window('phone_landscape', 844, 390, platform: .android),
  _Window('tablet', 1194, 834, platform: .android),
];

const _turnedWindows = [
  _Window('turned', 800, 800 * 540 / 1200 + _bar),
];

/// The app's windows for features, as a Mac has them: one opens, and
/// stays open.
class _Windows extends ChangeNotifier implements FeatureWindows {
  FeatureWindow? _window;

  @override
  bool get canOpen => true;

  @override
  bool get canKeepOnTop => true;

  @override
  String? get openId => _window?.id;

  @override
  Future<bool> open(FeatureWindow window) async {
    _window = window;
    notifyListeners();
    return true;
  }

  @override
  Future<void> setContentSize(Size contentSize) async {}

  @override
  Future<void> bringToFront() async {}

  @override
  Future<List<String>?> pickFiles() async => null;

  @override
  Future<void> startDrag() async {}

  @override
  Future<void> close() async {
    _window = null;
    notifyListeners();
  }

  @override
  Future<void> setFullScreen(bool fullScreen) async {}

  @override
  Future<bool> isFullScreen() async => false;

  final Map<String, FeatureWindow> _alongside = {};

  @override
  Future<bool> openAlongside(FeatureWindow window) async {
    _alongside[window.id] = window;
    notifyListeners();
    return true;
  }

  @override
  bool isOpenAlongside(String id) => _alongside.containsKey(id);

  @override
  Future<void> bringAlongsideToFront(String id) async {}

  @override
  Future<void> startAlongsideDrag(String id) async {}

  @override
  Future<void> setAlongsideOnTop(String id, {required bool onTop}) async {}

  @override
  bool get canOpenAlongside => canOpen;

  @override
  bool? isAlongsideFullScreen(String id) => null;

  @override
  Future<void> setAlongsideFullScreen(
    String id, {
    required bool fullScreen,
  }) async {}

  @override
  Future<void> closeAlongside(String id) async {
    _alongside.remove(id);
    notifyListeners();
  }
}

/// A frame as it sits on Home or in Settings: on the page's background,
/// with the page's margins.
class _Listed extends StatelessWidget {
  const _Listed({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.palette.background,
    child: ListView(padding: EdgeInsets.all(Spacing.d12), children: [child]),
  );
}

void main() {
  ui.Image? drawn;
  ui.Image? drawnTurned;
  final drawnDesktops = <Size, ui.Image>{};

  setUpAll(() async {
    await loadScreenFonts();
    await paintSampleAppIcons();
  });

  for (final screen in _screens) {
    for (final window in screen.windows) {
      for (final brightness in Brightness.values) {
        testWidgets('${screen.name} ${window.name} ${brightness.name}', (
          tester,
        ) async {
          tester.view
            ..devicePixelRatio = 1
            ..physicalSize = Size(window.width, window.height);
          tester.platformDispatcher.platformBrightnessTestValue = brightness;
          addTearDown(() {
            tester.view.reset();
            tester.platformDispatcher.clearPlatformBrightnessTestValue();
          });
          debugDisableShadows = false;
          debugDefaultTargetPlatformOverride = window.platform;
          final reportError = FlutterError.onError;
          FlutterError.onError = (details) {
            if (details.exceptionAsString().contains('overflowed')) {
              debugPrint('screens: overflow in ${screen.name} ${window.name}');
              return;
            }

            reportError?.call(details);
          };
          try {
            final upright = drawn ??= await tester.runAsync(
              _drawPhoneScreen,
            );
            if (upright == null) {
              fail('The phone screen should be drawn.');
            }

            final phoneScreen = switch ((screen.desktop, screen.turned)) {
              (true, _) =>
                drawnDesktops[Size(
                  window.width,
                  window.height,
                )] ??= (await tester.runAsync(
                  () => _drawDesktop(window.width, window.height),
                ))!,
              (false, false) => upright,
              (false, true) => drawnTurned ??= await tester.runAsync(
                () => _turn(upright),
              ),
            };
            if (phoneScreen == null) {
              fail('The turned phone screen should be drawn.');
            }

            await _run(tester, screen, window, brightness, phoneScreen);
          } finally {
            FlutterError.onError = reportError;
            debugDisableShadows = true;
            debugDefaultTargetPlatformOverride = null;
          }
        });
      }
    }
  }
}

Future<void> _run(
  WidgetTester tester,
  _Screen screen,
  _Window window,
  Brightness brightness,
  ui.Image phoneScreen,
) async {
  final rig = await _startRig(tester, screen, phoneScreen);
  await screen.before?.call(rig);
  await tester.pump();

  final boundary = GlobalKey();
  final page = switch (screen.body) {
    final body? => body(rig),
    null => MirrorPage(
      deviceId: screen.deviceId,
      deviceName: screen.deviceName,
      clock: () => rig.now,
    ),
  };
  await tester.pumpWidget(
    RepaintBoundary(
      key: boundary,
      child: _App(
        brightness: brightness,
        child: MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: rig.viewModel),
            ChangeNotifierProvider.value(value: rig.stageWindow),
            ChangeNotifierProvider.value(value: rig.desktop),
          ],
          child: page,
        ),
      ),
    ),
  );
  for (var frame = 0; frame < 3; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }

  await screen.after?.call(tester, rig);
  await tester.pump(const Duration(milliseconds: 300));
  // Icons that just came on screen, such as a search's, decode in real
  // time: let them, so none is caught blank.
  for (var round = 0; round < 2; round++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await _capture(
    tester,
    boundary,
    '${screen.name}_${window.name}_${brightness.name}',
  );

  await tester.pumpWidget(const SizedBox.shrink());
  await rig.letGo();
  await tester.pump();
}

Future<_Rig> _startRig(
  WidgetTester tester,
  _Screen screen,
  ui.Image phoneScreen,
) async {
  final host = await tester.runAsync(MirrorHost.create);
  if (host == null) {
    throw StateError('Could not start the host.');
  }

  await tester.runAsync(() async {
    await host.trustStore.save(
      TrustedDevice(
        id: 'pixel',
        name: 'Pixel 9',
        platform: .PLATFORM_ANDROID,
        formFactor: .FORM_FACTOR_PHONE,
        publicKey: Uint8List(32),
        pairedAt: DateTime(2026, 11),
      ),
    );
    await host.settings.set(MirroringSettings.lookForCableKey, true);
  });
  final pixel = MirrorSession(
    'pixel',
    name: 'Pixel 9',
    answer: (_) => StartPending(timeoutSeconds: 60),
  );
  host.sessions = [if (screen.connected) pixel];
  final cable = CableRoute();
  final receiver = AirReceiver();
  late final _Rig rig;
  final feature = MirroringFeature(
    decoder: () => switch (screen.missing) {
      final missing? => MissingDecoder(missing),
      null => StillDecoder(phoneScreen),
    },
    codecs: const [.h264, .jpeg],
    audioSink: QuietSpeaker.new,
    audioCodecs: const [.opus, .pcm],
    routes: [cable],
    receivers: [receiver],
    display: StillDisplay.new,
    canShare: false,
    canView: true,
    clock: () => rig.now,
  );
  await feature.start(host);
  rig = _Rig(
    host: host,
    pixel: pixel,
    cable: cable,
    receiver: receiver,
    feature: feature,
    viewModel: ViewerViewModel(
      feature,
      window: const FixedMirrorWindow(),
      systemMirrors: screen.systemMirrors,
      clock: () => rig.now,
      stampOf: (path) async => path,
    ),
  );
  await tester.pump();
  return rig;
}

/// The theme, strings and navigator the app gives its pages.
class _App extends StatelessWidget {
  const _App({required this.brightness, required this.child});

  final Brightness brightness;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final fallback = FluffyThemeData.fallback(brightness: brightness);
    final theme = fallback.copyWith(
      platform: defaultTargetPlatform,
      colors: fallback.colors.copyWith(primary: _ferretBlue),
    );

    return WidgetsApp(
      color: _ferretBlue,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        MirroringLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: MirroringLocalizations.supportedLocales,
      builder: (context, navigator) => FluffyTheme(
        data: theme,
        child: Builder(
          builder: (context) => DefaultTextStyle(
            style: theme.typography.base1.copyWith(color: context.palette.text),
            child: ScreenSizeScope(child: navigator ?? const SizedBox.shrink()),
          ),
        ),
      ),
      onGenerateRoute: (_) =>
          PageRouteBuilder<void>(pageBuilder: (_, _, _) => child),
    );
  }
}

Future<void> _capture(
  WidgetTester tester,
  GlobalKey boundaryKey,
  String name,
) async {
  final boundary = boundaryKey.currentContext?.findRenderObject();
  if (boundary is! RenderRepaintBoundary) {
    throw StateError('Nothing to capture for $name.');
  }

  for (var pass = 0; pass < 5; pass++) {
    final changed = applyScreenFont(boundary);
    tester.binding.rootPipelineOwner.flushLayout();
    if (changed == 0) {
      break;
    }
  }

  tester.binding.rootPipelineOwner
    ..flushCompositingBits()
    ..flushPaint();
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: _pixelRatio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (bytes == null) {
      throw StateError('Could not encode $name.');
    }

    await _directory.create(recursive: true);
    await File(
      '${_directory.path}/$name.png',
    ).writeAsBytes(bytes.buffer.asUint8List());
  });
}

/// [upright] on its side, as a phone turned to landscape shows it.
Future<ui.Image> _turn(ui.Image upright) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder)
    ..translate(upright.height.toDouble(), 0)
    ..rotate(1.5707963267948966)
    ..drawImage(upright, Offset.zero, Paint());

  return recorder.endRecording().toImage(upright.height, upright.width);
}

/// A stand-in for a phone's home screen: a wallpaper, a status bar, rows
/// of app icons and a dock, so the picture reads as a phone at a glance.
/// A Mac's desktop: wallpaper, the menu bar and one window.
/// A Mac's desktop [width] × [height]: a wallpaper, the menu bar and a
/// window in the middle.
Future<ui.Image> _drawDesktop(double width, double height) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final window = Rect.fromCenter(
    center: Offset(width / 2, height / 2),
    width: width * 0.6,
    height: height * 0.58,
  );
  canvas
    ..drawRect(
      Rect.fromLTWH(0, 0, width, height),
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(width, height),
          const [Color(0xFF3A1C71), Color(0xFFD76D77), Color(0xFFFFAF7B)],
          const [0, 0.55, 1],
        ),
    )
    ..drawRect(
      Rect.fromLTWH(0, 0, width, 24),
      Paint()..color = const Color(0xCCFFFFFF),
    )
    ..drawRRect(
      RRect.fromRectAndRadius(window, const Radius.circular(12)),
      Paint()..color = const Color(0xFFF5F5F7),
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(window.left, window.top, window.width, 40),
        const Radius.circular(12),
      ),
      Paint()..color = const Color(0xFFE5E5EA),
    );
  for (final (index, color) in const [
    Color(0xFFFF5F57),
    Color(0xFFFEBC2E),
    Color(0xFF28C840),
  ].indexed) {
    canvas.drawCircle(
      Offset(window.left + 24 + index * 20, window.top + 20),
      6,
      Paint()..color = color,
    );
  }

  final picture = recorder.endRecording();
  return picture.toImage(width.toInt(), height.toInt());
}

Future<ui.Image> _drawPhoneScreen() async {
  const width = 540.0;
  const height = 1200.0;
  const iconColors = [
    Color(0xFF34C759),
    Color(0xFFFF9F0A),
    Color(0xFF0A84FF),
    Color(0xFFFF453A),
    Color(0xFFBF5AF2),
    Color(0xFFFFD60A),
    Color(0xFF64D2FF),
    Color(0xFFFF375F),
  ];
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(
    const Rect.fromLTWH(0, 0, width, height),
    Paint()
      ..shader = ui.Gradient.linear(
        Offset.zero,
        const Offset(width, height),
        [
          const Color(0xFF1B2A6B),
          const Color(0xFF7B3FA0),
          const Color(0xFFE8825A),
        ],
        const [0, 0.55, 1],
      ),
  );
  final white = Paint()..color = const Color(0xE6FFFFFF);
  canvas
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(32, 26, 76, 16),
        const Radius.circular(8),
      ),
      white,
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(width - 112, 26, 80, 16),
        const Radius.circular(8),
      ),
      white,
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(40, 120, 300, 64),
        const Radius.circular(12),
      ),
      white,
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(40, 200, 180, 20),
        const Radius.circular(10),
      ),
      Paint()..color = const Color(0x99FFFFFF),
    );
  for (var row = 0; row < 4; row++) {
    for (var column = 0; column < 4; column++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(44 + column * 120, 420 + row * 140, 92, 92),
          const Radius.circular(26),
        ),
        Paint()..color = iconColors[(row * 3 + column) % iconColors.length],
      );
    }
  }

  canvas
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(24, 1020, width - 48, 124),
        const Radius.circular(40),
      ),
      Paint()..color = const Color(0x40FFFFFF),
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(width / 2 - 70, 1172, 140, 8),
        const Radius.circular(4),
      ),
      white,
    );
  for (var column = 0; column < 4; column++) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(44 + column * 120, 1036, 92, 92),
        const Radius.circular(26),
      ),
      Paint()..color = iconColors[(column + 5) % iconColors.length],
    );
  }

  return recorder.endRecording().toImage(width.toInt(), height.toInt());
}

/// Gmail's window as a Mac draws it: the app's own bar, then the app.
class _AppWindow extends StatelessWidget {
  const _AppWindow(this.rig);

  final _Rig rig;

  @override
  Widget build(BuildContext context) {
    final session = rig.gmail;
    if (session == null) {
      return const SizedBox.shrink();
    }

    final id = DesktopViewModel.windowId('pixel', _gmail.packageName);
    return AppWindowPage(
      session: session,
      scale: DesktopScale.normal,
      onClose: () {},
      // As in Ferret Desktop, where an app that ended can open again.
      onOpenAgain: () {},
      drops: rig.desktop.dropsFor(id),
      windowId: id,
      desktop: rig.desktop,
    );
  }
}
