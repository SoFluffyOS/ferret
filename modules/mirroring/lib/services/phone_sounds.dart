import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/models/mirroring_settings.dart';
import 'package:mirroring/models/view_sound.dart';
import 'package:mirroring/services/phone_sound.dart';

/// Where each phone's sound plays, the one place that decides it: while
/// anything of a phone shows here, its desktop, an app's window or its
/// screen, the sound comes once, however many show it.
///
/// Each of those holds the phone's sound with [hold] while it shows. One
/// run of the sound serves them all, through a route that brings it
/// alone, such as adb. A picture that carries its own sound, such as
/// Ferret's over Wi-Fi, says so with `carried`, and then no other run
/// starts for that phone. With Sound set to play on the phone, nothing
/// runs.
class PhoneSounds {
  PhoneSounds({
    required SoundReach? Function(String deviceId) reachFor,
    required MirroringSettings settings,
    required AudioSink Function() createSink,
    required List<MirrorAudioCodec> codecs,
    DateTime Function()? clock,
  }) : _reachFor = reachFor,
       _settings = settings,
       _createSink = createSink,
       _codecs = codecs,
       _clock = clock;

  final SoundReach? Function(String deviceId) _reachFor;
  final MirroringSettings _settings;
  final AudioSink Function() _createSink;
  final List<MirrorAudioCodec> _codecs;
  final DateTime Function()? _clock;

  final Set<PhoneSoundHold> _holds = {};

  /// The run of each phone's sound, by device id.
  final Map<String, PhoneSound> _runs = {};
  final StreamController<void> _changes = .broadcast();
  bool _disposed = false;

  /// The phones' media players, set by the UI where they come: a phone
  /// whose sound stopped coming without warning, such as with its cable
  /// pulled, is paused through them too, where adb can't reach it.
  PhoneMedia? media;

  /// How long pausing a phone may take before its sound stops anyway.
  static const pauseTimeout = Duration(seconds: 1);

  /// Fires when a phone's sound starts, stops or changes where it stands.
  Stream<void> get changes => _changes.stream;

  /// The way to [deviceId]'s sound now, or null while there is none.
  SoundReach? reachFor(String deviceId) => _reachFor(deviceId);

  /// Holds [deviceId]'s sound while something of it shows: a device id as
  /// Ferret knows the phone, or its serial for one that isn't paired.
  /// [carried] says this one's pictures bring the sound themselves.
  /// [videoPtsUs] gives the time of the picture shown now, when it has the
  /// sound run's clock. Release it when it no longer shows.
  PhoneSoundHold hold(
    String deviceId, {
    bool carried = false,
    int? Function()? videoPtsUs,
  }) {
    final hold = PhoneSoundHold._(this, deviceId, carried, videoPtsUs);
    _holds.add(hold);
    sync();
    return hold;
  }

  /// Where [deviceId]'s sound stands, for what shows it.
  ViewSound stateOf(String deviceId) {
    if (!_settings.sound || _codecs.isEmpty) {
      return .off;
    }

    return _runs[deviceId]?.state ?? .starting;
  }

  /// Starts and stops the runs to match what holds them and the settings
  /// now. Call it when a way to a phone, or a setting, may have changed.
  void sync() {
    if (_disposed) {
      return;
    }

    final wanted = <String>{
      if (_settings.sound && _codecs.isNotEmpty)
        for (final hold in _holds)
          if (!_carried(hold.deviceId)) hold.deviceId,
    };
    for (final deviceId in [..._runs.keys]) {
      if (wanted.contains(deviceId)) {
        continue;
      }

      final run = _runs.remove(deviceId);
      if (run == null) {
        continue;
      }

      // Sent back to the phone on purpose, or carried by a picture now:
      // it goes on. Nothing of the phone shows any more: it pauses first,
      // so it doesn't carry on from the phone's speaker.
      if (!_settings.sound || _carried(deviceId)) {
        unawaited(run.dispose());
        continue;
      }

      unawaited(_pauseThenStop(deviceId, run));
    }

    for (final deviceId in wanted) {
      final run = _runs[deviceId] ??= PhoneSound(
        reach: () => _reachFor(deviceId),
        settings: _settings,
        createSink: _createSink,
        codecs: _codecs,
        videoPtsUs: () => _videoPtsOf(deviceId),
        onChanged: _changed,
        onLost: () => unawaited(_pause(deviceId)),
        clock: _clock,
      );
      run.syncVolume();
      unawaited(run.ensure());
    }

    _changed();
  }

  /// Plays every phone's sound at the volume chosen now.
  void syncVolume() {
    for (final run in _runs.values) {
      run.syncVolume();
    }
  }

  Future<void> _pauseThenStop(String deviceId, PhoneSound run) async {
    if (run.state == .playing) {
      await _pause(deviceId);
    }
    await run.dispose();
  }

  /// Pauses [deviceId] over adb, or else through its media player.
  Future<void> _pause(String deviceId) async {
    if (_reachFor(deviceId) case final reach?) {
      final paused = await reach.route
          .pausePlayback(reach.target)
          .timeout(pauseTimeout, onTimeout: () => false)
          .catchError((Object _) => false);
      if (paused) {
        return;
      }
    }

    final media = this.media;
    final playing = media?.nowPlaying(deviceId);
    if (media == null || playing == null || !playing.playing) {
      return;
    }

    try {
      await media.send(playing, .pause).timeout(pauseTimeout);
    } on Object catch (error) {
      printWarning('Pausing the phone failed', error);
    }
  }

  bool _carried(String deviceId) =>
      _holds.any((hold) => hold.deviceId == deviceId && hold.carried);

  int? _videoPtsOf(String deviceId) {
    for (final hold in _holds) {
      if (hold.deviceId != deviceId) {
        continue;
      }

      if (hold._videoPtsUs?.call() case final pts?) {
        return pts;
      }
    }

    return null;
  }

  void _release(PhoneSoundHold hold) {
    if (_holds.remove(hold)) {
      sync();
    }
  }

  void _changed() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }

  /// Stops every run, such as when Ferret quits, pausing what played here
  /// first, as when nothing of a phone shows any more.
  Future<void> dispose() async {
    _disposed = true;
    _holds.clear();
    final runs = {..._runs};
    _runs.clear();
    await Future.wait([
      for (final MapEntry(key: deviceId, value: run) in runs.entries)
        _pauseThenStop(deviceId, run),
    ]);
    await _changes.close();
  }
}

/// One thing that shows a phone, holding its sound, from
/// [PhoneSounds.hold] until [release].
class PhoneSoundHold {
  PhoneSoundHold._(this._sounds, this.deviceId, this.carried, this._videoPtsUs);

  final PhoneSounds _sounds;
  final String deviceId;
  final bool carried;
  final int? Function()? _videoPtsUs;

  /// Where the phone's sound stands.
  ViewSound get state => _sounds.stateOf(deviceId);

  void release() => _sounds._release(this);
}
