import 'dart:convert';

/// What the secret store keeps of the Ferret PIN: never the PIN itself,
/// only PBKDF2-HMAC-SHA256 of it with [salt] in [iterations] rounds.
class PinHash {
  const PinHash({
    required this.salt,
    required this.iterations,
    required this.hash,
  });

  final List<int> salt;
  final int iterations;
  final List<int> hash;

  /// The stored form, or null when [stored] isn't one.
  static PinHash? decode(String? stored) {
    if (stored == null) {
      return null;
    }

    try {
      if (jsonDecode(stored)
          case {
            'salt': final String salt,
            'iterations': final int iterations,
            'hash': final String hash,
          }
          when iterations > 0) {
        return PinHash(
          salt: base64Decode(salt),
          iterations: iterations,
          hash: base64Decode(hash),
        );
      }
    } on FormatException {
      return null;
    }

    return null;
  }

  String encode() => jsonEncode({
    'salt': base64Encode(salt),
    'iterations': iterations,
    'hash': base64Encode(hash),
  });
}
