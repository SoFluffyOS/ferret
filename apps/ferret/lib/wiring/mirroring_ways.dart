import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_apps/ferret_apps.dart';
import 'package:ferret_mirror_airplay/ferret_mirror_airplay.dart';
import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/mirroring.dart';

/// Screen mirroring with every way a screen can arrive plugged in: a phone
/// with debugging on, and an iPhone that picks this computer in Control
/// Center. The packages never import the feature, so the app joins them.
abstract final class MirroringWays {
  static MirroringFeatureUi create() {
    late final MirroringFeatureUi mirroring;
    final onComputer =
        Platform.isMacOS || Platform.isWindows || Platform.isLinux;
    mirroring = MirroringFeatureUi(
      launcherApps: switch (FerretApps.isSupported) {
        true => _launcherApps,
        false => null,
      },
      routes: [
        ScrcpyRoute(
          toolsDirectory: () async {
            final paths = await AppPaths.get();
            return paths.create(paths.tools);
          },
          isPairedHere: (deviceId) =>
              mirroring.feature.host.trustStore.isTrusted(deviceId),
        ),
      ],
      receivers: [
        if (onComputer)
          AirPlayReceiver(
            // Asked for when the receiver starts, long after the engine
            // loaded this device's key. Phones see the same receiver on
            // every run, and nobody else can make it.
            identity: () async => AirPlayIdentity.derive(
              await mirroring.feature.host.identity.keyPair
                  .extractPrivateKeyBytes(),
            ),
          ),
      ],
    );
    return mirroring;
  }

  /// This phone's apps with a launcher icon, for a computer's Ferret
  /// Desktop: through a `<queries>` launcher filter, never every package.
  static Future<List<PhoneApp>> _launcherApps() async => [
    for (final app in await FerretApps().launcherApps())
      PhoneApp(packageName: app.packageName, label: app.label, icon: app.icon),
  ];

  /// What a shown phone copies goes on the clipboard through the clipboard
  /// feature, so it isn't sent on to other devices as a copy made here.
  static void attach(FerretEngine engine) {
    final mirroring = engine.feature<MirroringFeature>();
    final clipboard = engine.feature<ClipboardFeature>();
    if (mirroring == null || clipboard == null) {
      return;
    }

    mirroring.putCopiedText = (text) async {
      await clipboard.putOnClipboard(.text(text));
    };
  }
}
