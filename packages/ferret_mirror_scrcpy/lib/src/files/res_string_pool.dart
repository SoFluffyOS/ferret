import 'dart:convert';
import 'dart:typed_data';

/// One string pool of Android's compiled resources (`ResStringPool`), as
/// in a binary `AndroidManifest.xml` or `resources.arsc`: strings by
/// index, in UTF-8 or UTF-16.
class ResStringPool {
  ResStringPool._(this._data, this._offsets, this._stringsStart, this._utf8);

  /// Reads the pool whose chunk starts at [start] in [data].
  factory ResStringPool.read(ByteData data, int start) {
    final headerSize = data.getUint16(start + 2, .little);
    final count = data.getUint32(start + 8, .little);
    final flags = data.getUint32(start + 16, .little);
    final stringsStart = data.getUint32(start + 20, .little);
    final offsets = [
      for (var index = 0; index < count; index++)
        data.getUint32(start + headerSize + index * 4, .little),
    ];

    return ResStringPool._(
      data,
      offsets,
      start + stringsStart,
      flags & _utf8Flag != 0,
    );
  }

  static const int _utf8Flag = 1 << 8;

  final ByteData _data;
  final List<int> _offsets;
  final int _stringsStart;
  final bool _utf8;

  int get length => _offsets.length;

  /// The string at [index], or null past the end.
  String? stringAt(int index) {
    if (index < 0 || index >= _offsets.length) {
      return null;
    }

    final position = _stringsStart + _offsets[index];
    if (_utf8) {
      return _utf8At(position);
    }

    return _utf16At(position);
  }

  /// A UTF-8 string starts with its length in UTF-16 units, then in bytes,
  /// each in one byte or two.
  String _utf8At(int position) {
    final (_, afterChars) = _utf8Length(position);
    final (byteCount, start) = _utf8Length(afterChars);
    final bytes = Uint8List.sublistView(_data, start, start + byteCount);

    return utf8.decode(bytes, allowMalformed: true);
  }

  (int, int) _utf8Length(int position) {
    final first = _data.getUint8(position);
    if (first & 0x80 == 0) {
      return (first, position + 1);
    }

    final second = _data.getUint8(position + 1);
    return (((first & 0x7f) << 8) | second, position + 2);
  }

  /// A UTF-16 string starts with its length in units, in one unit or two.
  String _utf16At(int position) {
    final first = _data.getUint16(position, .little);
    final (count, start) = switch (first & 0x8000) {
      0 => (first, position + 2),
      _ => (
        ((first & 0x7fff) << 16) | _data.getUint16(position + 2, .little),
        position + 4,
      ),
    };
    final units = [
      for (var index = 0; index < count; index++)
        _data.getUint16(start + index * 2, .little),
    ];

    return String.fromCharCodes(units);
  }
}
