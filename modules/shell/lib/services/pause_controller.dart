import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:flutter/foundation.dart';

/// Pauses Ferret: stops listening and connecting until [resume] or the
/// chosen time runs out.
///
/// The pause is kept in settings, so it holds after Ferret restarts, and an
/// iPhone shortcut that runs while Ferret is closed sees it too.
class PauseController extends ChangeNotifier {
  PauseController(this._engine);

  /// Whether Ferret is paused.
  static const pausedKey = 'shell.paused';

  /// When the pause ends by itself, in milliseconds since the epoch. Unset
  /// for "until I resume".
  static const pausedUntilKey = 'shell.paused_until';

  final FerretEngine _engine;
  Timer? _timer;
  DateTime? _until;
  bool _paused = false;
  bool _disposed = false;

  bool get isPaused => _paused;

  /// When the pause ends by itself, or null for "until I resume".
  DateTime? get until => _until;

  /// Whether [settings] hold a pause that hasn't ended by [now].
  static bool isPausedIn(SettingsStore settings, {DateTime? now}) {
    if (settings.get<bool>(pausedKey) != true) {
      return false;
    }

    final until = _storedUntil(settings);
    if (until == null) {
      return true;
    }

    return until.isAfter(now ?? DateTime.now());
  }

  /// Takes up the pause kept in settings, before the engine first starts:
  /// a paused engine stays stopped until [resume].
  Future<void> restore() async {
    await _restore();
    _armEnd();
  }

  /// Takes up the kept pause and starts the engine: all of it, or only
  /// its features while paused, so their screens work without connecting.
  /// A pause that ends right away waits for the features to be up first.
  Future<void> startEngine() async {
    await _restore();
    if (_paused) {
      await _engine.startFeatures();
      _armEnd();
      return;
    }

    await _engine.start();
  }

  Future<void> _restore() async {
    final settings = _engine.settings;
    if (!isPausedIn(settings)) {
      await _forget();
      return;
    }

    _paused = true;
    _until = _storedUntil(settings);
    _notify();
  }

  void _armEnd() {
    if (!_paused) {
      return;
    }

    if (_until case final until?) {
      _timer?.cancel();
      _timer = Timer(until.difference(DateTime.now()), () {
        unawaited(resume());
      });
    }
  }

  Future<void> pause({Duration? duration}) async {
    _timer?.cancel();
    _until = switch (duration) {
      final duration? => DateTime.now().add(duration),
      null => null,
    };
    if (duration != null) {
      _timer = Timer(duration, () => unawaited(resume()));
    }
    await _engine.settings.set(pausedKey, true);
    await _engine.settings.set(pausedUntilKey, _until?.millisecondsSinceEpoch);

    if (!_paused) {
      _paused = true;
      await _engine.stop();
    }

    _notify();
  }

  Future<void> resume() async {
    _timer?.cancel();
    _timer = null;
    _until = null;
    await _forget();
    if (!_paused) {
      return;
    }

    _paused = false;
    await _engine.start();
    _notify();
  }

  static DateTime? _storedUntil(SettingsStore settings) =>
      switch (settings.get<int>(pausedUntilKey)) {
        final milliseconds? => DateTime.fromMillisecondsSinceEpoch(
          milliseconds,
        ),
        null => null,
      };

  Future<void> _forget() async {
    final settings = _engine.settings;
    if (settings.get<bool>(pausedKey) == null &&
        settings.get<int>(pausedUntilKey) == null) {
      return;
    }

    await settings.set(pausedKey, null);
    await settings.set(pausedUntilKey, null);
  }

  /// Starting or stopping the engine takes a while; the app may have shut
  /// this down meanwhile, as quitting from the menu does.
  void _notify() {
    if (_disposed) {
      return;
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
