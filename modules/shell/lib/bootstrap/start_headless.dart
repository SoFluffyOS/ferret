import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/bootstrap/release_logging.dart';
import 'package:shell/services/services.dart';
import 'package:transport/transport.dart';

/// Starts Ferret's engine without a window, for an iPhone shortcut, widget
/// button or Control Center control that runs while Ferret is closed.
///
/// Only [features] run, and nothing listens for the person: no UI, no
/// notices, no presence. Nothing is announced or looked for on the network
/// either: whoever answers the request dials the paired device it needs at
/// its last address, which is faster than waiting for mDNS.
///
/// [onLock] hears whether Ferret's PIN is on. There is no screen here to
/// type it, so with a PIN Ferret counts as locked for the whole run.
///
/// Throws [FerretPaused] while the person paused Ferret.
Future<FerretEngine> startHeadless({
  required List<Feature> features,
  String appVersion = '',
  void Function(AppLockStatus lock)? onLock,
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  installReleaseLogging();

  final paths = await AppPaths.get();
  final settingsDirectory = await paths.create(paths.settings);
  final settings = await JsonFileSettingsStore.open(settingsDirectory.path);
  if (PauseController.isPausedIn(settings)) {
    throw const FerretPaused();
  }

  final machineId = MachineId.ofThisComputer();
  final secrets = await createSecretStore(paths);
  onLock?.call(_HeadlessLock(isLocked: await _pinIsOn(settings, secrets)));
  final device = await describeThisDevice(
    name: settings.get<String>(SharedComputer.nameKey),
    appVersion: appVersion,
  );
  final engine = await FerretEngine.create(
    secrets: secrets,
    settings: settings,
    device: device,
    features: features,
    discovery: _NoDiscovery(),
    machineId: await machineId,
  );
  try {
    await engine.start();
  } on Object {
    await engine.shutdown();
    rethrow;
  }

  return engine;
}

/// Ferret is paused, so nothing may connect until the person resumes it.
class FerretPaused implements Exception {
  const FerretPaused();

  @override
  String toString() => 'Ferret is paused';
}

/// Whether anything says there is a PIN: a mark, or the PIN's record
/// itself, as a setup that stopped before its marks leaves it. An item
/// that can't be read counts as a PIN.
Future<bool> _pinIsOn(SettingsStore settings, SecretStore secrets) async {
  if (settings.get<bool>(AppLock.onKey) ?? false) {
    return true;
  }

  final lockSecrets = lockSecretStore(secrets);
  final items = [
    (store: secrets, key: AppLock.onKey),
    (store: lockSecrets, key: AppLock.pinKey),
    (store: lockSecrets, key: AppLock.onKey),
  ];
  for (final (:store, :key) in items) {
    try {
      if (await store.read(key) != null) {
        return true;
      }
    } on Object {
      return true;
    }
  }

  return false;
}

class _HeadlessLock implements AppLockStatus {
  const _HeadlessLock({required this.isLocked});

  @override
  final bool isLocked;

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}

class _NoDiscovery implements Discovery {
  @override
  Stream<DiscoveredPeer> get peers => const Stream.empty();

  @override
  Future<void> start(Announce self) async {}

  @override
  Future<void> announceNow() async {}

  @override
  Future<void> stop() async {}
}
