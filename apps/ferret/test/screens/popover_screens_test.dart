// The Mac popover as someone sees it who opens it fifty times a day: Home
// with no, one and three devices over an empty or a full shelf, a device's
// page, Settings and Activity with the shelf under them, and the shelf
// reached from the keyboard, and a phone's apps opened from its row. The
// `tray_` ones are the same popover under the tray icon on Windows
// and Linux.
// Renders into temp/screens as
// `popover_<name>_*.png`. Run from apps/ferret:
//
//   flutter test test/screens/popover_screens_test.dart
// ignore_for_file: depend_on_referenced_packages
@Tags(['screens'])
library;

import 'package:drop/drop.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:local_shelf/local_shelf.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:mirroring/mirroring.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'screens_test.dart' show appFeatures, phoneFeatures;
import 'shelf_screens_test.dart' show fillShelf;
import 'support/app_icons.dart';
import 'support/held_drop.dart';
import 'support/mirror_fakes.dart';
import 'support/screen_fonts.dart';
import 'support/screen_harness.dart';

enum _Devices { none, one, three }

typedef _Script = Future<void> Function(
  WidgetTester tester,
  ScreenRig rig,
  String? phoneId,
);

class _Screen {
  const _Screen(
    this.devices, {
    this.full = false,
    this.cable = false,
    this.tray,
    this.script,
  });

  final _Devices devices;
  final bool full;

  /// The phone is plugged into this Mac too, with its apps: Desktop and
  /// Open app work.
  final bool cable;

  /// Under the tray icon of this system, not in a Mac's menubar.
  final TargetPlatform? tray;
  final _Script? script;
}

/// The cable the phone is plugged into, for the screens with [_Screen.cable].
CableRoute _cable = CableRoute();

/// What Pixel 9 lists, with the icons Ferret on it sends.
const _apps = [
  ('com.google.calendar', 'Calendar'),
  ('com.android.camera', 'Camera'),
  ('com.android.chrome', 'Chrome'),
  ('com.google.drive', 'Drive'),
  ('com.google.gmail', 'Gmail'),
  ('com.google.maps', 'Maps'),
  ('com.notion', 'Notion'),
  ('com.google.photos', 'Photos'),
  ('com.android.settings', 'Settings'),
  ('com.slack', 'Slack'),
  ('com.spotify.music', 'Spotify'),
  ('com.google.youtube', 'YouTube'),
];

/// Pixel 9, paired as [phoneId], plugged in with its apps.
Future<void> _plugIn(String phoneId) async {
  await paintSampleAppIcons();
  _cable
    ..phoneApps = [
      for (final (package, label) in _apps)
        PhoneApp(
          packageName: package,
          label: label,
          icon: sampleAppIcons[package],
        ),
    ]
    ..find([_cable.target('2A13', 'Pixel 9', ferretDeviceId: phoneId)]);
}

/// Pixel 9's Open app pressed on its row on Home.
Future<void> _openApps(WidgetTester tester, ScreenRig rig) async {
  await tester.tap(find.bySemanticsLabel(RegExp('Open one of Pixel 9')));
  for (var round = 0; round < 3; round++) {
    await rig.settle(tester);
  }
}

Finder _tile(String label) => find.byWidgetPredicate(
  (widget) => widget is ShelfTile && widget.tooltip == label,
);

/// Something dragged off the shelf, resting over the card of [device].
void _dragOver(WidgetTester tester, String device) {
  final over = tester.getCenter(find.text(device).first);
  tester
      .element(find.byType(DeviceTile).first)
      .read<OsDropViewModel>()
      .enter(over, fileCount: 1, fromApp: true);
}

HeldDropFeatureUi _drop = HeldDropFeatureUi();

final _screens = <String, _Screen>{
  // Files on their way: the page stays, with a card over the shelf.
  'send_going': _Screen(
    .three,
    full: true,
    script: (tester, _, phoneId) =>
        _drop.send(tester, const [FilesSending(0.4)]),
  ),
  'send_done': _Screen(
    .three,
    full: true,
    script: (tester, _, phoneId) => _drop.send(tester, const [FilesSent()]),
  ),
  // Hide pressed: only the page, while the files keep going.
  'send_hidden': _Screen(
    .three,
    full: true,
    script: (tester, rig, phoneId) async {
      await _drop.send(tester, const [FilesSending(0.4)]);
      await rig.settle(tester);
      await tester.tap(find.text('Hide'));
    },
  ),
  // Hidden, then it failed: the card is back with the reason.
  'send_failed': _Screen(
    .three,
    full: true,
    script: (tester, rig, phoneId) async {
      await _drop.send(tester, const [FilesSending(0.4)]);
      await rig.settle(tester);
      await tester.tap(find.text('Hide'));
      await rig.settle(tester);
      _drop.progress.add(sendWentOffline);
    },
  ),
  // The mouse over what a failed send offers.
  for (final (name, target) in [
    ('close', find.byIcon(LucideIcons.x)),
    ('retry', find.text('Try again')),
  ])
    'send_failed_hover_$name': _Screen(
      .three,
      full: true,
      script: (tester, rig, phoneId) async {
        await _drop.send(tester, const [FilesSending(0.4)]);
        _drop.progress.add(sendWentOffline);
        await rig.settle(tester);
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        addTearDown(mouse.removePointer);
        await mouse.addPointer(location: Offset.zero);
        await mouse.moveTo(tester.getCenter(target.last));
      },
    ),
  'send_stopped': _Screen(
    .three,
    full: true,
    script: (tester, rig, phoneId) =>
        _drop.send(tester, const [sendStoppedHalfway]),
  ),
  'tray_send_going': _Screen(
    .one,
    tray: .windows,
    script: (tester, _, phoneId) =>
        _drop.send(tester, const [FilesSending(0.4)]),
  ),
  'tray_none': const _Screen(.none, tray: .windows),
  'tray_one': const _Screen(.one, tray: .windows),
  'tray_three': const _Screen(.three, tray: .windows),
  // Linux gives the window no frame: it rounds its own corners.
  'tray_linux': const _Screen(.one, tray: .linux),
  // •••, with Open Ferret window.
  'tray_menu': _Screen(
    .one,
    tray: .windows,
    script: (tester, rig, _) => tester.tap(find.byType(HomeMenu)),
  ),
  'none_empty': const _Screen(.none),
  'none_full': const _Screen(.none, full: true),
  'one_empty': const _Screen(.one),
  'one_full': const _Screen(.one, full: true),
  'three_empty': const _Screen(.three),
  'three_full': const _Screen(.three, full: true),
  'device_full': _Screen(
    .one,
    full: true,
    script: (tester, rig, phoneId) async {
      if (phoneId != null) {
        await rig.open(tester, DevicePage(deviceId: phoneId));
      }
    },
  ),
  'settings_full': _Screen(
    .one,
    full: true,
    script: (tester, rig, _) => rig.open(tester, const SettingsPage()),
  ),
  // Do more waved off with its ✕: Home goes straight to the devices.
  'one_offers_dismissed': _Screen(
    .one,
    script: (tester, rig, _) async {
      await tester.tap(find.bySemanticsLabel('Not now'));
    },
  ),
  // Settings → Do more keeps the extras after the card is gone.
  'settings_do_more': _Screen(
    .one,
    script: (tester, rig, _) => rig.open(tester, const DoMorePage()),
  ),
  'activity_full': _Screen(
    .one,
    full: true,
    script: (tester, rig, _) => rig.open(tester, const ActivityPage()),
  ),
  // A shelf item dragged over a device's card, and over an offline one.
  'drop_device': _Screen(
    .three,
    full: true,
    script: (tester, rig, _) async => _dragOver(tester, 'Pixel 9'),
  ),
  'drop_device_offline': _Screen(
    .three,
    full: true,
    script: (tester, rig, _) async => _dragOver(tester, 'iPhone 15'),
  ),
  // Pixel 9 on this Mac's cable: Open app on its row, its apps on a page
  // of their own, and a search with Enter about to open Maps.
  'open_app_home': _Screen(
    .one,
    cable: true,
    script: (tester, rig, phoneId) async =>
        tester.runAsync(() => _plugIn(phoneId ?? '')),
  ),
  'open_app': _Screen(
    .one,
    cable: true,
    script: (tester, rig, phoneId) async {
      await tester.runAsync(() => _plugIn(phoneId ?? ''));
      await rig.settle(tester);
      await _openApps(tester, rig);
    },
  ),
  'open_app_search': _Screen(
    .one,
    cable: true,
    script: (tester, rig, phoneId) async {
      await tester.runAsync(() => _plugIn(phoneId ?? ''));
      await rig.settle(tester);
      await _openApps(tester, rig);
      await tester.enterText(find.byType(EditableText), 'ma');
    },
  ),
  // Clicked a tile, then moved on with the arrow keys.
  'keys_arrows': _Screen(
    .one,
    full: true,
    script: (tester, rig, _) async {
      await tester.tap(_tile('IMG_2041.png'));
      await rig.settle(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    },
  ),
  // Moved down the devices with the arrow keys.
  'keys_devices': _Screen(
    .three,
    full: true,
    script: (tester, rig, _) async {
      for (var press = 0; press < 2; press++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      }
    },
  ),
  // Tabbed from the page into the shelf.
  'keys_tab': _Screen(
    .one,
    full: true,
    script: (tester, rig, _) async {
      // The real popover sets this up with its keys; the harness has no
      // menubar.
      PopoverKeysFrame.letTabLeavePages(rig.navigator);
      for (var press = 0; press < 40; press++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        final focus = FocusManager.instance.primaryFocus;
        if (focus?.debugLabel == 'shelf box') {
          break;
        }
      }
    },
  ),
};

void main() {
  setUpAll(() async {
    await loadScreenFonts();
    await initializeDateFormatting();
  });

  for (final MapEntry(key: name, value: screen) in _screens.entries) {
    for (final brightness in Brightness.values) {
      testWidgets('popover $name ${brightness.name}', (tester) async {
        setScreen(tester, popover, brightness);
        mockPlugins(tester);
        debugDisableShadows = false;
        debugDefaultTargetPlatformOverride = screen.tray ?? popover.platform;
        try {
          _cable = CableRoute();
          _drop = HeldDropFeatureUi();
          final features = [
            for (final feature in appFeatures())
              switch ((feature, screen.cable)) {
                (MirroringFeatureUi(), true) => MirroringFeatureUi(
                  routes: [_cable],
                ),
                (DropFeatureUi(), _) => _drop,
                _ => feature,
              },
            ShelfFeatureUi(),
          ];
          final rig = await ScreenRig.create(
            tester,
            features: features,
            tipsDone: true,
          );
          if (screen.cable) {
            await tester.runAsync(
              () => rig.engine.settings.set(
                MirroringSettings.lookForCableKey,
                true,
              ),
            );
          }

          // This version ran here before, so no "Updated to" line on top.
          await rig.engine.settings.set(
            WhatsNew.seenVersionKey,
            rig.engine.device.appVersion,
          );
          String? phoneId;
          if (screen.devices != .none) {
            phoneId = await rig.pairConnectedPhone(
              tester,
              phoneFeatures: phoneFeatures(),
            );
          }

          if (screen.devices == .three) {
            await rig.pairConnectedComputer(
              tester,
              computerFeatures: appFeatures(),
              name: 'Studio PC',
              platform: .PLATFORM_WINDOWS,
            );
            await rig.addOfflinePhone(
              tester,
              name: 'iPhone 15',
              id: 'f0e1d2c3b4a59687',
              platform: .PLATFORM_IOS,
            );
          }

          await rig.show(
            tester,
            wrap: switch (screen.tray) {
              _? => (app) => TrayPopoverScope(
                onClose: () {},
                onOpenWindow: () {},
                child: app,
              ),
              null => null,
            },
          );
          final store = features
              .whereType<ShelfFeatureUi>()
              .single
              .feature
              .store;
          if (store == null) {
            throw StateError('The shelf has no store.');
          }

          if (screen.full) {
            await fillShelf(tester, store);
          }

          for (var round = 0; round < 3; round++) {
            await rig.settle(tester);
          }

          await screen.script?.call(tester, rig, phoneId);
          for (var round = 0; round < 3; round++) {
            await rig.settle(tester);
          }

          await rig.capture(tester, 'popover_$name', popover, brightness);
          await rig.dispose(tester);
        } finally {
          debugDisableShadows = true;
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }
  }
}
