import 'dart:async';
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

  Future<void> start({
    DateTime Function()? clock,
    bool phoneApproves = true,
  }) async {
    computerLock = TestLock()..setLocked(locked: true);
    phoneLock = TestLock();
    link = await LinkedPinReset.start(
      computerFeature: PinResetFeature(
        lock: computerLock,
        clock: clock,
        random: Random(1),
      ),
      phoneFeature: PinResetFeature(
        lock: phoneLock,
        clock: clock,
        canApprove: phoneApproves,
      ),
    );
    addTearDown(link.stop);
    await pumpEventQueue();
  }

  PinResetFeature computer() => link.computer.feature;
  PinResetFeature phone() => link.phone.feature;
  IncomingPinReset question() => phone().incoming.single;

  test('each side hears whether the other is locked', () async {
    await start();

    expect(phone().isLockedOn('computer-id'), isTrue);
    expect(computer().isLockedOn('phone-id'), isFalse);

    phoneLock.setLocked(locked: true);
    await pumpEventQueue();
    expect(computer().isLockedOn('phone-id'), isTrue);
  });

  test('the phone approves, the computer hears it, and the phone hears it '
      'unlocked only once the computer confirms', () async {
    await start();
    final unlocked = <String>[];
    final subscription = phone().unlockedElsewhere.listen(unlocked.add);
    addTearDown(subscription.cancel);

    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    expect(question().deviceName, 'Work PC');
    expect(computer().waitingOn, 'phone-id');

    await phone().answer(question(), approve: true);

    expect(await outcome, PinResetOutcome.approved);
    await pumpEventQueue();
    expect(unlocked, isEmpty);

    await computer().confirmUnlocked();
    await pumpEventQueue();
    expect(unlocked, ['computer-id']);
    expect(phone().incoming, isEmpty);
  });

  test(
    'only phones and tablets are offered, and only they take a question',
    () async {
      await start(phoneApproves: false);

      final outcome = computer().request('phone-id');
      await pumpEventQueue();

      expect(phone().incoming, isEmpty);
      computer().cancel();
      expect(await outcome, PinResetOutcome.cancelled);
    },
  );

  test('asking again waits longer after each miss', () async {
    var now = DateTime(2026, 12, 5, 9);
    await start(clock: () => now);

    Future<void> miss() async {
      final outcome = computer().request('phone-id');
      await pumpEventQueue();
      await phone().answer(question(), approve: false);
      expect(await outcome, PinResetOutcome.declined);
    }

    await miss();
    expect(await computer().request('phone-id'), PinResetOutcome.coolingDown);
    now = now.add(const Duration(minutes: 1, seconds: 1));
    await miss();
    now = now.add(const Duration(minutes: 1, seconds: 1));
    expect(await computer().request('phone-id'), PinResetOutcome.coolingDown);
    now = now.add(const Duration(minutes: 1));

    final cancelled = computer().request('phone-id');
    await pumpEventQueue();
    computer().cancel();
    expect(await cancelled, PinResetOutcome.cancelled);
    now = now.add(const Duration(minutes: 4));
    expect(await computer().request('phone-id'), PinResetOutcome.coolingDown);
  });

  test('a phone drops a device that asks too often, and says so', () async {
    await start();
    final tooOften = <String>[];
    final subscription = phone().askedTooOften.listen(tooOften.add);
    addTearDown(subscription.cancel);
    final toPhone = link.computer.session;
    if (toPhone == null) {
      fail('no session');
    }

    for (var index = 0; index < 4; index++) {
      await toPhone.send(
        PinResetFeature.featureId,
        PinResetRequest(nonce: List.filled(32, index)),
      );
    }

    expect(question().nonce, List.filled(32, 2));
    expect(tooOften, ['computer-id']);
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
    final stale = PinResetSession(from: link.computer, to: link.phone);
    await toComputer.inject(
      PinResetAnswer(nonce: question().nonce, approved: true),
      over: stale,
    );
    await pumpEventQueue();
    expect(computer().waitingOn, 'phone-id');

    computer().cancel();
    expect(await outcome, PinResetOutcome.cancelled);
    await pumpEventQueue();
    expect(phone().incoming, isEmpty);
  });

  test('an answer to a question that was replaced does nothing', () async {
    var now = DateTime(2026, 12, 5, 9);
    await start(clock: () => now);
    final first = computer().request('phone-id');
    await pumpEventQueue();
    final old = question();
    computer().cancel();
    await first;
    now = now.add(const Duration(minutes: 2));
    final second = computer().request('phone-id');
    await pumpEventQueue();

    await phone().answer(old, approve: true);
    await pumpEventQueue();

    expect(computer().waitingOn, 'phone-id');
    computer().cancel();
    expect(await second, PinResetOutcome.cancelled);
  });

  test('a device everything is off for neither asks nor answers', () async {
    await start();
    computer().isBlocked = (deviceId) => deviceId == 'phone-id';

    expect(computer().canAsk('phone-id'), isFalse);
    expect(await computer().request('phone-id'), PinResetOutcome.unreachable);

    computer().isBlocked = (_) => false;
    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    computer().isBlocked = (deviceId) => deviceId == 'phone-id';
    await phone().answer(question(), approve: true);
    await pumpEventQueue();
    expect(computer().waitingOn, 'phone-id');
    computer().cancel();
    expect(await outcome, PinResetOutcome.cancelled);
  });

  test(
    'a phone never answers a device it blocked after the question came',
    () async {
      await start();
      final outcome = computer().request('phone-id');
      await pumpEventQueue();
      phone().isBlocked = (deviceId) => deviceId == 'computer-id';

      await phone().answer(question(), approve: true);
      await pumpEventQueue();

      expect(link.phone.session?.sent.whereType<PinResetAnswer>(), isEmpty);
      expect(computer().waitingOn, 'phone-id');
      computer().cancel();
      expect(await outcome, PinResetOutcome.cancelled);
    },
  );

  test('cancelling ends a question whose send never finishes', () async {
    await start();
    link.computer.session?.gate = Completer();

    final outcome = computer().request('phone-id');
    await pumpEventQueue();
    computer().cancel();

    expect(await outcome, PinResetOutcome.cancelled);
  });

  test('a stale send failure leaves a newer question waiting', () async {
    await start();
    final oldSession = link.computer.session;
    if (oldSession == null) {
      fail('no session');
    }

    final gate = Completer<void>();
    oldSession.gate = gate;
    final first = computer().request('phone-id');
    await pumpEventQueue();
    computer().onSessionClosed(oldSession);
    expect(await first, PinResetOutcome.unreachable);

    link.connect();
    final second = computer().request('phone-id');
    await pumpEventQueue();
    gate.completeError(StateError('closed'));
    await pumpEventQueue();

    expect(computer().waitingOn, 'phone-id');
    expect(question().nonce, isNotEmpty);
    computer().cancel();
    expect(await second, PinResetOutcome.cancelled);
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
      final old = question();

      async.elapse(const Duration(minutes: 2, seconds: 1));
      PinResetOutcome? ended;
      outcome.then((value) => ended = value);
      async.flushMicrotasks();

      expect(ended, PinResetOutcome.expired);
      expect(phone().incoming, isEmpty);

      phone().answer(old, approve: true);
      async.elapse(const Duration(milliseconds: 10));
      expect(computer().waitingOn, isNull);
    });
  });

  test('a locked phone keeps the question and can\'t approve it', () async {
    await start();
    phoneLock.setLocked(locked: true);
    final outcome = computer().request('phone-id');
    await pumpEventQueue();

    await phone().answer(question(), approve: true);
    await pumpEventQueue();

    expect(phone().incoming, hasLength(1));
    expect(computer().waitingOn, 'phone-id');
    computer().cancel();
    expect(await outcome, PinResetOutcome.cancelled);
  });
}
