import 'dart:typed_data';

import 'package:ferret_apps/ferret_apps.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reads the launcher apps the platform lists', () async {
    final icon = Uint8List.fromList([0x89, 0x50, 0x4e, 0x47]);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
          'dev.flutter.pigeon.ferret_apps.AppsHostApi.listLauncherApps',
          (message) async => AppsHostApi.pigeonChannelCodec.encodeMessage([
            [
              LauncherApp(
                packageName: 'com.android.chrome',
                label: 'Chrome',
                icon: icon,
              ),
            ],
          ]),
        );

    final apps = await FerretApps().launcherApps();

    expect(apps.single.packageName, 'com.android.chrome');
    expect(apps.single.label, 'Chrome');
    expect(apps.single.icon, icon);
  });
}
