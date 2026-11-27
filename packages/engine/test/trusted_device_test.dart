import 'dart:typed_data';

import 'package:engine/engine.dart';
import 'package:protocol/protocol.dart';
import 'package:test/test.dart';

TrustedDevice _device(FormFactor formFactor) => TrustedDevice(
  id: 'id',
  name: 'Device',
  platform: .PLATFORM_LINUX,
  formFactor: formFactor,
  publicKey: Uint8List(32),
  pairedAt: DateTime(2026, 11),
);

void main() {
  test('laptops, desktops and servers are computers', () {
    expect(_device(.FORM_FACTOR_LAPTOP).isComputer, isTrue);
    expect(_device(.FORM_FACTOR_DESKTOP).isComputer, isTrue);
    expect(_device(.FORM_FACTOR_SERVER).isComputer, isTrue);
  });

  test('phones, tablets and unknown devices are not', () {
    expect(_device(.FORM_FACTOR_PHONE).isComputer, isFalse);
    expect(_device(.FORM_FACTOR_TABLET).isComputer, isFalse);
    expect(_device(.FORM_FACTOR_UNSPECIFIED).isComputer, isFalse);
  });
}
