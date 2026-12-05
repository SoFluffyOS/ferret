import 'dart:math';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/app_lock.dart';
import 'package:shell/shell.dart';

import 'support/linked_pin_reset.dart';

void main() {
  late TestLock computerLock;
  late TestLock phoneLock;
  late LinkedPinReset link;

  Future<void> start({DateTime Function()? clock}) async {
    computerLock = TestLock()..setLocked(locked: true);
    phoneLock = TestLock();
    link = await LinkedPinReset.start(
      computerFeature: PinResetFeature(
        lock: computerLock,
        clock: clock,
        random: Random(1),
      ),
      phoneFeature: PinResetFeature(lock: phoneLock, clock: clock),
    );
    await pumpEventQueue();
  }

  PinResetFeature computer() => link.computer.feature;
  PinResetFeature phone() => link.phone.feature;

  test('each side hears whether the other is locked', () async {
    await start();

    expect(phone().isLockedOn('computer-id'), isTrue);
    expect(computer().isLockedOn('phone-id'), isFalse);

    phoneLock.setLocked(locked: true);
    await pumpEventQueue();
    expect(computer().isLockedOn('phone-id'), isTrue);
  });

  test('the phone approves, the computer hears it, and the phone hears it '
      'unlocked', () async {
    await start();
    final unlocked = <String>[];
    phone().unlockedElsewhere.listen(unlocked.add);

    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    expect(phone().incoming.single.deviceName, 'Work PC');
    expect(computer().waitingOn, 'phone-id');

    await phone().answer('computer-id', approve: true);

    expect(await outcome, PinResetOutcome.approved);
    await pumpEventQueue();
    expect(unlocked, ['computer-id']);
    expect(phone().incoming, isEmpty);
    expect(computer().waitingOn, isNull);
  });

  test('a decline is refused, and asking again waits a minute', () async {
    var now = DateTime(2026, 12, 5, 9);
    await start(clock: () => now);

    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    await phone().answer('computer-id', approve: false);

    expect(await outcome, PinResetOutcome.declined);
    expect(await computer().request('phone-id'), PinResetOutcome.coolingDown);
    now = now.add(const Duration(minutes: 2));
    final again = computer().request('phone-id');
    await pumpEventQueue();
    expect(phone().incoming, hasLength(1));
    computer().cancel();
    expect(await again, PinResetOutcome.cancelled);
  });

  test('an answer for another nonce or on another session counts for '
      'nothing', () async {
    await start();
    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    final toComputer = link.phone.session;
    if (toComputer == null) {
      fail('no session');
    }

    await toComputer.inject(
      PinResetAnswer(nonce: List.filled(32, 7), approved: true),
    );
    final stale = PinResetSession(from: link.phone, to: link.computer);
    await stale.inject(
      PinResetAnswer(nonce: phone().incoming.single.nonce, approved: true),
      over: stale,
    );
    await pumpEventQueue();
    expect(computer().waitingOn, 'phone-id');

    computer().cancel();
    expect(await outcome, PinResetOutcome.cancelled);
    await pumpEventQueue();
    expect(phone().incoming, isEmpty);
  });

  test('one question at a time', () async {
    await start();

    final first = computer().request('phone-id');
    await pumpEventQueue();

    expect(await computer().request('phone-id'), PinResetOutcome.busy);
    computer().cancel();
    expect(await first, PinResetOutcome.cancelled);
  });

  test('a question expires after two minutes, on both sides', () {
    fakeAsync((async) {
      final clock = async.getClock(DateTime(2026, 12, 5, 9));
      late Future<PinResetOutcome> outcome;
      start(clock: clock.now).then((_) {
        outcome = computer().request('phone-id');
      });
      async.elapse(const Duration(milliseconds: 10));
      expect(phone().incoming, hasLength(1));

      async.elapse(const Duration(minutes: 2, seconds: 1));
      PinResetOutcome? ended;
      outcome.then((value) => ended = value);
      async.flushMicrotasks();

      expect(ended, PinResetOutcome.expired);
      expect(phone().incoming, isEmpty);

      phone().answer('computer-id', approve: true);
      async.elapse(const Duration(milliseconds: 10));
      expect(computer().waitingOn, isNull);
    });
  });

  test('a locked phone keeps the question and can\'t approve it', () async {
    await start();
    phoneLock.setLocked(locked: true);
    final outcome = computer().request('phone-id');
    await pumpEventQueue();

    await phone().answer('computer-id', approve: true);
    await pumpEventQueue();

    expect(phone().incoming, hasLength(1));
    expect(computer().waitingOn, 'phone-id');
    computer().cancel();
    expect(await outcome, PinResetOutcome.cancelled);
  });
}
