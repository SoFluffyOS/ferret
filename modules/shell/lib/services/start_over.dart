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
  /// leaves it off the list here yet still paired on disk; unpairing it
  /// again saves the list once more, without putting it back first.
  static final Set<String> _unfinished = {};

  Future<void> run() async {
    final engine = featureContext.engine;
    _unfinished.addAll([
      for (final device in engine.trustStore.devices) device.id,
    ]);

    for (final id in [..._unfinished]) {
      await engine.unpair(id);
      _unfinished.remove(id);
    }

    for (final feature in features) {
      await feature.forgetPrivateHistory(featureContext);
    }

    await lock.reset();
  }
}
