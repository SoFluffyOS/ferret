import 'dart:async';

import 'package:engine/engine.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/feature/feature.dart';

/// What one paired device may use on this one, feature by feature, and
/// turning things off for it.
class DeviceAccessViewModel extends ChangeNotifier {
  DeviceAccessViewModel({
    required DeviceAccess access,
    required this.deviceId,
    required List<String> featureIds,
  }) : _access = access,
       featureIds = List.unmodifiable(featureIds) {
    _subscription = access.changes
        .where((changed) => changed == deviceId)
        .listen((_) => notifyListeners());
  }

  final DeviceAccess _access;
  final String deviceId;

  /// The features listed, in the order shown.
  final List<String> featureIds;
  late final StreamSubscription<String> _subscription;

  /// Counts [turnAllOff] calls, so an enable that was saving meanwhile
  /// doesn't give approving a forgotten PIN back.
  int _revocations = 0;

  bool isAllowed(String featureId) => !_access.isBlocked(deviceId, featureId);

  int get offCount => featureIds.where((id) => !isAllowed(id)).length;

  /// Every listed feature is off, and approving a forgotten Ferret PIN,
  /// which isn't listed, is too.
  bool get allOff =>
      featureIds.isNotEmpty &&
      offCount == featureIds.length &&
      !isAllowed(PinResetFeature.featureId);

  /// Turning any feature back on lets the device approve a forgotten
  /// Ferret PIN again too.
  Future<void> setAllowed(String featureId, bool allowed) async {
    final revocations = _revocations;
    await _access.setAllowed(deviceId, featureId, allowed: allowed);
    if (!allowed || revocations != _revocations) {
      return;
    }

    await _access.setAllowed(
      deviceId,
      PinResetFeature.featureId,
      allowed: true,
    );
  }

  /// One tap for "this device gets nothing from me", short of forgetting
  /// it: not even approving a forgotten Ferret PIN, which isn't listed.
  Future<void> turnAllOff() {
    _revocations++;
    return _access.blockAll(deviceId, [
      ...featureIds,
      PinResetFeature.featureId,
    ]);
  }

  Future<void> turnAllOn() => _access.forget(deviceId);

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
