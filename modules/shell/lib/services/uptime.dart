/// Time since this Ferret started, which setting the system clock doesn't
/// move. The lock measures waits with it too, so moving the clock forward
/// doesn't end them early.
abstract final class Uptime {
  /// A stopwatch that runs from now; with [clock] given (as tests do), the
  /// time on that clock since now, so both agree.
  static Duration Function() following(DateTime Function()? clock) {
    if (clock == null) {
      final stopwatch = Stopwatch()..start();
      return () => stopwatch.elapsed;
    }

    final origin = clock();
    return () => clock().difference(origin);
  }
}
