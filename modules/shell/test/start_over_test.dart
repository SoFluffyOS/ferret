import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/services/services.dart';

import 'support/flaky_secret_store.dart';
import 'support/memory_discovery.dart';

class _NoFeature extends Feature {
  @override
  String get id => 'texts';

  @override
  Future<Null> onEnvelope(Session session, Envelope envelope) async => null;
}

class _TextsUi extends FeatureUi {
  int forgotten = 0;

  @override
  String get featureId => 'texts';

  @override
  final Feature feature = _NoFeature();

  @override
  String title(BuildContext context) => 'Texts';

  @override
  IconData get icon => LucideIcons.messageSquare;

  @override
  Future<void> forgetPrivateHistory(FeatureContext context) async =>
      forgotten++;
}

class _StuckDeletes extends MemorySecretStore {
  bool failDeletes = true;

  @override
  Future<void> delete(String key) async {
    if (failDeletes) {
      throw StateError('The store did not answer');
    }

    return super.delete(key);
  }
}

class _Quiet implements LocalNotifier {
  @override
  Future<void> show(LocalNotice notice) async {}

  @override
  Future<void> cancel(String id) async {}

  @override
  Stream<NoticeResponse> get responses => const Stream.empty();
}

void main() {
  test('starting over unpairs every device, clears each feature and the '
      'PIN, and keeps this device', () async {
    final settings = MemorySettingsStore();
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: settings,
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: MemoryDiscoveryBus().join(),
      port: 0,
    );
    addTearDown(engine.stop);
    for (final id in ['a', 'b']) {
      await engine.trustStore.save(
        TrustedDevice(
          id: id,
          name: 'Phone $id',
          platform: .PLATFORM_ANDROID,
          formFactor: .FORM_FACTOR_PHONE,
          publicKey: Uint8List(32),
          pairedAt: DateTime(2026, 11, 1),
        ),
      );
    }
    final identity = engine.identity.deviceId;
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    final texts = _TextsUi();

    await StartOver(
      lock: lock,
      features: [texts],
      featureContext: FeatureContext(
        engine: engine,
        navigatorKey: GlobalKey<NavigatorState>(),
        notifier: _Quiet(),
      ),
    ).run();

    expect(engine.trustStore.devices, isEmpty);
    expect(texts.forgotten, 1);
    expect(lock.isLocked, isFalse);
    expect(lock.isEnabled, isFalse);
    expect(engine.identity.deviceId, identity);
  });

  test('a device that joins while starting over is unpaired too', () async {
    final settings = MemorySettingsStore();
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: settings,
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: MemoryDiscoveryBus().join(),
      port: 0,
    );
    addTearDown(engine.stop);
    TrustedDevice phone(String id) => TrustedDevice(
      id: id,
      name: 'Phone $id',
      platform: .PLATFORM_ANDROID,
      formFactor: .FORM_FACTOR_PHONE,
      publicKey: Uint8List(32),
      pairedAt: DateTime(2026, 11, 1),
    );
    await engine.trustStore.save(phone('a'));
    var joined = false;
    final joining = engine.trustStore.changes.listen((devices) async {
      if (!joined && devices.isEmpty) {
        joined = true;
        await engine.trustStore.save(phone('late'));
      }
    });
    addTearDown(joining.cancel);
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();

    await StartOver(
      lock: lock,
      features: const [],
      featureContext: FeatureContext(
        engine: engine,
        navigatorKey: GlobalKey<NavigatorState>(),
        notifier: _Quiet(),
      ),
    ).run();

    expect(joined, isTrue);
    expect(engine.trustStore.devices, isEmpty);
    expect(lock.isEnabled, isFalse);
  });

  test('a start over whose unpair failed to save unpairs that device on '
      'the next try', () async {
    final secrets = FlakySecretStore();
    final settings = MemorySettingsStore();
    final engine = await FerretEngine.create(
      secrets: secrets,
      settings: settings,
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: MemoryDiscoveryBus().join(),
      port: 0,
    );
    addTearDown(engine.stop);
    await engine.trustStore.save(
      TrustedDevice(
        id: 'a',
        name: 'Phone a',
        platform: .PLATFORM_ANDROID,
        formFactor: .FORM_FACTOR_PHONE,
        publicKey: Uint8List(32),
        pairedAt: DateTime(2026, 11, 1),
      ),
    );
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    final startOver = StartOver(
      lock: lock,
      features: const [],
      featureContext: FeatureContext(
        engine: engine,
        navigatorKey: GlobalKey<NavigatorState>(),
        notifier: _Quiet(),
      ),
    );

    secrets.writesLeft = 1;
    await expectLater(startOver.run(), throwsStateError);
    expect(lock.isEnabled, isTrue);

    secrets.writesLeft = null;
    final retryFrom = secrets.written.length;
    await startOver.run();

    final saved = await TrustStore.open(secrets);
    expect(saved.devices, isEmpty);
    final trustedWrites = [
      for (final (key, value) in secrets.written.skip(retryFrom))
        if (key == 'ferret.trusted_devices') value,
    ];
    expect(trustedWrites, isNotEmpty);
    expect(trustedWrites.where((list) => list.contains('Phone a')), isEmpty);
    expect(lock.isEnabled, isFalse);
  });

  test('a PIN that cannot be removed keeps Ferret locked, and starting '
      'over again works once the store answers', () async {
    final engine = await FerretEngine.create(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      device: const LocalDevice(
        name: 'MacBook Air',
        platform: .PLATFORM_MACOS,
        formFactor: .FORM_FACTOR_LAPTOP,
      ),
      discovery: MemoryDiscoveryBus().join(),
      port: 0,
    );
    addTearDown(engine.stop);
    final secrets = _StuckDeletes();
    final lock = AppLock(
      secrets: secrets,
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    final startOver = StartOver(
      lock: lock,
      features: const [],
      featureContext: FeatureContext(
        engine: engine,
        navigatorKey: GlobalKey<NavigatorState>(),
        notifier: _Quiet(),
      ),
    );

    await expectLater(startOver.run(), throwsStateError);
    expect(lock.isLocked, isTrue);
    expect(lock.isEnabled, isTrue);

    secrets.failDeletes = false;
    await startOver.run();
    expect(lock.isLocked, isFalse);
    expect(lock.isEnabled, isFalse);
  });
}
