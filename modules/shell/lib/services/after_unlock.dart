import 'dart:async';

import 'package:shell/services/app_lock.dart';

/// What someone asked for while Ferret was locked, such as Recent clips
/// from its shortcut: the lock screen shows first, and once they unlock
/// it happens. Only the newest wish is kept, and [forget] drops it, such
/// as when Ferret is hidden again before unlocking.
class AfterUnlock {
  AfterUnlock(this._lock) : _wasLocked = _lock.isLocked {
    _lock.addListener(_onLockChanged);
  }

  final AppLock _lock;
  bool _wasLocked;
  Future<void> Function()? _wish;

  /// Keeps [wish] for when Ferret unlocks.
  void remember(Future<void> Function() wish) => _wish = wish;

  void forget() => _wish = null;

  void dispose() => _lock.removeListener(_onLockChanged);

  void _onLockChanged() {
    final isLocked = _lock.isLocked;
    final unlocked = _wasLocked && !isLocked;
    _wasLocked = isLocked;
    if (!unlocked) {
      return;
    }

    final wish = _wish;
    _wish = null;
    if (wish != null) {
      unawaited(wish());
    }
  }
}
