import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:shell/services/pbkdf2_sha256.dart';
import 'package:shell/services/pin_hash.dart';

/// Turns a PIN into a [PinHash] and checks a PIN against one, on another
/// isolate so the lock screen keeps drawing meanwhile.
class PinHasher {
  const PinHasher({this.iterations = defaultIterations, this.onIsolate = true});

  /// About 100 to 250 ms on a recent computer, quick enough to unlock.
  /// It slows guessing down, but can't keep a copied hash safe: a 6-digit
  /// PIN has only a million choices, which a graphics card tries within
  /// hours, a 4-digit one within minutes. The lock screen's own waits are
  /// what stop guessing at the screen.
  static const int defaultIterations = 200000;

  static const int saltLength = 16;

  final int iterations;

  /// Off in tests, which have no time to spare for an isolate.
  final bool onIsolate;

  Future<PinHash> create(String pin) async {
    final random = Random.secure();
    final salt = [
      for (var index = 0; index < saltLength; index++) random.nextInt(256),
    ];
    final hash = await _derive(pin, salt, iterations);

    return PinHash(salt: salt, iterations: iterations, hash: hash);
  }

  /// Whether [pin] is the one [stored] was made from. Takes as long
  /// whatever the PIN, and compares every byte.
  Future<bool> verify(String pin, PinHash stored) async {
    final hash = await _derive(pin, stored.salt, stored.iterations);

    return sameBytes(hash, stored.hash);
  }

  static bool sameBytes(List<int> left, List<int> right) {
    var difference = left.length ^ right.length;
    final length = min(left.length, right.length);
    for (var index = 0; index < length; index++) {
      difference |= left[index] ^ right[index];
    }

    return difference == 0;
  }

  Future<List<int>> _derive(String pin, List<int> salt, int rounds) async {
    final password = utf8.encode(pin);
    if (!onIsolate) {
      return Pbkdf2Sha256.derive(password, salt, iterations: rounds);
    }

    return Isolate.run(
      () => Pbkdf2Sha256.derive(password, salt, iterations: rounds),
    );
  }
}
