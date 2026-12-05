import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:shell/services/app_lock.dart';

/// Locks [AppLock] on its own: when the person leaves the screen (it locks
/// or sleeps, or another account comes in front), and once Ferret has been
/// hidden for the delay they picked.
///
/// Hidden means every view is closed on a Mac ([shownChanges]: no popover,
/// no window), and the app in the background elsewhere, read from its
/// lifecycle.
class AppLockTriggers with WidgetsBindingObserver {
  AppLockTriggers(
    this._lock, {
    Stream<bool>? atScreenChanges,
    Stream<bool>? shownChanges,
    bool followsLifecycle = false,
    DateTime Function()? clock,
  }) : _atScreenChanges = atScreenChanges,
       _shownChanges = shownChanges,
       _followsLifecycle = followsLifecycle,
       _clock = clock ?? DateTime.now;

  final AppLock _lock;
  final Stream<bool>? _atScreenChanges;
  final Stream<bool>? _shownChanges;
  final bool _followsLifecycle;
  final DateTime Function() _clock;
  final List<StreamSubscription<bool>> _subscriptions = [];
  DateTime? _hiddenAt;
  Timer? _hiddenTimer;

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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case .resumed:
        onShown(true);
      case .hidden || .paused || .detached:
        onShown(false);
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
      _hidden();
      return;
    }

    _hiddenTimer?.cancel();
    _hiddenTimer = null;
    final hiddenAt = _hiddenAt;
    _hiddenAt = null;
    final delay = _lock.hiddenDelay;
    if (hiddenAt == null || delay == null) {
      return;
    }

    if (_clock().difference(hiddenAt) >= delay) {
      _lock.lock();
    }
  }

  void _hidden() {
    if (_hiddenAt != null) {
      return;
    }

    _hiddenAt = _clock();
    final delay = _lock.hiddenDelay;
    if (delay == null) {
      return;
    }

    _hiddenTimer?.cancel();
    _hiddenTimer = Timer(delay, _lock.lock);
  }
}
