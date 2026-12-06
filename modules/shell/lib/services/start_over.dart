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

  static const _maxPasses = 5;

  Future<void> run() async {
    final engine = featureContext.engine;
    // A device can join while this runs, such as one introduced by a
    // device being unpaired, so the list is read again until it's empty.
    for (var pass = 0; pass < _maxPasses; pass++) {
      _unfinished.addAll([
        for (final device in engine.trustStore.devices) device.id,
      ]);
      if (_unfinished.isEmpty) {
        break;
      }

      for (final id in [..._unfinished]) {
        await engine.unpair(id);
        _unfinished.remove(id);
      }
    }

    if (engine.trustStore.devices.isNotEmpty) {
      throw StateError('Devices kept joining while starting over');
    }

    for (final feature in features) {
      await feature.forgetPrivateHistory(featureContext);
    }

    await lock.reset();
  }
}
