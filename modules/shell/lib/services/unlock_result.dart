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
base class UnlockUnavailable extends UnlockResult {
  const UnlockUnavailable();
}

/// The system's secret store couldn't be read or written just now, so
/// nothing was checked and no try was counted. Trying again may work.
///
/// A kind of [UnlockUnavailable] so code that knows only that one still
/// fails closed; match it first to offer trying again.
final class UnlockStoreError extends UnlockUnavailable {
  const UnlockStoreError();
}
