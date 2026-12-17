import 'dart:async';
import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';
import 'helpers/memory_discovery.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MemoryDiscoveryBus bus;

  setUp(() => bus = MemoryDiscoveryBus());

  Future<FerretEngine> startEngine(
    String name,
    MirroringFeature feature,
  ) async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: LocalDevice(
        name: name,
        platform: .PLATFORM_LINUX,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      features: [feature],
      discovery: bus.join(),
      port: 0,
    );
    addTearDown(engine.shutdown);
    await engine.start();
    return engine;
  }

  Future<void> until(bool Function() condition) async {
    for (var attempt = 0; attempt < 300; attempt++) {
      if (condition()) {
        return;
      }

      await Future<void>.delayed(const Duration(milliseconds: 10));
    }

    fail('Timed out waiting');
  }

  Future<String> pair(FerretEngine computer, FerretEngine phone) async {
    final handle = await computer.createPairingOffer();
    final offer = PairingCodes.parseOffer(handle.qrText);
    if (offer == null) {
      fail('The pairing offer should parse');
    }

    offer
      ..hosts.clear()
      ..hosts.add('127.0.0.1');
    expect(await phone.pairWithOffer(offer), isA<Paired>());
    await until(
      () => computer.sessions.isNotEmpty && phone.sessions.isNotEmpty,
    );
    return computer.sessions.single.remoteDeviceId;
  }

  MirroringFeature computer() => MirroringFeature(
    decoder: FakeDecoder.new,
    codecs: const [.h264],
    canShare: false,
    canView: true,
  );

  test('a computer gets a phone\'s launcher apps with their icons', () async {
    final icon = Uint8List.fromList([0x89, 0x50, 0x4e, 0x47]);
    final phoneFeature = MirroringFeature(
      capture: FakeCapture.new,
      canShare: true,
      canView: false,
      texts: textsFor,
      launcherApps: () async => [
        PhoneApp(
          packageName: 'com.android.chrome',
          label: 'Chrome',
          icon: icon,
        ),
        const PhoneApp(packageName: 'com.example.plain', label: 'Plain'),
        const PhoneApp(packageName: '+com.example.stop', label: 'Sneaky'),
      ],
    );
    final macFeature = computer();
    final mac = await startEngine('MacBook', macFeature);
    final phone = await startEngine('Pixel', phoneFeature);
    final phoneId = await pair(mac, phone);

    expect(phoneFeature.flags, contains(MirrorProtocol.appsFlag));
    final apps = await macFeature.launcherAppsOf(phoneId);

    expect(apps, const [
      PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      PhoneApp(packageName: 'com.example.plain', label: 'Plain'),
    ]);
    expect(apps?.first.icon, icon);
    expect(apps?.last.icon, isNull);
  });

  test('a phone that has no apps to give isn\'t asked', () async {
    final phoneFeature = MirroringFeature(
      capture: FakeCapture.new,
      canShare: true,
      canView: false,
      texts: textsFor,
    );
    final macFeature = computer();
    final mac = await startEngine('MacBook', macFeature);
    final phone = await startEngine('Pixel', phoneFeature);
    final phoneId = await pair(mac, phone);

    expect(phoneFeature.flags, isNot(contains(MirrorProtocol.appsFlag)));
    expect(await macFeature.launcherAppsOf(phoneId), isNull);
  });

  test('a phone that turned Show screen off gives no apps', () async {
    final phoneFeature = MirroringFeature(
      capture: FakeCapture.new,
      canShare: true,
      canView: false,
      texts: textsFor,
      launcherApps: () async => const [
        PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
      ],
    );
    final macFeature = computer();
    final mac = await startEngine('MacBook', macFeature);
    final phone = await startEngine('Pixel', phoneFeature);
    final phoneId = await pair(mac, phone);
    await phoneFeature.settings.setEnabled(false);

    expect(await macFeature.launcherAppsOf(phoneId), isEmpty);
  });

  test('a phone that turns Show screen off while it reads its apps gives '
      'none', () async {
    final reading = Completer<List<PhoneApp>>();
    var asked = false;
    final phoneFeature = MirroringFeature(
      capture: FakeCapture.new,
      canShare: true,
      canView: false,
      texts: textsFor,
      launcherApps: () {
        asked = true;
        return reading.future;
      },
    );
    final macFeature = computer();
    final mac = await startEngine('MacBook', macFeature);
    final phone = await startEngine('Pixel', phoneFeature);
    final phoneId = await pair(mac, phone);

    final asking = macFeature.launcherAppsOf(phoneId);
    await until(() => asked);
    await phoneFeature.settings.setEnabled(false);
    reading.complete(const [
      PhoneApp(packageName: 'com.android.chrome', label: 'Chrome'),
    ]);

    expect(await asking, isEmpty);
  });
}
