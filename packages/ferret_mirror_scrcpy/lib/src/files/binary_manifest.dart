import 'dart:typed_data';

import 'package:ferret_mirror_scrcpy/src/files/res_string_pool.dart';
import 'package:ferret_mirror_scrcpy/src/files/resource_table.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// An app's compiled `AndroidManifest.xml`, read only as far as what the
/// app is: its package, its version and its name.
abstract final class BinaryManifest {
  static const int _xmlType = 0x0003;
  static const int _stringPoolType = 0x0001;
  static const int _resourceMapType = 0x0180;
  static const int _startElementType = 0x0102;
  static const int _referenceValue = 0x01;
  static const int _stringValue = 0x03;
  static const int _noString = 0xffffffff;

  static const int _labelId = 0x01010001;
  static const int _versionNameId = 0x0101021c;
  static const int _versionCodeId = 0x0101021b;
  static const int _versionCodeMajorId = 0x01010576;
  static const int _firstIntValue = 0x10;
  static const int _lastIntValue = 0x1f;

  /// Reads [bytes], with [resources] for a name that is a resource. Null
  /// when it isn't a manifest or names no package. Throws a [RangeError]
  /// on a damaged file.
  static AppPackage? read(Uint8List bytes, {ResourceTable? resources}) {
    final data = ByteData.sublistView(bytes);
    if (bytes.length < 8 || data.getUint16(0, .little) != _xmlType) {
      return null;
    }

    final reader = _Reader(data, resources);
    var position = data.getUint16(2, .little);
    while (position + 8 <= bytes.length && !reader.isDone) {
      final type = data.getUint16(position, .little);
      final size = data.getUint32(position + 4, .little);
      if (size < 8 || position + size > bytes.length) {
        break;
      }

      switch (type) {
        case _stringPoolType:
          reader.strings ??= ResStringPool.read(data, position);
        case _resourceMapType:
          reader.readResourceMap(position, size);
        case _startElementType:
          reader.readElement(position);
      }

      position += size;
    }

    return reader.result;
  }
}

/// Walks the manifest's elements until `<application>`.
class _Reader {
  _Reader(this._data, this._resources);

  final ByteData _data;
  final ResourceTable? _resources;
  ResStringPool? strings;
  List<int> _resourceIds = const [];
  String? _packageName;
  String? _version;
  int? _versionCode;
  int? _versionCodeMajor;
  String? _label;
  String? _split;
  bool isDone = false;

  AppPackage? get result {
    final packageName = _packageName;
    if (packageName == null || packageName.isEmpty) {
      return null;
    }

    return AppPackage(
      packageName: packageName,
      label: _label,
      version: _version,
      // Android's whole version code: the major word above the usual one.
      versionCode: switch (_versionCode) {
        final low? => ((_versionCodeMajor ?? 0) << 32) | low,
        null => null,
      },
      split: _split,
    );
  }

  void readResourceMap(int position, int size) {
    final headerSize = _data.getUint16(position + 2, .little);
    _resourceIds = [
      for (var at = position + headerSize; at + 4 <= position + size; at += 4)
        _data.getUint32(at, .little),
    ];
  }

  void readElement(int position) {
    final element = strings?.stringAt(_data.getUint32(position + 20, .little));
    if (element != 'manifest' && element != 'application') {
      return;
    }

    final attributesStart =
        position + 16 + _data.getUint16(position + 24, .little);
    final attributeSize = _data.getUint16(position + 26, .little);
    final attributeCount = _data.getUint16(position + 28, .little);
    for (var index = 0; index < attributeCount; index++) {
      _readAttribute(element, attributesStart + index * attributeSize);
    }

    isDone = element == 'application';
  }

  void _readAttribute(String? element, int position) {
    final nameIndex = _data.getUint32(position + 4, .little);
    final name = strings?.stringAt(nameIndex);
    // A zero in the map, as some tools write it, is no resource at all.
    final resourceId = switch (nameIndex < _resourceIds.length) {
      true when _resourceIds[nameIndex] != 0 => _resourceIds[nameIndex],
      _ => null,
    };
    switch (element) {
      case 'manifest' when name == 'package' && resourceId == null:
        _packageName = _valueAt(position);
      case 'manifest' when name == 'split' && resourceId == null:
        _split = _valueAt(position);
      case 'manifest'
          when resourceId == BinaryManifest._versionCodeId ||
              (resourceId == null && name == 'versionCode'):
        _versionCode = _intAt(position);
      case 'manifest'
          when resourceId == BinaryManifest._versionCodeMajorId ||
              (resourceId == null && name == 'versionCodeMajor'):
        _versionCodeMajor = _intAt(position);
      case 'manifest'
          when resourceId == BinaryManifest._versionNameId ||
              (resourceId == null && name == 'versionName'):
        _version = _valueAt(position);
      case 'application'
          when resourceId == BinaryManifest._labelId ||
              (resourceId == null && name == 'label'):
        _label = _valueAt(position);
    }
  }

  /// A string resource it points to, or a plain string. A reference
  /// comes first: a tool may keep the `@string/…` text beside it.
  String? _valueAt(int position) {
    final raw = _data.getUint32(position + 8, .little);
    final dataType = _data.getUint8(position + 15);
    final value = _data.getUint32(position + 16, .little);
    if (dataType == BinaryManifest._referenceValue) {
      return _resources?.stringOf(value);
    }

    if (raw != BinaryManifest._noString) {
      return strings?.stringAt(raw);
    }

    return switch (dataType) {
      BinaryManifest._stringValue => strings?.stringAt(value),
      _ => null,
    };
  }

  /// A number, such as the version code.
  int? _intAt(int position) {
    final dataType = _data.getUint8(position + 15);
    final value = _data.getUint32(position + 16, .little);
    if (dataType < BinaryManifest._firstIntValue ||
        dataType > BinaryManifest._lastIntValue) {
      return null;
    }

    return value;
  }
}
