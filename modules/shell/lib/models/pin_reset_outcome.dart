/// How asking another device to approve removing this device's Ferret PIN
/// ended.
enum PinResetOutcome {
  /// Its owner approved: the PIN may go.
  approved,

  /// Its owner said no. Asking again waits a minute.
  declined,

  /// Nobody answered in time.
  expired,

  /// This device's user gave up waiting.
  cancelled,

  /// The device isn't connected, left while asked, or has no Ferret that
  /// knows the question.
  unreachable,

  /// A question is already waiting for an answer.
  busy,

  /// The last one was declined a moment ago.
  coolingDown,
}
