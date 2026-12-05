import 'dart:convert';
import 'dart:math';

import 'package:cryptography/dart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

String _hex(List<int> bytes) =>
    [for (final byte in bytes) byte.toRadixString(16).padLeft(2, '0')].join();

void main() {
  test('matches RFC 7914 with one round', () {
    final key = Pbkdf2Sha256.derive(
      utf8.encode('passwd'),
      utf8.encode('salt'),
      iterations: 1,
      length: 64,
    );

    expect(
      _hex(key),
      '55ac046e56e3089fec1691c22544b605f94185216dde0465e68b9d57c20dacbc'
      '49ca9cccf179b645991664b39d77ef317c71b845b1e30bd509112041d3a19783',
    );
  });

  test('matches RFC 7914 with 80,000 rounds', () {
    final key = Pbkdf2Sha256.derive(
      utf8.encode('Password'),
      utf8.encode('NaCl'),
      iterations: 80000,
      length: 64,
    );

    expect(
      _hex(key),
      '4ddcd8f60b98be21830cee5ef22701f9641a4418d04c0414aeff08876b34ab56'
      'a1d425a1225833549adb841b51c9b3176a272bdebba1d078478f62b397f33c8d',
    );
  });

  test('matches package:cryptography for PINs, salts and long keys', () async {
    final random = Random(7);
    for (final password in ['1234', '987654', 'x' * 100]) {
      final salt = [
        for (var index = 0; index < 16; index++) random.nextInt(256),
      ];
      final reference = await const DartPbkdf2(
        macAlgorithm: DartHmac(DartSha256()),
        iterations: 1000,
        bits: 256,
      ).deriveKeyFromPassword(password: password, nonce: salt);

      expect(
        Pbkdf2Sha256.derive(utf8.encode(password), salt, iterations: 1000),
        await reference.extractBytes(),
      );
    }
  });
}
