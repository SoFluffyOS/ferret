import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:shell/services/app_lock.dart';

/// "Forget all devices and start over", the way back in for someone who
/// forgot the Ferret PIN: every paired device is unpaired, and told so,
/// each feature clears what it kept from them, then the PIN goes and
/// Ferret opens. This device's identity and settings stay, so pairing
/// again is all it takes.
class StartOver {
  const StartOver({
    required this.lock,
    required this.features,
    required this.featureContext,
  });

  final AppLock lock;
  final List<FeatureUi> features;
  final FeatureContext featureContext;

  /// Devices a run began to unpair but didn't finish. The trust store
  /// drops a device from its list before saving that, so a failed save
  /// leaves it off the list here yet still paired on disk.
  static final Map<String, TrustedDevice> _unfinished = {};

  Future<void> run() async {
    final engine = featureContext.engine;
    final trustStore = engine.trustStore;
    for (final device in trustStore.devices) {
      _unfinished[device.id] = device;
    }

    for (final device in [..._unfinished.values]) {
      // Back on the list, the unpair below saves the list without it.
      if (!trustStore.isTrusted(device.id)) {
        await trustStore.save(device);
      }

      await engine.unpair(device.id);
      _unfinished.remove(device.id);
    }

    for (final feature in features) {
      await feature.forgetPrivateHistory(featureContext);
    }

    await lock.reset();
  }
}
