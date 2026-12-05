import 'dart:convert';

import 'package:shell/services/pin_hash.dart';

/// Everything about the Ferret PIN, kept as one item in the secret store:
/// the [hash] of the PIN (never the PIN), how many wrong ones came in a
/// row, and the wait they started. One item, so the wait can't be reset
/// without touching the PIN too.
class PinRecord {
  const PinRecord({
    required this.hash,
    this.failures = 0,
    this.waitUntil,
    this.waitStartedAt,
  });

  final PinHash hash;
  final int failures;
  final DateTime? waitUntil;
  final DateTime? waitStartedAt;

  /// The stored form, or null when [stored] isn't one.
  static PinRecord? decode(String? stored) {
    if (stored == null) {
      return null;
    }

    final Object? json;
    try {
      json = jsonDecode(stored);
    } on FormatException {
      return null;
    }

    final hash = PinHash.fromJson(json);
    if (hash == null) {
      return null;
    }

    if (json case {'failures': final int failures} when failures >= 0) {
      final waitUntil = json['wait_until'];
      final waitStartedAt = json['wait_started_at'];
      if (!_isTime(waitUntil) || !_isTime(waitStartedAt)) {
        return null;
      }

      return PinRecord(
        hash: hash,
        failures: failures,
        waitUntil: _time(waitUntil),
        waitStartedAt: _time(waitStartedAt),
      );
    }

    return PinRecord(hash: hash);
  }

  String encode() => jsonEncode({
    ...hash.toJson(),
    'failures': failures,
    'wait_until': ?waitUntil?.millisecondsSinceEpoch,
    'wait_started_at': ?waitStartedAt?.millisecondsSinceEpoch,
  });

  PinRecord withFailures(int count) => PinRecord(
    hash: hash,
    failures: count,
    waitUntil: waitUntil,
    waitStartedAt: waitStartedAt,
  );

  PinRecord waiting({required DateTime from, required DateTime until}) =>
      PinRecord(
        hash: hash,
        failures: failures,
        waitUntil: until,
        waitStartedAt: from,
      );

  PinRecord cleared() => PinRecord(hash: hash);

  /// The furthest a [DateTime] reaches from 1970 either way.
  static const _furthestMilliseconds = 8640000000000000;

  /// Whether a stored wait time is one a [DateTime] can hold; one that
  /// isn't a number is left out as before.
  static bool _isTime(Object? value) => switch (value) {
    final int milliseconds =>
      milliseconds >= -_furthestMilliseconds &&
          milliseconds <= _furthestMilliseconds,
    _ => true,
  };

  static DateTime? _time(Object? value) => switch (value) {
    final int milliseconds => DateTime.fromMillisecondsSinceEpoch(milliseconds),
    _ => null,
  };
}
