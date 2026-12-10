import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

import 'support/fake_biometrics.dart';
import 'support/flaky_secret_store.dart';

const _fast = PinHasher(iterations: 1000, onIsolate: false);

void main() {
  late MemorySecretStore secrets;
  late MemorySettingsStore settings;
  late DateTime now;

  setUp(() {
    secrets = MemorySecretStore();
    settings = MemorySettingsStore();
    now = DateTime(2026, 12, 5, 9);
  });

  AppLock newLock() => AppLock(
    secrets: secrets,
    settings: settings,
    hasher: _fast,
    clock: () => now,
  );

  Future<AppLock> withPin(String pin) async {
    final lock = newLock();
    await lock.load();
    await lock.setPin(pin);
    return lock;
  }

  group('PIN', () {
    test('is stored as a salted hash, never itself', () async {
      await withPin('482913');

      final stored = await secrets.read(AppLock.pinKey);
      expect(stored, isNot(contains('482913')));
      final record = PinRecord.decode(stored);
      expect(record?.hash.salt, hasLength(PinHasher.saltLength));
      expect(record?.hash.iterations, 1000);
    });

    test('verifies the right PIN only', () async {
      final hash = await _fast.create('1234');

      expect(await _fast.verify('1234', hash), isTrue);
      expect(await _fast.verify('1235', hash), isFalse);
    });

    test('defaults to at least 200,000 rounds', () {
      expect(PinHasher.defaultIterations, greaterThanOrEqualTo(200000));
    });

    test('takes 4 to 6 digits', () {
      expect(AppLock.isValidPin('1234'), isTrue);
      expect(AppLock.isValidPin('123456'), isTrue);
      expect(AppLock.isValidPin('123'), isFalse);
      expect(AppLock.isValidPin('1234567'), isFalse);
      expect(AppLock.isValidPin('12a4'), isFalse);
    });
  });

  test('starts locked whenever a PIN is set', () async {
    await withPin('1234');

    final restarted = newLock();
    await restarted.load();

    expect(restarted.isEnabled, isTrue);
    expect(restarted.isLocked, isTrue);
  });

  test('starts unlocked without a PIN, and lock() does nothing', () async {
    final lock = newLock();
    await lock.load();
    lock.lock();

    expect(lock.isLocked, isFalse);
  });

  test('unlocks with the PIN', () async {
    final lock = await withPin('1234');
    lock.lock();

    expect(await lock.unlock('1111'), isA<UnlockWrongPin>());
    expect(lock.isLocked, isTrue);
    expect(await lock.unlock('1234'), isA<UnlockDone>());
    expect(lock.isLocked, isFalse);
  });

  group('wrong PINs', () {
    test('wait 30 s after 5, then double up to 15 min', () async {
      expect(AppLock.waitFor(4), Duration.zero);
      expect(AppLock.waitFor(5), const Duration(seconds: 30));
      expect(AppLock.waitFor(6), const Duration(minutes: 1));
      expect(AppLock.waitFor(7), const Duration(minutes: 2));
      expect(AppLock.waitFor(9), const Duration(minutes: 8));
      expect(AppLock.waitFor(10), const Duration(minutes: 15));
      expect(AppLock.waitFor(40), const Duration(minutes: 15));
    });

    test('count down the tries, then make the lock wait', () async {
      final lock = await withPin('1234');
      lock.lock();

      for (var left = 4; left > 0; left--) {
        final result = await lock.unlock('0000');
        expect(result, isA<UnlockWrongPin>());
        expect((result as UnlockWrongPin).triesLeft, left);
      }
      final fifth = await lock.unlock('0000');

      expect(fifth, isA<UnlockWaiting>());
      expect(lock.waitLeft, const Duration(seconds: 30));
      expect(await lock.unlock('1234'), isA<UnlockWaiting>());
      expect(lock.isLocked, isTrue);

      now = now.add(const Duration(seconds: 31));
      expect(await lock.unlock('0000'), isA<UnlockWaiting>());
      expect(lock.waitLeft, const Duration(minutes: 1));

      now = now.add(const Duration(minutes: 2));
      expect(await lock.unlock('1234'), isA<UnlockDone>());
      expect(lock.failures, 0);
      expect(lock.waitUntil, isNull);
    });

    test('survive a restart', () async {
      final lock = await withPin('1234');
      lock.lock();
      for (var index = 0; index < 5; index++) {
        await lock.unlock('0000');
      }

      final restarted = newLock();
      await restarted.load();

      expect(restarted.failures, 5);
      expect(restarted.waitLeft, const Duration(seconds: 30));
      expect(await restarted.unlock('1234'), isA<UnlockWaiting>());
    });

    test('a clock set back starts the wait again from now', () async {
      final lock = await withPin('1234');
      lock.lock();
      for (var index = 0; index < 5; index++) {
        await lock.unlock('0000');
      }

      now = now.subtract(const Duration(days: 30));

      expect(lock.waitLeft, const Duration(seconds: 30));
      now = now.add(const Duration(seconds: 31));
      expect(lock.waitLeft, Duration.zero);
      expect(await lock.unlock('1234'), isA<UnlockDone>());
    });

    test('count before the check, so quitting mid-check counts', () async {
      final lock = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: const _NeverAnswers(),
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      lock.lock();

      unawaited(lock.unlock('0000'));
      await pumpEventQueue();

      final restarted = newLock();
      await restarted.load();
      expect(restarted.failures, 1);
    });
  });

  group('fails closed', () {
    test(
      'the PIN record removed, the lock stays on and no PIN opens it',
      () async {
        await withPin('1234');
        await secrets.delete(AppLock.pinKey);

        final restarted = newLock();
        await restarted.load();

        expect(restarted.isLocked, isTrue);
        expect(restarted.isUnreadable, isTrue);
        expect(await restarted.unlock('1234'), isA<UnlockUnavailable>());
        expect(await restarted.disable('1234'), isA<UnlockUnavailable>());
      },
    );

    test('a damaged record keeps it locked too', () async {
      await withPin('1234');
      await secrets.write(AppLock.pinKey, '{"salt": broken');

      final restarted = newLock();
      await restarted.load();

      expect(restarted.isLocked, isTrue);
      expect(await restarted.unlock('1234'), isA<UnlockUnavailable>());
    });

    test(
      'the record and one mark removed, the other mark keeps it locked',
      () async {
        final keychain = MemorySecretStore();
        final lock = AppLock(
          secrets: secrets,
          markerSecrets: keychain,
          settings: settings,
          hasher: _fast,
        );
        await lock.load();
        await lock.setPin('1234');
        await secrets.delete(AppLock.pinKey);
        await secrets.delete(AppLock.onKey);
        await settings.set(AppLock.onKey, null);

        final restarted = AppLock(
          secrets: secrets,
          markerSecrets: keychain,
          settings: settings,
          hasher: _fast,
        );
        await restarted.load();

        expect(restarted.isLocked, isTrue);
      },
    );

    test(
      'starting over forgets the PIN and its marks, and opens Ferret',
      () async {
        await withPin('1234');
        await secrets.delete(AppLock.pinKey);
        final broken = newLock();
        await broken.load();

        await broken.reset();

        expect(broken.isLocked, isFalse);
        expect(broken.isEnabled, isFalse);
        final restarted = newLock();
        await restarted.load();
        expect(restarted.isLocked, isFalse);
      },
    );
  });

  test('changing the PIN needs the current one', () async {
    final lock = await withPin('1234');

    expect(await lock.changePin('9999', '5678'), isA<UnlockWrongPin>());
    expect(await lock.changePin('1234', '5678'), isA<UnlockDone>());
    lock.lock();
    expect(await lock.unlock('1234'), isA<UnlockWrongPin>());
    expect(await lock.unlock('5678'), isA<UnlockDone>());
  });

  test('turning it off needs the PIN, and forgets it', () async {
    final lock = await withPin('1234');

    expect(await lock.disable('0000'), isA<UnlockWrongPin>());
    expect(lock.isEnabled, isTrue);
    expect(await lock.disable('1234'), isA<UnlockDone>());
    expect(lock.isEnabled, isFalse);
    expect(await secrets.read(AppLock.pinKey), isNull);
  });

  group('biometrics', () {
    late FakeBiometrics biometrics;

    AppLock withBiometrics() => AppLock(
      secrets: secrets,
      settings: settings,
      hasher: _fast,
      biometrics: biometrics,
      clock: () => now,
    );

    setUp(() => biometrics = FakeBiometrics());

    test(
      'are off until turned on, and need the PIN once after a start',
      () async {
        final lock = withBiometrics();
        await lock.load();
        await lock.setPin('1234');
        expect(lock.biometricsOn, isFalse);

        expect(await lock.checkPin('1234'), isA<UnlockDone>());
        await lock.setBiometrics(on: true);
        lock.lock();
        expect(await lock.unlockWithBiometrics('Unlock Ferret'), isTrue);
        expect(lock.isLocked, isFalse);

        final restarted = withBiometrics();
        await restarted.load();
        expect(restarted.biometricsOn, isTrue);
        expect(restarted.canUseBiometrics, isFalse);
        expect(await restarted.unlockWithBiometrics('Unlock Ferret'), isFalse);
        expect(biometrics.prompts, 1);

        expect(await restarted.unlock('1234'), isA<UnlockDone>());
        restarted.lock();
        expect(await restarted.unlockWithBiometrics('Unlock Ferret'), isTrue);
      },
    );

    test('a failed prompt counts as no wrong PIN', () async {
      final lock = withBiometrics();
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      lock.lock();
      biometrics.passes = false;

      for (var index = 0; index < 8; index++) {
        expect(await lock.unlockWithBiometrics('Unlock Ferret'), isFalse);
      }

      expect(lock.isLocked, isTrue);
      expect(lock.failures, 0);
      expect(lock.waitLeft, Duration.zero);
    });

    test('changing the PIN needs the new one once before biometrics', () async {
      final lock = withBiometrics();
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);

      await lock.changePin('1234', '5678');
      lock.lock();

      expect(lock.canUseBiometrics, isFalse);
      expect(await lock.unlock('5678'), isA<UnlockDone>());
      expect(lock.canUseBiometrics, isTrue);
    });

    test('the lock screen offers the prompt by itself once per lock', () async {
      final lock = withBiometrics();
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      lock.lock();

      expect(lock.claimAutoPrompt(), isTrue);
      expect(lock.claimAutoPrompt(), isFalse);
      await lock.unlock('1234');
      lock.lock();
      expect(lock.claimAutoPrompt(), isTrue);
    });

    test('turning the lock off turns biometrics off too', () async {
      final lock = withBiometrics();
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);

      await lock.disable('1234');
      await lock.setPin('4321');

      expect(lock.biometricsOn, isFalse);
    });

    test('a device without a prompt never offers it', () async {
      biometrics = FakeBiometrics(kind: null);
      final lock = withBiometrics();
      await lock.load();
      await lock.setPin('1234');
      await settings.set(AppLock.biometricsKey, true);

      expect(lock.biometricKind, isNull);
      expect(lock.biometricsOn, isFalse);
    });
  });

  group('locking when hidden', () {
    test('defaults per device and follows the choice', () async {
      final phone = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: _fast,
        defaultHiddenLock: HiddenLock.fiveMinutes,
      );
      expect(phone.hiddenDelay, const Duration(minutes: 5));

      await phone.setHiddenLock(HiddenLock.never);
      expect(phone.hiddenDelay, isNull);
      await phone.setHiddenLock(HiddenLock.rightAway);
      expect(phone.hiddenDelay, Duration.zero);
      await phone.setHiddenLock(HiddenLock.fifteenMinutes);
      expect(phone.hiddenDelay, const Duration(minutes: 15));
    });

    test('lists Right away first and Never last', () {
      expect(HiddenLock.values, [
        HiddenLock.rightAway,
        HiddenLock.oneMinute,
        HiddenLock.fiveMinutes,
        HiddenLock.fifteenMinutes,
        HiddenLock.never,
      ]);
    });

    test('keeps what an older Ferret stored, 0 still Never', () async {
      for (final (minutes, choice) in [
        (0, HiddenLock.never),
        (1, HiddenLock.oneMinute),
        (5, HiddenLock.fiveMinutes),
        (15, HiddenLock.fifteenMinutes),
      ]) {
        final older = MemorySettingsStore({
          AppLock.oldHiddenMinutesKey: minutes,
        });
        final lock = AppLock(
          secrets: MemorySecretStore(),
          settings: older,
          hasher: _fast,
          defaultHiddenLock: HiddenLock.fiveMinutes,
        );
        expect(lock.hiddenLock, choice);

        await lock.load();

        expect(lock.hiddenLock, choice);
        expect(older.get<String>(AppLock.hiddenLockKey), choice.name);
        expect(older.get<int>(AppLock.oldHiddenMinutesKey), isNull);
      }
    });
  });

  group('locking again during an unlock', () {
    test('a lock while the PIN is checked keeps Ferret locked', () async {
      final hasher = _GatedHasher();
      final lock = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: hasher,
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      hasher.gate = Completer();

      final unlocking = lock.unlock('1234');
      await pumpEventQueue();
      lock.lock();
      hasher.gate?.complete();

      expect(await unlocking, isA<UnlockDone>());
      expect(lock.isLocked, isTrue);
      hasher.gate = null;
      expect(await lock.unlock('1234'), isA<UnlockDone>());
      expect(lock.isLocked, isFalse);
    });

    test('a lock while the system prompt shows keeps it locked', () async {
      final biometrics = FakeBiometrics();
      final lock = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: _fast,
        biometrics: biometrics,
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      lock.lock();
      final answer = Completer<bool>();
      biometrics.answer = answer;

      final unlocking = lock.unlockWithBiometrics('Unlock Ferret');
      await pumpEventQueue();
      lock.lock();
      answer.complete(true);

      expect(await unlocking, isFalse);
      expect(lock.isLocked, isTrue);
    });

    test('says while the system prompt shows, so a Mac keeps the popover '
        'open behind it', () async {
      final biometrics = FakeBiometrics();
      final lock = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: _fast,
        biometrics: biometrics,
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      lock.lock();
      final answer = Completer<bool>();
      biometrics.answer = answer;
      final seen = <bool>[];
      lock.addListener(() => seen.add(lock.isPrompting));

      final unlocking = lock.unlockWithBiometrics('Unlock Ferret');
      await pumpEventQueue();
      expect(lock.isPrompting, isTrue);
      expect(seen.last, isTrue);
      answer.complete(true);

      expect(await unlocking, isTrue);
      expect(lock.isPrompting, isFalse);
      expect(lock.isLocked, isFalse);
      expect(seen.last, isFalse);

      final failing = Completer<bool>();
      biometrics.answer = failing;
      final confirming = lock.confirmBiometrics('Turn on');
      await pumpEventQueue();
      expect(lock.isPrompting, isTrue);
      expect(seen.last, isTrue);
      failing.completeError(StateError('gone'));
      await expectLater(confirming, throwsStateError);
      expect(lock.isPrompting, isFalse);
      expect(seen.last, isFalse);
    });
  });

  group('a secret store that fails', () {
    late FlakySecretStore flaky;

    AppLock flakyLock() => AppLock(
      secrets: flaky,
      settings: settings,
      hasher: _fast,
      clock: () => now,
    );

    setUp(() => flaky = FlakySecretStore());

    test('to read stays locked, not broken, and is asked again', () async {
      final first = flakyLock();
      await first.load();
      await first.setPin('1234');
      flaky.failReads = true;

      final restarted = flakyLock();
      await restarted.load();

      expect(restarted.isLocked, isTrue);
      expect(restarted.isEnabled, isTrue);
      expect(restarted.isStoreUnavailable, isTrue);
      expect(restarted.isUnreadable, isFalse);
      expect(await restarted.unlock('1234'), isA<UnlockStoreError>());
      expect(restarted.isLocked, isTrue);

      await restarted.retryLoad();
      expect(restarted.isStoreUnavailable, isTrue);

      flaky.failReads = false;
      await restarted.retryLoad();
      expect(restarted.isStoreUnavailable, isFalse);
      expect(restarted.isLocked, isTrue);
      expect(await restarted.unlock('1234'), isA<UnlockDone>());
    });

    test('to read is asked again by the next try', () async {
      final first = flakyLock();
      await first.load();
      await first.setPin('1234');
      flaky.failReads = true;
      final restarted = flakyLock();
      await restarted.load();

      flaky.failReads = false;

      expect(await restarted.unlock('1234'), isA<UnlockDone>());
      expect(restarted.isLocked, isFalse);
    });

    test('to read without any lock mark leaves Ferret open', () async {
      flaky.failReads = true;
      final lock = flakyLock();
      await lock.load();

      expect(lock.isEnabled, isFalse);
      expect(lock.isLocked, isFalse);
    });

    test('to write checks no PIN and says so, without throwing', () async {
      final lock = flakyLock();
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      flaky.failWrites = true;

      expect(await lock.unlock('1234'), isA<UnlockStoreError>());
      expect(await lock.checkPin('1234'), isA<UnlockStoreError>());
      expect(lock.isLocked, isTrue);
      expect(lock.failures, 0);

      flaky.failWrites = false;
      expect(await lock.unlock('1234'), isA<UnlockDone>());
    });

    test('to write the first PIN leaves the lock off', () async {
      final lock = flakyLock();
      await lock.load();
      flaky.failWrites = true;

      expect(await lock.setPin('1234'), isFalse);
      expect(lock.isEnabled, isFalse);
    });

    test('to write a new PIN keeps the old one', () async {
      final lock = flakyLock();
      await lock.load();
      await lock.setPin('1234');
      flaky.writesLeft = 2;

      expect(await lock.changePin('1234', '5678'), isA<UnlockStoreError>());
      flaky.writesLeft = null;
      lock.lock();
      expect(await lock.unlock('5678'), isA<UnlockWrongPin>());
      expect(await lock.unlock('1234'), isA<UnlockDone>());
    });

    test('a wait started again while writes fail throws nothing', () async {
      final lock = flakyLock();
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      for (var index = 0; index < 5; index++) {
        await lock.unlock('0000');
      }
      flaky.failWrites = true;

      now = now.subtract(const Duration(days: 1));

      expect(lock.waitLeft, const Duration(seconds: 30));
      await pumpEventQueue();
    });
  });

  test('starting over waits for a check under way', () async {
    final hasher = _GatedHasher();
    final lock = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: hasher,
      clock: () => now,
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    hasher.gate = Completer();

    final checking = lock.unlock('0000');
    await pumpEventQueue();
    final resetting = lock.reset();
    await pumpEventQueue();
    hasher.gate?.complete();
    await checking;
    await resetting;

    expect(lock.isEnabled, isFalse);
    expect(lock.isLocked, isFalse);
    expect(await secrets.read(AppLock.pinKey), isNull);
  });

  test('changing the PIN hashes the new one beside the check', () async {
    final hasher = _CountingHasher();
    final lock = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: hasher,
      clock: () => now,
    );
    await lock.load();
    await lock.setPin('1234');
    hasher
      ..creates = 0
      ..verifies = 0;

    expect(await lock.changePin('1234', '5678'), isA<UnlockDone>());

    expect(hasher.creates, 1);
    expect(hasher.verifies, 1);
  });

  group('the clock moved', () {
    late Duration uptime;

    AppLock timedLock() => AppLock(
      secrets: secrets,
      settings: settings,
      hasher: _fast,
      clock: () => now,
      uptime: () => uptime,
    );

    Future<AppLock> waiting() async {
      final lock = timedLock();
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      for (var index = 0; index < 5; index++) {
        await lock.unlock('0000');
      }
      return lock;
    }

    setUp(() => uptime = Duration.zero);

    test('forward doesn\'t end a wait early', () async {
      final lock = await waiting();

      now = now.add(const Duration(hours: 1));
      expect(lock.waitLeft, const Duration(seconds: 30));
      expect(await lock.unlock('1234'), isA<UnlockWaiting>());

      uptime += const Duration(seconds: 31);
      expect(lock.waitLeft, Duration.zero);
      expect(await lock.unlock('1234'), isA<UnlockDone>());
    });

    test('the wait ends only once the clock agrees too', () async {
      final lock = await waiting();

      uptime += const Duration(seconds: 31);
      expect(lock.waitLeft, const Duration(seconds: 30));

      now = now.add(const Duration(seconds: 31));
      expect(lock.waitLeft, Duration.zero);
    });

    test('forward and a restart start the wait again', () async {
      await waiting();

      now = now.add(const Duration(hours: 1));
      final restarted = timedLock();
      await restarted.load();

      expect(restarted.waitLeft, const Duration(seconds: 30));
      expect(await restarted.unlock('1234'), isA<UnlockWaiting>());
      now = now.add(const Duration(seconds: 31));
      uptime += const Duration(seconds: 31);
      expect(await restarted.unlock('1234'), isA<UnlockDone>());
    });

    test('a restart during a wait keeps only what is left', () async {
      await waiting();

      now = now.add(const Duration(seconds: 20));
      final restarted = timedLock();
      await restarted.load();

      expect(restarted.waitLeft, const Duration(seconds: 10));
    });
  });

  test('biometrics turned off while the prompt shows keep it locked', () async {
    final biometrics = FakeBiometrics();
    final lock = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: _fast,
      biometrics: biometrics,
      clock: () => now,
    );
    await lock.load();
    await lock.setPin('1234');
    await lock.checkPin('1234');
    await lock.setBiometrics(on: true);
    lock.lock();
    final answer = Completer<bool>();
    biometrics.answer = answer;

    final unlocking = lock.unlockWithBiometrics('Unlock Ferret');
    await pumpEventQueue();
    await lock.setBiometrics(on: false);
    answer.complete(true);

    expect(await unlocking, isFalse);
    expect(lock.isLocked, isTrue);
  });

  group('setting the first PIN', () {
    test('again, once one is set, changes nothing', () async {
      final lock = await withPin('1234');

      expect(await lock.setPin('5678'), isFalse);
      lock.lock();
      expect(await lock.unlock('1234'), isA<UnlockDone>());
    });

    test(
      'from a setup left open while another set one, changes nothing',
      () async {
        final stale = newLock();
        await stale.load();
        await withPin('1234');

        expect(await stale.setPin('5678'), isFalse);
        final restarted = newLock();
        await restarted.load();
        expect(await restarted.unlock('1234'), isA<UnlockDone>());
      },
    );
  });

  group('removing the PIN', () {
    late _StuckDeletes stuck;

    AppLock stuckLock() => AppLock(
      secrets: stuck,
      settings: settings,
      hasher: _fast,
      clock: () => now,
    );

    setUp(() => stuck = _StuckDeletes());

    test('when the record stays, says so and keeps the PIN', () async {
      final lock = stuckLock();
      await lock.load();
      await lock.setPin('1234');
      stuck.stuckKeys.add(AppLock.pinKey);

      expect(await lock.disable('1234'), isA<UnlockStoreError>());
      expect(lock.isEnabled, isTrue);
      final restarted = stuckLock();
      await restarted.load();
      expect(restarted.isLocked, isTrue);
      expect(await restarted.unlock('1234'), isA<UnlockDone>());

      stuck.stuckKeys.clear();
      expect(await lock.disable('1234'), isA<UnlockDone>());
      expect(lock.isEnabled, isFalse);
    });

    test('when a mark stays, starting over fails and stays locked', () async {
      final lock = stuckLock();
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      stuck.stuckKeys.add(AppLock.onKey);

      await expectLater(lock.reset(), throwsStateError);
      expect(lock.isLocked, isTrue);
      expect(await stuck.read(AppLock.pinKey), isNotNull);

      stuck.stuckKeys.clear();
      await lock.reset();
      expect(lock.isLocked, isFalse);
      final restarted = stuckLock();
      await restarted.load();
      expect(restarted.isEnabled, isFalse);
    });
  });

  group('settings that can\'t be written', () {
    late _StuckSettings stuckSettings;

    AppLock lockOn(SettingsStore store) =>
        AppLock(secrets: secrets, settings: store, hasher: _fast);

    setUp(() => stuckSettings = _StuckSettings());

    test('don\'t stop a start with a PIN, which still locks', () async {
      final lock = lockOn(stuckSettings);
      await lock.load();
      await lock.setPin('1234');
      stuckSettings.failWrites = true;

      final restarted = lockOn(stuckSettings);
      await restarted.load();

      expect(restarted.isLocked, isTrue);
    });

    test('leave a changed PIN saying it changed', () async {
      final lock = lockOn(stuckSettings);
      await lock.load();
      await lock.setPin('1234');
      stuckSettings.failWrites = true;

      expect(await lock.changePin('1234', '5678'), isA<UnlockDone>());
      lock.lock();
      expect(await lock.unlock('5678'), isA<UnlockDone>());
    });
  });

  test('a mark kept apart that is gone, and the record\'s own mark unread, '
      'keep it locked', () async {
    final keychain = FlakySecretStore();
    final files = MemorySecretStore();
    AppLock apart() => AppLock(
      secrets: keychain,
      markerSecrets: files,
      settings: settings,
      hasher: _fast,
    );
    final lock = apart();
    await lock.load();
    await lock.setPin('1234');
    await files.delete(AppLock.onKey);
    await settings.set(AppLock.onKey, null);
    keychain.failReads = true;

    final restarted = apart();
    await restarted.load();

    expect(restarted.isLocked, isTrue);
    expect(restarted.isStoreUnavailable, isTrue);
  });

  test(
    'a wait saved again while a check starts is in before starting over',
    () async {
      final gated = _GatedWrites();
      final lock = AppLock(
        secrets: gated,
        settings: settings,
        hasher: _fast,
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      lock.lock();
      for (var index = 0; index < 5; index++) {
        await lock.unlock('0000');
      }
      now = now.subtract(const Duration(days: 1));
      gated.gate = Completer();

      final checking = lock.unlock('1234');
      final resetting = lock.reset();
      await pumpEventQueue();
      gated.gate?.complete();
      await checking;
      await resetting;

      expect(await gated.read(AppLock.pinKey), isNull);
    },
  );

  test('quitting mid-check after too many wrong PINs keeps the wait', () async {
    final hasher = _GatedHasher();
    final lock = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: hasher,
      clock: () => now,
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    for (var index = 0; index < 4; index++) {
      await lock.unlock('0000');
    }
    hasher.gate = Completer();

    unawaited(lock.unlock('0000'));
    await pumpEventQueue();

    final restarted = newLock();
    await restarted.load();
    expect(restarted.failures, 5);
    expect(restarted.waitLeft, const Duration(seconds: 30));
  });

  group('a stored record', () {
    Future<AppLock> loadedWith(Map<String, Object?> changes) async {
      await withPin('1234');
      final stored = await secrets.read(AppLock.pinKey);
      final json = jsonDecode(stored ?? '{}') as Map<String, Object?>;
      await secrets.write(AppLock.pinKey, jsonEncode({...json, ...changes}));
      final restarted = newLock();
      await restarted.load();
      return restarted;
    }

    test('with an empty hash is unreadable, not a wrong PIN', () async {
      final lock = await loadedWith({'hash': ''});

      expect(lock.isUnreadable, isTrue);
      expect(await lock.unlock('1234'), isA<UnlockUnavailable>());
    });

    test('asking for too many rounds is unreadable', () async {
      final lock = await loadedWith({'iterations': 1 << 40});

      expect(lock.isUnreadable, isTrue);
    });

    test('with a wait no clock can hold is unreadable', () async {
      final lock = await loadedWith({
        'failures': 5,
        'wait_until': 9000000000000000,
      });

      expect(lock.isUnreadable, isTrue);
      expect(lock.isLocked, isTrue);
    });
  });

  group('the system prompt', () {
    test('is asked again before it shows', () async {
      final biometrics = FakeBiometrics();
      final lock = AppLock(
        secrets: secrets,
        settings: settings,
        hasher: _fast,
        biometrics: biometrics,
        clock: () => now,
      );
      await lock.load();
      await lock.setPin('1234');
      await lock.checkPin('1234');
      await lock.setBiometrics(on: true);
      lock.lock();

      biometrics.kind = null;

      expect(await lock.unlockWithBiometrics('Unlock Ferret'), isFalse);
      expect(biometrics.prompts, 0);
      expect(lock.biometricKind, isNull);

      biometrics.kind = BiometricKind.fingerprint;
      await lock.refreshBiometrics();
      expect(lock.biometricKind, BiometricKind.fingerprint);
      expect(await lock.unlockWithBiometrics('Unlock Ferret'), isTrue);
    });
  });
}

/// A PIN check that never ends, as when Ferret quits in the middle of one.
class _NeverAnswers extends PinHasher {
  const _NeverAnswers() : super(iterations: 10, onIsolate: false);

  @override
  Future<bool> verify(String pin, PinHash stored) => Completer<bool>().future;
}

/// A PIN check that waits for [gate] while one is set.
class _GatedHasher extends PinHasher {
  _GatedHasher() : super(iterations: 10, onIsolate: false);

  Completer<void>? gate;

  @override
  Future<bool> verify(String pin, PinHash stored) async {
    if (gate case final pending?) {
      await pending.future;
    }

    return super.verify(pin, stored);
  }
}

class _CountingHasher extends PinHasher {
  _CountingHasher() : super(iterations: 10, onIsolate: false);

  int creates = 0;
  int verifies = 0;

  @override
  Future<PinHash> create(String pin) {
    creates++;
    return super.create(pin);
  }

  @override
  Future<bool> verify(String pin, PinHash stored) {
    verifies++;
    return super.verify(pin, stored);
  }
}

/// A secret store that can't remove [stuckKeys].
class _StuckDeletes extends MemorySecretStore {
  final Set<String> stuckKeys = {};

  @override
  Future<void> delete(String key) async {
    if (stuckKeys.contains(key)) {
      throw StateError('The store did not answer');
    }

    return super.delete(key);
  }
}

/// Settings whose writes fail while [failWrites] is on, as a read-only
/// settings folder does.
class _StuckSettings extends MemorySettingsStore {
  bool failWrites = false;

  @override
  Future<void> set(String key, Object? value) async {
    if (failWrites) {
      throw const FileSystemException('Read-only file system');
    }

    return super.set(key, value);
  }
}

/// A secret store whose writes wait for [gate] while one is set.
class _GatedWrites extends MemorySecretStore {
  Completer<void>? gate;

  @override
  Future<void> write(String key, String value) async {
    if (gate case final pending?) {
      await pending.future;
    }

    return super.write(key, value);
  }
}
