import 'dart:async';

import 'package:core/core.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<AppLock> lockWithPin(
    DateTime Function() clock, {
    int minutes = 5,
  }) async {
    final settings = MemorySettingsStore({AppLock.hiddenMinutesKey: minutes});
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: settings,
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      clock: clock,
    );
    await lock.load();
    await lock.setPin('1234');
    return lock;
  }

  test('locks when the screen locks or another account comes in front', () {
    fakeAsync((async) {
      late AppLock lock;
      lockWithPin(async.getClock(DateTime(2026)).now)
          .then((made) => lock = made);
      async.flushMicrotasks();
      final screen = StreamController<bool>.broadcast();
      AppLockTriggers(lock, atScreenChanges: screen.stream).start();

      screen.add(true);
      async.flushMicrotasks();
      expect(lock.isLocked, isFalse);

      screen.add(false);
      async.flushMicrotasks();
      expect(lock.isLocked, isTrue);
    });
  });

  test('locks after Ferret was hidden for the delay', () {
    fakeAsync((async) {
      late AppLock lock;
      lockWithPin(async.getClock(DateTime(2026)).now)
          .then((made) => lock = made);
      async.flushMicrotasks();
      final shown = StreamController<bool>.broadcast();
      final triggers = AppLockTriggers(
        lock,
        shownChanges: shown.stream,
        clock: async.getClock(DateTime(2026)).now,
      )..start();

      shown.add(false);
      async
        ..flushMicrotasks()
        ..elapse(const Duration(minutes: 4));
      expect(lock.isLocked, isFalse);

      shown.add(true);
      async
        ..flushMicrotasks()
        ..elapse(const Duration(minutes: 10));
      expect(lock.isLocked, isFalse);

      shown.add(false);
      async
        ..flushMicrotasks()
        ..elapse(const Duration(minutes: 5));
      expect(lock.isLocked, isTrue);
      triggers.dispose();
    });
  });

  test('a phone back after the delay locks though no timer ran', () async {
    var now = DateTime(2026);
    final lock = await lockWithPin(() => now);
    final triggers = AppLockTriggers(
      lock,
      followsLifecycle: true,
      clock: () => now,
    )..start();

    triggers.didChangeAppLifecycleState(AppLifecycleState.paused);
    now = now.add(const Duration(minutes: 6));
    triggers.didChangeAppLifecycleState(AppLifecycleState.resumed);

    expect(lock.isLocked, isTrue);
    triggers.dispose();
  });

  test('Never keeps Ferret open however long it is hidden', () {
    fakeAsync((async) {
      late AppLock lock;
      lockWithPin(
        async.getClock(DateTime(2026)).now,
        minutes: 0,
      ).then((made) => lock = made);
      async.flushMicrotasks();
      final shown = StreamController<bool>.broadcast();
      AppLockTriggers(lock, shownChanges: shown.stream).start();

      shown.add(false);
      async
        ..flushMicrotasks()
        ..elapse(const Duration(hours: 5));

      expect(lock.isLocked, isFalse);
    });
  });
}
