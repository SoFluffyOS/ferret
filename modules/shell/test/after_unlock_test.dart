import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

void main() {
  late AppLock lock;
  late AfterUnlock afterUnlock;
  late List<String> done;

  setUp(() async {
    lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await lock.load();
    await lock.setPin('1234');
    lock.lock();
    afterUnlock = AfterUnlock(lock);
    done = [];
  });

  tearDown(() => afterUnlock.dispose());

  test('what was asked for while locked happens once Ferret unlocks, '
      'once', () async {
    afterUnlock.remember(() async => done.add('Recent clips'));
    expect(done, isEmpty);

    await lock.unlock('1234');
    expect(done, ['Recent clips']);

    lock.lock();
    await lock.unlock('1234');
    expect(done, ['Recent clips'], reason: 'not again on the next unlock');
  });

  test('only the newest wish is kept', () async {
    afterUnlock
      ..remember(() async => done.add('Settings'))
      ..remember(() async => done.add('Recent clips'));

    await lock.unlock('1234');

    expect(done, ['Recent clips']);
  });

  test('every view hidden before unlocking, it is forgotten', () async {
    afterUnlock.remember(() async => done.add('Recent clips'));
    lock.setHidden(true);
    lock.setHidden(false);

    await lock.unlock('1234');

    expect(done, isEmpty);
  });

  test('asked for while hidden, it is kept as Ferret shows', () async {
    lock.setHidden(true);
    afterUnlock.remember(() async => done.add('Recent clips'));
    lock.setHidden(false);

    await lock.unlock('1234');

    expect(done, ['Recent clips']);
  });
}
