import 'dart:async';

/// Lets updates through at most once per [interval] for each key. The last
/// one held back goes out once the interval is over, so a moving progress
/// bar can't flood the link and still ends where it stopped.
class UpdateThrottle<T extends Object> {
  UpdateThrottle(
    this._deliver, {
    this.interval = const Duration(seconds: 1),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final void Function(T value) _deliver;
  final Duration interval;
  final DateTime Function() _clock;

  final Map<String, DateTime> _sentAt = {};
  final Map<String, T> _held = {};
  final Map<String, Timer> _timers = {};

  /// Delivers [value] now when [key] had nothing in the last [interval];
  /// otherwise holds it, in place of what was held before.
  void add(String key, T value) {
    final now = _clock();
    final sentAt = _sentAt[key];
    final since = switch (sentAt) {
      final last? => now.difference(last),
      null => interval,
    };
    if (since >= interval) {
      _timers.remove(key)?.cancel();
      _held.remove(key);
      _sentAt[key] = now;
      _deliver(value);
      return;
    }

    _held[key] = value;
    _timers.putIfAbsent(
      key,
      () => Timer(interval - since, () => _release(key)),
    );
  }

  /// Drops what [key] holds back and lets its next update through at once,
  /// such as when the notification is gone or ends.
  void forget(String key) {
    _timers.remove(key)?.cancel();
    _held.remove(key);
    _sentAt.remove(key);
  }

  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }

    _timers.clear();
    _held.clear();
    _sentAt.clear();
  }

  void _release(String key) {
    _timers.remove(key);
    if (_held.remove(key) case final value?) {
      _sentAt[key] = _clock();
      _deliver(value);
    }
  }
}
