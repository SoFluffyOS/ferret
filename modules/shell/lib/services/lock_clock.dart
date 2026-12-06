/// A wait on the lock screen as a clock shows it: `0:28`, `14:05`.
abstract final class LockClock {
  static String of(Duration wait) {
    final seconds = (wait.inMilliseconds / 1000).ceil();
    final minutes = seconds ~/ 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$rest';
  }
}
