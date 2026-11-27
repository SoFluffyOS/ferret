import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The updater compares a release's tag with `ferretVersion`
/// (`lib/wiring/ferret_version.dart`); one left behind after a bump would
/// offer the same update again and again.
void main() {
  test('ferretVersion is the version pubspec.yaml has', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final source = File(
      'lib/wiring/ferret_version.dart',
    ).readAsStringSync();
    final version = RegExp(
      r'^version:\s*([^+\s]+)',
      multiLine: true,
    ).firstMatch(pubspec)?.group(1);
    final appVersion = RegExp(
      r"ferretVersion\s*=\s*'([^']+)'",
    ).firstMatch(source)?.group(1);

    expect(version, isNotNull);
    expect(appVersion, version);
  });
}
