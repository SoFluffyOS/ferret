import 'dart:async';
import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:test/test.dart';

/// Writes of the trusted list wait for [release] when [holdNext] is set,
/// and fail while [failWrites] is set.
class _SlowStore extends MemorySecretStore {
  bool holdNext = false;
  bool failWrites = false;
  final release = Completer<void>();

  @override
  Future<void> write(String key, String value) async {
    if (key == 'ferret.trusted_devices' && holdNext) {
      holdNext = false;
      await release.future;
      return super.write(key, value);
    }

    if (failWrites) {
      throw StateError('The store did not answer');
    }

    return super.write(key, value);
  }
}

TrustedDevice _phone(String id) => TrustedDevice(
  id: id,
  name: 'Phone $id',
  platform: .PLATFORM_ANDROID,
  formFactor: .FORM_FACTOR_PHONE,
  publicKey: Uint8List(32),
  pairedAt: DateTime.utc(2026, 11),
);

void main() {
  test('an older save that lands after a newer one failed still leaves the '
      'list to save again', () async {
    final secrets = _SlowStore();
    final store = await TrustStore.open(secrets);
    await store.save(_phone('a'));
    await store.save(_phone('b'));

    secrets.holdNext = true;
    final older = store.save(_phone('c'));
    secrets.failWrites = true;
    await expectLater(store.remove('a'), throwsStateError);
    secrets.failWrites = false;
    secrets.release.complete();
    await older;

    // The list on disk still has a; removing it again saves once more.
    await store.remove('a');

    final saved = await TrustStore.open(secrets);
    expect(saved.isTrusted('a'), isFalse);
    expect(saved.isTrusted('c'), isTrue);
  });
}
