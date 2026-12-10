import 'dart:convert';
import 'dart:typed_data';

/// What scrcpy's server says back on the control socket, as
/// `DeviceMessageWriter.java` of the pinned version writes it.
sealed class DeviceMessage {
  const DeviceMessage();
}

/// The device's clipboard changed to [text].
class DeviceClipboard extends DeviceMessage {
  const DeviceClipboard(this.text);

  final String text;
}

/// Reads [DeviceMessage]s from the control socket's bytes, whatever sizes
/// they arrive in. Only the clipboard is kept: acknowledgements and a
/// virtual keyboard's output are read past.
class DeviceMessageReader {
  static const int typeClipboard = 0;
  static const int typeAckClipboard = 1;
  static const int typeUhidOutput = 2;

  final BytesBuilder _pending = .new(copy: false);

  /// Drops the part of a message still waiting for its other bytes, as
  /// when the connection is gone.
  void clear() => _pending.clear();

  /// The messages [chunk] completes. Bytes of an unknown type can't be
  /// read past, so they and everything after them are dropped.
  List<DeviceMessage> add(List<int> chunk) {
    _pending.add(chunk);
    final bytes = _pending.takeBytes();
    final data = ByteData.sublistView(bytes);
    final messages = <DeviceMessage>[];
    var at = 0;
    while (at < bytes.length) {
      final size = _sizeAt(data, at);
      if (size == null) {
        _pending.add(Uint8List.sublistView(bytes, at));
        return messages;
      }

      if (size < 0) {
        return messages;
      }

      if (data.getUint8(at) == typeClipboard) {
        final text = utf8.decode(
          Uint8List.sublistView(bytes, at + 5, at + size),
          allowMalformed: true,
        );
        messages.add(DeviceClipboard(text));
      }

      at += size;
    }

    return messages;
  }

  /// The whole size of the message at [at], null while it hasn't all
  /// arrived, or -1 for a type this doesn't know.
  static int? _sizeAt(ByteData data, int at) {
    final left = data.lengthInBytes - at;
    final size = switch (data.getUint8(at)) {
      typeClipboard when left >= 5 => 5 + data.getUint32(at + 1),
      typeAckClipboard => 9,
      typeUhidOutput when left >= 5 => 5 + data.getUint16(at + 3),
      typeClipboard || typeUhidOutput => null,
      _ => -1,
    };
    if (size == null || size < 0 || size <= left) {
      return size;
    }

    return null;
  }
}
