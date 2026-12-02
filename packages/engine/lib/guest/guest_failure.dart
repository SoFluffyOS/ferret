/// Why sharing once with a device that isn't paired didn't start.
enum GuestFailureReason {
  /// The device isn't on the network, or stopped taking guests.
  unreachable,

  /// Another device answered at that address.
  wrongDevice,

  /// The device doesn't take guests right now, or is busy with another.
  refused,

  /// The device took too long to answer.
  timedOut,

  /// The device answered with something that isn't the guest handshake.
  protocol,
}

class GuestFailure implements Exception {
  const GuestFailure(this.reason, [this.detail]);

  final GuestFailureReason reason;
  final String? detail;

  @override
  String toString() => switch (detail) {
    final text? => 'GuestFailure(${reason.name}: $text)',
    null => 'GuestFailure(${reason.name})',
  };
}
