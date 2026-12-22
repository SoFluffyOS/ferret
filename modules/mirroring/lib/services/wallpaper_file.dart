import 'dart:io';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';

/// Keeps Ferret Desktop's own wallpaper picture in one file, found when
/// first needed, for the desktop of every phone. A new picture replaces
/// the old one whole, so a failed write leaves the old one.
class WallpaperFile implements WallpaperStore {
  WallpaperFile(this._locate);

  final Future<File> Function() _locate;
  Future<File>? _file;

  Future<File> get _found => _file ??= _locate();

  @override
  Future<Uint8List?> read() async {
    try {
      return await (await _found).readAsBytes();
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<void> write(Uint8List bytes) async {
    final target = await _found;
    await target.parent.create(recursive: true);
    final next = File('${target.path}.new');
    await next.writeAsBytes(bytes, flush: true);
    await next.rename(target.path);
  }

  @override
  Future<void> delete() async {
    try {
      await (await _found).delete();
    } on FileSystemException {
      // Already gone.
    }
  }
}
