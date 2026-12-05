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
      final hash = PinHash.decode(stored);
      expect(hash?.salt, hasLength(PinHasher.saltLength));
      expect(hash?.iterations, 1000);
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

    test('never wait longer than 15 min when the clock went back', () async {
      final lock = await withPin('1234');
      await settings.set(
        AppLock.waitUntilKey,
        now.add(const Duration(days: 3)).millisecondsSinceEpoch,
      );

      expect(lock.waitLeft, AppLock.longestWait);
    });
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
