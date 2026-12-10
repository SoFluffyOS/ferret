import 'dart:async';

import 'package:core/core.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

import 'support/fake_biometrics.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<AppLock> lockWithPin(
    DateTime Function() clock, {
    HiddenLock hidden = HiddenLock.fiveMinutes,
  }) async {
    final settings = MemorySettingsStore({AppLock.hiddenLockKey: hidden.name});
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

  test('shown again without focus ends the time hidden', () {
    fakeAsync((async) {
      late AppLock lock;
      lockWithPin(async.getClock(DateTime(2026)).now)
          .then((made) => lock = made);
      async.flushMicrotasks();
      final triggers = AppLockTriggers(
        lock,
        clock: async.getClock(DateTime(2026)).now,
      )..start();

      triggers.didChangeAppLifecycleState(AppLifecycleState.hidden);
      async.elapse(const Duration(minutes: 1));
      triggers.didChangeAppLifecycleState(AppLifecycleState.inactive);
      async.elapse(const Duration(minutes: 10));
      expect(lock.isLocked, isFalse);

      triggers.didChangeAppLifecycleState(AppLifecycleState.resumed);
      triggers.didChangeAppLifecycleState(AppLifecycleState.inactive);
      async.elapse(const Duration(minutes: 10));
      expect(lock.isLocked, isFalse);
      triggers.dispose();
    });
  });

  test('Never keeps Ferret open however long it is hidden', () {
    fakeAsync((async) {
      late AppLock lock;
      lockWithPin(
        async.getClock(DateTime(2026)).now,
        hidden: HiddenLock.never,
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

  test('Right away locks as soon as Ferret is hidden', () async {
    final lock = await lockWithPin(DateTime.now, hidden: HiddenLock.rightAway);
    final shown = StreamController<bool>.broadcast();
    final triggers = AppLockTriggers(lock, shownChanges: shown.stream)..start();

    shown.add(false);
    await pumpEventQueue();

    expect(lock.isLocked, isTrue);
    triggers.dispose();
  });

  test('Right away locks once: unlocked while hidden, showing again keeps '
      'it open', () async {
    final lock = await lockWithPin(DateTime.now, hidden: HiddenLock.rightAway);
    final shown = StreamController<bool>.broadcast();
    final triggers = AppLockTriggers(lock, shownChanges: shown.stream)..start();

    shown.add(false);
    await pumpEventQueue();
    expect(lock.isLocked, isTrue);
    expect(lock.isHidden, isTrue);

    await lock.unlock('1234');
    shown.add(true);
    await pumpEventQueue();

    expect(lock.isLocked, isFalse);
    expect(lock.isHidden, isFalse);
    triggers.dispose();
  });

  test('Right away locks a phone going to the background', () async {
    final lock = await lockWithPin(DateTime.now, hidden: HiddenLock.rightAway);
    final triggers = AppLockTriggers(lock, followsLifecycle: true)..start();

    triggers.didChangeAppLifecycleState(AppLifecycleState.paused);

    expect(lock.isLocked, isTrue);
    triggers.dispose();
  });

  test('a clock set back still counts the time hidden', () async {
    var now = DateTime(2026);
    var uptime = Duration.zero;
    final lock = await lockWithPin(() => now);
    final triggers = AppLockTriggers(
      lock,
      followsLifecycle: true,
      clock: () => now,
      uptime: () => uptime,
    )..start();

    triggers.didChangeAppLifecycleState(AppLifecycleState.paused);
    now = now.subtract(const Duration(hours: 1));
    uptime += const Duration(minutes: 6);
    triggers.didChangeAppLifecycleState(AppLifecycleState.resumed);

    expect(lock.isLocked, isTrue);
    triggers.dispose();
  });

  test('coming back asks again which prompt the system has', () async {
    final biometrics = FakeBiometrics(kind: null);
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      biometrics: biometrics,
    );
    await lock.load();
    final triggers = AppLockTriggers(lock, followsLifecycle: true)..start();

    biometrics.kind = BiometricKind.fingerprint;
    triggers
      ..didChangeAppLifecycleState(AppLifecycleState.paused)
      ..didChangeAppLifecycleState(AppLifecycleState.resumed);
    await pumpEventQueue();

    expect(lock.biometricKind, BiometricKind.fingerprint);
    triggers.dispose();
  });

  test('back after the delay from a screen lock, one Touch ID unlocks: '
      'the lock comes before the prompt', () async {
    var now = DateTime(2026);
    final biometrics = FakeBiometrics();
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore({
        AppLock.hiddenLockKey: HiddenLock.fiveMinutes.name,
      }),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
      biometrics: biometrics,
      clock: () => now,
    );
    await lock.load();
    await lock.setPin('1234');
    await lock.setBiometrics(on: true);
    final triggers = AppLockTriggers(lock, clock: () => now)..start();
    Future<bool>? prompt;
    var wasHidden = false;
    // As the lock screen does: the prompt starts once Ferret shows.
    lock.addListener(() {
      if (wasHidden && !lock.isHidden && lock.isLocked) {
        prompt ??= lock.unlockWithBiometrics('Unlock Ferret');
      }
      wasHidden = lock.isHidden;
    });

    triggers.onShown(false);
    triggers.onAtScreen(false);
    expect(lock.isLocked, isTrue);
    now = now.add(const Duration(minutes: 6));
    triggers.onShown(true);

    expect(await prompt, isTrue);
    expect(lock.isLocked, isFalse);
    expect(biometrics.prompts, 1);
    triggers.dispose();
  });

  test(
    'Right away with a PIN set while hidden still locks on return',
    () async {
      final lock = AppLock(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore({
          AppLock.hiddenLockKey: HiddenLock.rightAway.name,
        }),
        hasher: const PinHasher(iterations: 10, onIsolate: false),
      );
      await lock.load();
      final triggers = AppLockTriggers(lock)..start();

      triggers.onShown(false);
      expect(lock.isLocked, isFalse, reason: 'no PIN yet');
      await lock.setPin('1234');
      triggers.onShown(true);

      expect(lock.isLocked, isTrue);
      triggers.dispose();
    },
  );
}
