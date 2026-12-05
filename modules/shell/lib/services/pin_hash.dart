import 'dart:convert';

/// The Ferret PIN as a `PinRecord` keeps it: never the PIN itself, only
/// PBKDF2-HMAC-SHA256 of it with [salt] in [iterations] rounds.
class PinHash {
  const PinHash({
    required this.salt,
    required this.iterations,
    required this.hash,
  });

  /// Bytes in a SHA-256 hash.
  static const hashLength = 32;

  /// The most rounds a stored hash may ask for: ten times what Ferret
  /// uses, so a damaged record can't keep a check running for minutes.
  static const mostIterations = 2000000;

  final List<int> salt;
  final int iterations;
  final List<int> hash;

  /// The hash in [json], or null when it holds none, or one no PIN could
  /// match or that would take too long to check.
  static PinHash? fromJson(Object? json) {
    try {
      if (json
          case {
            'salt': final String salt,
            'iterations': final int iterations,
            'hash': final String hash,
          }
          when iterations > 0 && iterations <= mostIterations) {
        final digest = base64Decode(hash);
        if (digest.length != hashLength) {
          return null;
        }

        return PinHash(
          salt: base64Decode(salt),
          iterations: iterations,
          hash: digest,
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
