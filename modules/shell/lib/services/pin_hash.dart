import 'dart:convert';

/// The Ferret PIN as a `PinRecord` keeps it: never the PIN itself, only
/// PBKDF2-HMAC-SHA256 of it with [salt] in [iterations] rounds.
class PinHash {
  const PinHash({
    required this.salt,
    required this.iterations,
    required this.hash,
  });

  final List<int> salt;
  final int iterations;
  final List<int> hash;

  /// The hash in [json], or null when it holds none.
  static PinHash? fromJson(Object? json) {
    try {
      if (json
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

  Map<String, Object?> toJson() => {
    'salt': base64Encode(salt),
    'iterations': iterations,
    'hash': base64Encode(hash),
  };
}
