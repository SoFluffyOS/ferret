/// Whether a phone's lock screen shows, read from what Android's window
/// manager says of its keyguard.
abstract final class PhoneLock {
  /// What is asked of the phone, over adb's shell.
  static const command = ['dumpsys', 'window', 'policy'];

  /// How far past the keyguard's heading its state may be.
  static const _linesAfter = 12;

  /// Whether [policy], the output of [command], says the lock screen
  /// shows. False when it doesn't say.
  static bool isShowing(String policy) {
    final lines = policy.split('\n');
    final start = lines.indexWhere(
      (line) => line.trim() == 'KeyguardServiceDelegate',
    );
    if (start < 0) {
      return false;
    }

    for (final line in lines.skip(start + 1).take(_linesAfter)) {
      final field = line.trim();
      if (field == 'showing=true') {
        return true;
      }

      if (field == 'showing=false') {
        return false;
      }
    }

    return false;
  }
}
