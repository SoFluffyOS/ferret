import 'package:engine/engine.dart';

/// Another of the owner's devices asks this one to approve removing its
/// Ferret PIN, which its user forgot.
class IncomingPinReset {
  const IncomingPinReset({
    required this.deviceId,
    required this.deviceName,
    required this.nonce,
    required this.session,
    required this.receivedAt,
  });

  final String deviceId;
  final String deviceName;

  /// What the answer has to repeat, so it counts for this question only.
  final List<int> nonce;

  /// The session it came on, the only one the answer goes back on.
  final Session session;
  final DateTime receivedAt;
}
