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

  Future<void> run() async {
    final engine = featureContext.engine;
    for (final device in [...engine.trustStore.devices]) {
      await engine.unpair(device.id);
    }

    for (final feature in features) {
      await feature.forgetPrivateHistory(featureContext);
    }

    await lock.reset();
  }
}
