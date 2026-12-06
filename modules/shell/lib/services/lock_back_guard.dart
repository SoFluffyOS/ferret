import 'package:flutter/widgets.dart';
import 'package:shell/services/app_lock.dart';

/// Keeps the back button off the pages under the lock screen. While
/// Ferret is locked, the view's top page refuses to pop and hands the
/// back press to [onBack], which the lock screen sets. Without it, back
/// would close pages nobody can see, or leave the app from "Forgot PIN?".
class LockBackGuard extends NavigatorObserver {
  LockBackGuard(this._lock) {
    _lock?.addListener(_move);
  }

  final AppLock? _lock;

  /// What back does while locked.
  VoidCallback? onBack;

  late final _entry = _LockedPopEntry(this);
  Route<dynamic>? _top;
  ModalRoute<dynamic>? _guarded;

  void dispose() {
    _lock?.removeListener(_move);
    _guarded?.unregisterPopEntry(_entry);
    _guarded = null;
    _entry.dispose();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _top = route;
    _move();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _top = previousRoute;
    _move();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route == _top) {
      _top = previousRoute;
    }

    _move();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute == _top) {
      _top = newRoute;
    }

    _move();
  }

  void _move() {
    final isLocked = _lock?.isLocked ?? false;
    final target = switch ((isLocked, _top)) {
      (true, final ModalRoute<dynamic> top) => top,
      _ => null,
    };
    if (target == _guarded) {
      return;
    }

    _guarded?.unregisterPopEntry(_entry);
    _guarded = target;
    target?.registerPopEntry(_entry);
  }
}

class _LockedPopEntry extends PopEntry<Object?> {
  _LockedPopEntry(this._guard);

  final LockBackGuard _guard;

  @override
  final ValueNotifier<bool> canPopNotifier = ValueNotifier(false);

  @override
  void onPopInvokedWithResult(bool didPop, Object? result) {
    if (!didPop) {
      _guard.onBack?.call();
    }
  }

  void dispose() => canPopNotifier.dispose();
}
