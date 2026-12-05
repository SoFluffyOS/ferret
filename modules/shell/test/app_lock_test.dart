import 'dart:async';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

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

  test('hidden delay defaults per device and follows the choice', () async {
    final phone = AppLock(
      secrets: secrets,
      settings: settings,
      hasher: _fast,
      defaultHiddenMinutes: 5,
    );
    expect(phone.hiddenDelay, const Duration(minutes: 5));

    await phone.setHiddenMinutes(0);
    expect(phone.hiddenDelay, isNull);
    await phone.setHiddenMinutes(15);
    expect(phone.hiddenDelay, const Duration(minutes: 15));
  });
}

/// The system's prompt, answered by the test.
class FakeBiometrics implements BiometricUnlock {
  FakeBiometrics({this.kind = BiometricKind.touchId});

  final BiometricKind? kind;
  bool passes = true;
  int prompts = 0;

  @override
  Future<BiometricKind?> available() async => kind;

  @override
  Future<bool> authenticate(String reason) async {
    prompts++;
    return passes;
  }
}

/// A PIN check that never ends, as when Ferret quits in the middle of one.
class _NeverAnswers extends PinHasher {
  const _NeverAnswers() : super(iterations: 10, onIsolate: false);

  @override
  Future<bool> verify(String pin, PinHash stored) => Completer<bool>().future;
}
