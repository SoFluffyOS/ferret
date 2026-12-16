import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';

/// Builds small `.apk` files with a compiled manifest and, when asked, a
/// resource table, the way Android's build tools lay them out.
abstract final class ApkBuilder {
  static const int labelResource = 0x7f010000;

  /// Writes an app called [packageName] to [path]. Its name is [label]
  /// as plain text, or [resourceLabels] in `resources.arsc` by language
  /// (`''` for the default) behind a `@string` reference.
  static Future<File> write(
    String path, {
    required String packageName,
    String? version,
    String? label,
    Map<String, String> resourceLabels = const {},
    bool utf8Strings = false,
    bool damageResources = false,
    String? split,
    int? versionCode,
    int? versionCodeMajor,
    bool zeroIds = false,
    bool rawReference = false,
  }) async {
    final archive = Archive()
      ..addFile(
        ArchiveFile.bytes(
          'AndroidManifest.xml',
          manifest(
            packageName: packageName,
            version: version,
            label: label,
            labelResource: switch (resourceLabels.isEmpty) {
              true => null,
              false => labelResource,
            },
            utf8Strings: utf8Strings,
            split: split,
            versionCode: versionCode,
            versionCodeMajor: versionCodeMajor,
            zeroIds: zeroIds,
            rawReference: rawReference,
          ),
        ),
      )
      ..addFile(ArchiveFile.bytes('classes.dex', List.filled(64, 7)));
    if (resourceLabels.isNotEmpty) {
      final table = resourceTable(resourceLabels);
      archive.addFile(
        ArchiveFile.bytes(
          'resources.arsc',
          switch (damageResources) {
            // Cut off half way, as a broken download would be.
            true => table.sublist(0, table.length ~/ 2),
            false => table,
          },
        ),
      );
    }

    return File(path).writeAsBytes(ZipEncoder().encodeBytes(archive));
  }

  /// A compiled manifest: a `manifest` element with package, versionCode,
  /// versionName and split, around an `application` with its label. [zeroIds] writes a resource
  /// map entry of 0 for `package` and `split`, as some tools do. A
  /// [labelResource] keeps the `@string/app_name` text beside it when
  /// [rawReference].
  static Uint8List manifest({
    required String packageName,
    String? version,
    int? versionCode,
    int? versionCodeMajor,
    String? label,
    int? labelResource,
    bool utf8Strings = false,
    String? split,
    bool zeroIds = false,
    bool rawReference = false,
  }) {
    // Attribute names with a resource id come first, as aapt2 puts them,
    // so the resource map lines up with them.
    final strings = [
      'versionName', // 0
      'label', // 1
      'versionCode', // 2
      'package', // 3
      'split', // 4
      'manifest', // 5
      'application', // 6
      packageName, // 7
      version ?? '', // 8
      label ?? '', // 9
      split ?? '', // 10
      '@string/app_name', // 11
      'versionCodeMajor', // 12
    ];
    final pool = stringPool(strings, utf8Strings: utf8Strings);
    final resourceMap = _chunk(0x0180, 8, [
      ..._u32(0x0101021c),
      ..._u32(0x01010001),
      ..._u32(0x0101021b),
      if (zeroIds || versionCodeMajor != null) ...[..._u32(0), ..._u32(0)],
      if (versionCodeMajor != null) ...[
        for (var index = 5; index < 12; index++) ..._u32(0),
        ..._u32(0x01010576),
      ],
    ]);
    final manifestElement = _element(5, [
      _stringAttribute(3, 7),
      if (versionCode case final code?) _intAttribute(2, code),
      if (versionCodeMajor case final major?) _intAttribute(12, major),
      if (version != null) _stringAttribute(0, 8),
      if (split != null) _stringAttribute(4, 10),
    ]);
    final applicationElement = _element(6, [
      if (label != null) _stringAttribute(1, 9),
      if (labelResource case final resource?)
        _referenceAttribute(
          1,
          resource,
          raw: switch (rawReference) {
            true => 11,
            false => null,
          },
        ),
    ]);

    return _chunk(0x0003, 8, [
      ...pool,
      ...resourceMap,
      ...manifestElement,
      ...applicationElement,
    ]);
  }

  /// A `resources.arsc` with one string resource, [labelResource], in
  /// each of [labels]' languages.
  static Uint8List resourceTable(Map<String, String> labels) {
    final languages = labels.keys.toList();
    final globalPool = stringPool([
      for (final language in languages) labels[language] ?? '',
    ]);
    final typeStrings = stringPool(['string']);
    final keyStrings = stringPool(['app_name']);
    final types = [
      for (final (index, language) in languages.indexed)
        ..._typeChunk(language: language, stringIndex: index),
    ];
    final packageHeader = <int>[
      ..._u32(0x7f),
      ...List.filled(256, 0),
      ..._u32(288),
      ..._u32(0),
      ..._u32(288 + typeStrings.length),
      ..._u32(0),
      ..._u32(0),
    ];
    final package = _chunk(0x0200, 288, [
      ...packageHeader,
      ...typeStrings,
      ...keyStrings,
      ...types,
    ]);

    return _chunk(0x0002, 12, [..._u32(1), ...globalPool, ...package]);
  }

  static List<int> _typeChunk({
    required String language,
    required int stringIndex,
  }) {
    final config = List.filled(64, 0);
    config.setAll(0, _u32(64));
    if (language.isNotEmpty) {
      config.setAll(8, ascii.encode(language));
    }
    final header = <int>[
      1,
      0,
      ..._u16(0),
      ..._u32(1),
      ..._u32(20 + 64 + 4),
      ...config,
    ];
    final offsets = _u32(0);
    final entry = [..._u16(8), ..._u16(0), ..._u32(0)];
    final value = [..._u16(8), 0, 0x03, ..._u32(stringIndex)];

    return _chunk(0x0201, 20 + 64, [...header, ...offsets, ...entry, ...value]);
  }

  /// A string pool, in UTF-16 unless [utf8Strings].
  static Uint8List stringPool(
    List<String> strings, {
    bool utf8Strings = false,
  }) {
    final data = <int>[];
    final offsets = <int>[];
    for (final string in strings) {
      offsets.add(data.length);
      if (utf8Strings) {
        final bytes = utf8.encode(string);
        data
          ..add(string.length)
          ..add(bytes.length)
          ..addAll(bytes)
          ..add(0);
        continue;
      }

      data.addAll(_u16(string.length));
      for (final unit in string.codeUnits) {
        data.addAll(_u16(unit));
      }
      data.addAll(_u16(0));
    }
    while (data.length % 4 != 0) {
      data.add(0);
    }

    const headerSize = 28;
    final body = <int>[
      ..._u32(strings.length),
      ..._u32(0),
      ..._u32(switch (utf8Strings) {
        true => 1 << 8,
        false => 0,
      }),
      ..._u32(headerSize + offsets.length * 4),
      ..._u32(0),
      for (final offset in offsets) ..._u32(offset),
      ...data,
    ];

    return _chunk(0x0001, headerSize, body);
  }

  static List<int> _element(int name, List<List<int>> attributes) => _chunk(
    0x0102,
    16,
    [
      ..._u32(1),
      ..._u32(0xffffffff),
      ..._u32(0xffffffff),
      ..._u32(name),
      ..._u16(20),
      ..._u16(20),
      ..._u16(attributes.length),
      ..._u16(0),
      ..._u16(0),
      ..._u16(0),
      for (final attribute in attributes) ...attribute,
    ],
  );

  static List<int> _stringAttribute(int name, int value) => [
    ..._u32(0xffffffff),
    ..._u32(name),
    ..._u32(value),
    ..._u16(8),
    0,
    0x03,
    ..._u32(value),
  ];

  static List<int> _referenceAttribute(int name, int resource, {int? raw}) => [
    ..._u32(0xffffffff),
    ..._u32(name),
    ..._u32(raw ?? 0xffffffff),
    ..._u16(8),
    0,
    0x01,
    ..._u32(resource),
  ];

  static List<int> _intAttribute(int name, int value) => [
    ..._u32(0xffffffff),
    ..._u32(name),
    ..._u32(0xffffffff),
    ..._u16(8),
    0,
    0x10,
    ..._u32(value),
  ];

  /// A chunk of [type] whose header is [headerSize] bytes: its type, header
  /// size and size, then [rest].
  static Uint8List _chunk(int type, int headerSize, List<int> rest) =>
      Uint8List.fromList([
        ..._u16(type),
        ..._u16(headerSize),
        ..._u32(8 + rest.length),
        ...rest,
      ]);

  static List<int> _u16(int value) =>
      (ByteData(2)..setUint16(0, value, .little)).buffer.asUint8List();

  static List<int> _u32(int value) =>
      (ByteData(4)..setUint32(0, value, .little)).buffer.asUint8List();
}
