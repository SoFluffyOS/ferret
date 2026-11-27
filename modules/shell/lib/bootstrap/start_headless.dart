import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_bonjour/ferret_bonjour.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shell/services/services.dart';

/// Starts Ferret's engine without a window, for an iPhone shortcut, widget
/// button or Control Center control that runs while Ferret is closed.
///
/// Only [features] run, and nothing listens for the person: no UI, no
/// notices, no presence. Discovery stays held, so nothing is announced on
/// the network; paired devices are dialed at their last address instead,
/// which is faster than waiting for mDNS.
Future<FerretEngine> startHeadless({
  required List<Feature> features,
  String appVersion = '',
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode) {
    Log.minimum = .info;
    Log.redactErrors = true;
  }

  final machineId = MachineId.ofThisComputer();
  final paths = await AppPaths.get();
  final settingsDirectory = await paths.create(paths.settings);
  final settings = await JsonFileSettingsStore.open(settingsDirectory.path);
  final secrets = await createSecretStore(paths);
  final device = await describeThisDevice(
    name: settings.get<String>(SharedComputer.nameKey),
    appVersion: appVersion,
  );
  final engine = await FerretEngine.create(
    secrets: secrets,
    settings: settings,
    device: device,
    features: features,
    discovery: FerretDiscovery.forPlatform(),
    machineId: await machineId,
  );
  try {
    await engine.start();
  } on Object {
    await engine.shutdown();
    rethrow;
  }

  unawaited(engine.reconnectNow());
  return engine;
}
