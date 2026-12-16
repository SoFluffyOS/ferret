import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/src/files/res_string_pool.dart';

/// An app's compiled `resources.arsc`, read only as far as finding a
/// string resource, such as the app's name behind `@string/app_name`.
class ResourceTable {
  ResourceTable._(this._data, this._strings, this._types);

  /// Reads [bytes]. Throws a [RangeError] or [FormatException] on a file
  /// that isn't one.
  factory ResourceTable.read(Uint8List bytes) {
    final data = ByteData.sublistView(bytes);
    if (data.getUint16(0, .little) != _tableType) {
      throw const FormatException('Not a resource table');
    }

    ResStringPool? strings;
    final types = <(int, int), List<int>>{};
    var position = data.getUint16(2, .little);
    while (position + 8 <= bytes.length) {
      final type = data.getUint16(position, .little);
      final size = data.getUint32(position + 4, .little);
      if (size < 8 || position + size > bytes.length) {
        break;
      }

      if (type == _stringPoolType && strings == null) {
        strings = ResStringPool.read(data, position);
      }

      if (type == _packageType) {
        _readPackage(data, position, types);
      }

      position += size;
    }

    if (strings == null) {
      throw const FormatException('A resource table without strings');
    }

    return ResourceTable._(data, strings, types);
  }

  static const int _stringPoolType = 0x0001;
  static const int _tableType = 0x0002;
  static const int _packageType = 0x0200;
  static const int _typeType = 0x0201;
  static const int _referenceValue = 0x01;
  static const int _stringValue = 0x03;
  static const int _sparseFlag = 0x01;
  static const int _offset16Flag = 0x02;
  static const int _complexEntry = 0x0001;
  static const int _compactEntry = 0x0008;
  static const int _noEntry = 0xffffffff;
  static const int _noEntry16 = 0xffff;
  static const int _mostReferences = 4;

  final ByteData _data;
  final ResStringPool _strings;

  /// The type chunks by package id and type id: the default language
  /// first, then the rest.
  final Map<(int, int), List<int>> _types;

  /// The text of the string resource [resourceId], in the default
  /// language when there is one. Null when it is no plain string.
  String? stringOf(int resourceId) => _stringOf(resourceId, 0);

  String? _stringOf(int resourceId, int depth) {
    final packageId = resourceId >> 24;
    final typeId = (resourceId >> 16) & 0xff;
    final entryIndex = resourceId & 0xffff;
    for (final chunk in _types[(packageId, typeId)] ?? const <int>[]) {
      final value = _valueIn(chunk, entryIndex);
      if (value == null) {
        continue;
      }

      final (dataType, data) = value;
      if (dataType == _stringValue) {
        return _strings.stringAt(data);
      }

      if (dataType == _referenceValue && depth < _mostReferences) {
        return _stringOf(data, depth + 1);
      }

      return null;
    }

    return null;
  }

  /// The value of entry [index] in the type chunk at [chunk]: its type and
  /// data. Null when that chunk has no such entry, or a complex one.
  (int, int)? _valueIn(int chunk, int index) {
    final offset = _entryOffset(chunk, index);
    if (offset == null) {
      return null;
    }

    // Everything read stays inside this type's own chunk.
    final chunkEnd = chunk + _data.getUint32(chunk + 4, .little);
    final entry = chunk + _data.getUint32(chunk + 16, .little) + offset;
    if (entry + 8 > chunkEnd) {
      return null;
    }

    final flags = _data.getUint16(entry + 2, .little);
    if (flags & _compactEntry != 0) {
      return (flags >> 8, _data.getUint32(entry + 4, .little));
    }

    if (flags & _complexEntry != 0) {
      return null;
    }

    final value = entry + _data.getUint16(entry, .little);
    if (value + 8 > chunkEnd) {
      return null;
    }

    return (_data.getUint8(value + 3), _data.getUint32(value + 4, .little));
  }

  int? _entryOffset(int chunk, int index) {
    final flags = _data.getUint8(chunk + 9);
    final count = _data.getUint32(chunk + 12, .little);
    final offsets = chunk + _data.getUint16(chunk + 2, .little);
    if (flags & _sparseFlag != 0) {
      for (var slot = 0; slot < count; slot++) {
        final at = offsets + slot * 4;
        if (_data.getUint16(at, .little) == index) {
          return _data.getUint16(at + 2, .little) * 4;
        }
      }

      return null;
    }

    if (index >= count) {
      return null;
    }

    if (flags & _offset16Flag != 0) {
      final offset = _data.getUint16(offsets + index * 2, .little);
      return switch (offset) {
        _noEntry16 => null,
        _ => offset * 4,
      };
    }

    final offset = _data.getUint32(offsets + index * 4, .little);
    return switch (offset) {
      _noEntry => null,
      _ => offset,
    };
  }

  static void _readPackage(
    ByteData data,
    int start,
    Map<(int, int), List<int>> types,
  ) {
    final packageId = data.getUint32(start + 8, .little);
    final end = start + data.getUint32(start + 4, .little);
    var position = start + data.getUint16(start + 2, .little);
    while (position + 8 <= end) {
      final type = data.getUint16(position, .little);
      final size = data.getUint32(position + 4, .little);
      if (size < 8 || position + size > end) {
        break;
      }

      if (type == _typeType) {
        final typeId = data.getUint8(position + 8);
        final chunks = types.putIfAbsent((packageId, typeId), () => []);
        // The language sits after the config's size and its mcc and mnc.
        final language = data.getUint16(position + 20 + 8, .little);
        switch (language) {
          case 0:
            chunks.insert(0, position);
          default:
            chunks.add(position);
        }
      }

      position += size;
    }
  }
}
