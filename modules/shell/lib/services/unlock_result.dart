/// How checking a PIN against the Ferret PIN went.
sealed class UnlockResult {
  const UnlockResult();
}

/// It was the PIN.
final class UnlockDone extends UnlockResult {
  const UnlockDone();
}

/// It wasn't, and [triesLeft] more wrong ones may follow before a wait.
final class UnlockWrongPin extends UnlockResult {
  const UnlockWrongPin(this.triesLeft);

  final int triesLeft;
}

/// Too many wrong ones: nothing is checked until [until].
final class UnlockWaiting extends UnlockResult {
  const UnlockWaiting(this.until);

  final DateTime until;
}

/// The PIN can't be checked: Ferret's lock is on, but what it keeps of the
/// PIN is gone or unreadable. Only starting over opens Ferret.
final class UnlockUnavailable extends UnlockResult {
  const UnlockUnavailable();
}
