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

    return switch (json) {
      {'failures': final int failures} when failures >= 0 => PinRecord(
        hash: hash,
        failures: failures,
        waitUntil: _time(json['wait_until']),
        waitStartedAt: _time(json['wait_started_at']),
      ),
      _ => PinRecord(hash: hash),
    };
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

  static DateTime? _time(Object? value) => switch (value) {
    final int milliseconds => DateTime.fromMillisecondsSinceEpoch(milliseconds),
    _ => null,
  };
}
