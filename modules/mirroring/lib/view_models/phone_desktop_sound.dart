import 'dart:async';

import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';
import 'package:mirroring/feature/mirroring_feature.dart';

/// A phone's sound in its desktop's notification panel: its volume here,
/// and whether it plays here or stays on the phone. One setting with Show
/// screen's Sound, so both always agree.
class PhoneDesktopSound extends ChangeNotifier implements SoundOutput {
  PhoneDesktopSound(this._feature) {
    _changes = _feature.changes.listen((_) => notifyListeners());
  }

  final MirroringFeature _feature;
  late final StreamSubscription<void> _changes;

  @override
  double get volume => _feature.settings.soundVolume;

  @override
  void setVolume(double volume) {
    if (_feature.viewer case final viewer?) {
      unawaited(viewer.setSoundVolume(volume));
      return;
    }

    unawaited(_feature.settings.setSoundVolume(volume));
  }

  /// Null where this computer plays no sound at all.
  @override
  bool? get playsHere {
    if (_feature.audioCodecs.isEmpty) {
      return null;
    }

    return _feature.settings.sound;
  }

  /// Through Show screen's own switch, which knows what its picture does
  /// with the sound.
  @override
  void setPlaysHere(bool here) {
    if (_feature.viewer case final viewer?) {
      unawaited(viewer.setSound(here));
      return;
    }

    unawaited(_feature.settings.setSound(here));
  }

  @override
  void dispose() {
    unawaited(_changes.cancel());
    super.dispose();
  }
}
