import 'package:feature_kit/feature_kit.dart';

/// Runs [onLocked] each time [lock] locks, such as closing the Mac's Quick
/// Look panel, a window of its own the lock screen doesn't cover.
class OnLock {
  OnLock(this._lock, this._onLocked);

  final AppLockStatus _lock;
  final void Function() _onLocked;
  bool _wasLocked = false;

  void start() {
    _wasLocked = _lock.isLocked;
    _lock.addListener(_check);
  }

  void dispose() => _lock.removeListener(_check);

  void _check() {
    final isLocked = _lock.isLocked;
    final locked = isLocked && !_wasLocked;
    _wasLocked = isLocked;
    if (!locked) {
      return;
    }

    _onLocked();
  }
}
