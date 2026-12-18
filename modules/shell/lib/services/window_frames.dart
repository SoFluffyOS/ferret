import 'dart:ui';

import 'package:core/core.dart';

/// How big each feature window's picture was, and where the window was,
/// by the window's id, so it opens the same way next time. Kept under
/// `shell.window_frames`, for the few windows seen last.
class WindowFrames {
  const WindowFrames(this._store);

  static const key = 'shell.window_frames';

  /// How many windows' frames are kept.
  static const length = 20;

  final SettingsStore? _store;

  /// The frame the window [id] had last, if it had one.
  ({Size picture, Offset? position})? of(String id) {
    final frame = _all()[id];
    if (frame == null) {
      return null;
    }

    final width = _number(frame['width']);
    final height = _number(frame['height']);
    if (width == null || height == null || width <= 0 || height <= 0) {
      return null;
    }

    final x = _number(frame['x']);
    final y = _number(frame['y']);
    return (
      picture: Size(width, height),
      position: switch ((x, y)) {
        (final x?, final y?) => Offset(x, y),
        _ => null,
      },
    );
  }

  /// Keeps the window [id]'s frame, newest first.
  Future<void> keep(String id, {required Size picture, Offset? position}) {
    final store = _store;
    if (store == null) {
      return Future.value();
    }

    final others = _all()..remove(id);
    return store.set(key, {
      id: {
        'width': picture.width,
        'height': picture.height,
        if (position case final position?) ...{
          'x': position.dx,
          'y': position.dy,
        },
      },
      for (final entry in others.entries.take(length - 1))
        entry.key: entry.value,
    });
  }

  Map<String, Map<String, Object?>> _all() => {
    for (final MapEntry(:key, :value)
        in (_store?.get<Map<String, Object?>>(key) ?? const {}).entries)
      if (value case final Map<String, Object?> frame) key: frame,
  };

  static double? _number(Object? value) => switch (value) {
    final num number => number.toDouble(),
    _ => null,
  };
}
