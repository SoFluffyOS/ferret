import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:shell/services/app_lock.dart';
import 'package:shell/services/uptime.dart';

/// Locks [AppLock] on its own: when the person leaves the screen (it locks
/// or sleeps, or another account comes in front), and once Ferret has been
/// hidden for the delay they picked.
///
/// Hidden means every view is closed on a Mac or Windows ([shownChanges]:
/// no popover, no window), and the app in the background elsewhere, read from its
/// lifecycle. With "Right away" picked it locks as soon as Ferret is
/// hidden. Time hidden is the longer of what the clock and the time since
/// Ferret started say, so setting the clock back doesn't keep it open.
///
/// Coming back also asks the system again which biometric prompt it has.
class AppLockTriggers with WidgetsBindingObserver {
  AppLockTriggers(
    this._lock, {
    Stream<bool>? atScreenChanges,
    Stream<bool>? shownChanges,
    bool followsLifecycle = false,
    DateTime Function()? clock,
    Duration Function()? uptime,
  }) : _atScreenChanges = atScreenChanges,
       _shownChanges = shownChanges,
       _followsLifecycle = followsLifecycle,
       _clock = clock ?? DateTime.now,
       _uptime = uptime ?? Uptime.following(clock);

  final AppLock _lock;
  final Stream<bool>? _atScreenChanges;
  final Stream<bool>? _shownChanges;
  final bool _followsLifecycle;
  final DateTime Function() _clock;
  final Duration Function() _uptime;
  final List<StreamSubscription<bool>> _subscriptions = [];
  DateTime? _hiddenAt;
  Duration _hiddenAtUptime = Duration.zero;
  Timer? _hiddenTimer;

  /// Ferret locked while hidden already, so coming back has nothing left
  /// to lock: unlocking meanwhile stays unlocked.
  bool _lockedWhileHidden = false;

  void start() {
    if (_atScreenChanges case final changes?) {
      _subscriptions.add(changes.listen(onAtScreen));
    }

    if (_shownChanges case final changes?) {
      _subscriptions.add(changes.listen(onShown));
    }

    if (_followsLifecycle) {
      WidgetsBinding.instance.addObserver(this);
    }
  }

  void dispose() {
    if (_followsLifecycle) {
      WidgetsBinding.instance.removeObserver(this);
    }

    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _hiddenTimer?.cancel();
  }

  /// Inactive is a view that shows without focus: coming back from
  /// hidden ends the time hidden, while only losing focus changes nothing.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case .resumed:
        onShown(true);
      case .hidden || .paused || .detached:
        onShown(false);
      case .inactive when _hiddenAt != null:
        onShown(true);
      case .inactive:
        return;
    }
  }

  @visibleForTesting
  void onAtScreen(bool isAtScreen) {
    if (isAtScreen) {
      return;
    }

    _lock.lock();
  }

  /// A timer may not fire while a phone keeps Ferret suspended, so coming
  /// back checks how long it was away too.
  @visibleForTesting
  void onShown(bool isShown) {
    if (!isShown) {
      _lock.setHidden(true);
      _hidden();
      return;
    }

    _hiddenTimer?.cancel();
    _hiddenTimer = null;
    unawaited(_lock.refreshBiometrics());
    final hiddenAt = _hiddenAt;
    final lockedAlready = _lockedWhileHidden;
    _hiddenAt = null;
    _lockedWhileHidden = false;
    // Locks before the lock screen hears Ferret shows: a Touch ID prompt
    // it starts then is not undone by this lock.
    if (!lockedAlready && _hiddenTooLong(hiddenAt)) {
      _lock.lock();
    }

    _lock.setHidden(false);
  }

  bool _hiddenTooLong(DateTime? hiddenAt) {
    final delay = _lock.hiddenDelay;
    if (hiddenAt == null || delay == null) {
      return false;
    }

    final byClock = _clock().difference(hiddenAt);
    final byUptime = _uptime() - _hiddenAtUptime;
    final hidden = switch (byClock > byUptime) {
      true => byClock,
      false => byUptime,
    };
    return hidden >= delay;
  }

  void _hidden() {
    if (_hiddenAt != null) {
      return;
    }

    _hiddenAt = _clock();
    _hiddenAtUptime = _uptime();
    final delay = _lock.hiddenDelay;
    if (delay == null) {
      return;
    }

    if (delay <= Duration.zero) {
      _lockHidden();
      return;
    }

    _hiddenTimer?.cancel();
    _hiddenTimer = Timer(delay, _lockHidden);
  }

  /// Counts only if it locked: with no PIN yet, a PIN set while hidden
  /// still locks on return.
  void _lockHidden() {
    _lock.lock();
    _lockedWhileHidden = _lock.isLocked;
  }
}
