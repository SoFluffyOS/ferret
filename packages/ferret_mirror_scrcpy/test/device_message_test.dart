import 'dart:convert';
import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:flutter_test/flutter_test.dart';

/// The bytes are the ones scrcpy 5.0.1's `DeviceMessageWriter.java` writes.
void main() {
  List<int> clipboard(String text) {
    final bytes = utf8.encode(text);
    return [
      DeviceMessageReader.typeClipboard,
      ...(ByteData(4)..setUint32(0, bytes.length)).buffer.asUint8List(),
      ...bytes,
    ];
  }

  List<int> ack(int sequence) => [
    DeviceMessageReader.typeAckClipboard,
    ...(ByteData(8)..setUint64(0, sequence)).buffer.asUint8List(),
  ];

  List<int> uhidOutput(List<int> data) => [
    DeviceMessageReader.typeUhidOutput,
    0,
    1,
    ...(ByteData(2)..setUint16(0, data.length)).buffer.asUint8List(),
    ...data,
  ];

  String? textOf(DeviceMessage message) => switch (message) {
    DeviceClipboard(:final text) => text,
  };

  test('reads the device clipboard, accents and emoji included', () {
    final reader = DeviceMessageReader();

    final messages = reader.add(clipboard('Café 🦊'));

    expect(messages.map(textOf), ['Café 🦊']);
  });

  test('a message split over chunks comes once it is whole', () {
    final reader = DeviceMessageReader();
    final bytes = clipboard('hello');

    expect(reader.add(bytes.sublist(0, 3)), isEmpty);
    expect(reader.add(bytes.sublist(3, 7)), isEmpty);
    expect(reader.add(bytes.sublist(7)).map(textOf), ['hello']);
  });

  test('cleared, a half-read message is gone', () {
    final reader = DeviceMessageReader();

    expect(reader.add(clipboard('a secret').sublist(0, 7)), isEmpty);
    reader.clear();

    expect(reader.add(clipboard('hello')).map(textOf), ['hello']);
  });

  test('acknowledgements and keyboard output are read past', () {
    final reader = DeviceMessageReader();

    final messages = reader.add([
      ...ack(7),
      ...uhidOutput([1, 2, 3]),
      ...clipboard('after'),
    ]);

    expect(messages.map(textOf), ['after']);
  });

  test('an unknown type drops the rest instead of reading garbage', () {
    final reader = DeviceMessageReader();

    final messages = reader.add([
      ...clipboard('kept'),
      99,
      ...clipboard('lost'),
    ]);

    expect(messages.map(textOf), ['kept']);
    expect(reader.add(clipboard('next')).map(textOf), ['next']);
  });
}
