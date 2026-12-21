import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/models/mirroring_settings.dart';

/// The way to a phone's sound: a route that brings it alone, and the
/// phone on it.
typedef SoundReach = ({SoundRoute route, MirrorTarget target});

/// A phone's sound, played on this computer while its apps show here, as
/// a computer plays its own apps' sound: the phone goes quiet meanwhile,
/// and plays it again once this stops.
///
/// It needs Android 11; on an older phone, or one that can't, the sound
/// stays on the phone and this tries no more.
class PhoneDesktopSound {
  PhoneDesktopSound({
    required this.reach,
    required MirroringSettings settings,
    required AudioSink Function() createSink,
    required List<MirrorAudioCodec> codecs,
    DateTime Function()? clock,
  }) : _settings = settings,
       _createSink = createSink,
       _codecs = codecs,
       _clock = clock ?? DateTime.now;

  /// The way to the phone now, or null while there is none, such as with
  /// no cable.
  final SoundReach? Function() reach;

  final MirroringSettings _settings;
  final AudioSink Function() _createSink;
  final List<MirrorAudioCodec> _codecs;
  final DateTime Function() _clock;

  MirrorFeed? _feed;
  StreamSubscription<FeedEvent>? _events;
  AudioPlayout? _playout;
  bool _opening = false;
  bool _gaveUp = false;
  bool _disposed = false;

  /// Whether the phone's sound is coming here now.
  bool get isOn => _feed != null;

  /// Starts the sound unless it comes already, can't, or is meant to stay
  /// on the phone. Call it again whenever the way to the phone may have
  /// changed, such as when a cable came in.
  Future<void> ensure() async {
    if (_disposed || _gaveUp || _opening || _feed != null) {
      return;
    }

    if (!_settings.sound || _codecs.isEmpty) {
      return;
    }

    final reach = this.reach();
    if (reach == null) {
      return;
    }

    _opening = true;
    final MirrorFeed feed;
    try {
      feed = await reach.route.openSound(reach.target, _codecs);
    } on Object catch (error) {
      _opening = false;
      printWarning('The phone\'s sound did not start', error);
      return;
    }

    _opening = false;
    if (_disposed) {
      await feed.stop();
      return;
    }

    _feed = feed;
    _events = feed.events.listen(_onEvent);
  }

  void _onEvent(FeedEvent event) {
    switch (event) {
      case FeedAudioConfigured(:final config):
        unawaited(_play(config));
      case FeedAudio(:final packet):
        _playout?.add(packet);
      case FeedAudioUnavailable(:final reason):
        printWarning('The phone\'s sound stays on the phone: ${reason.name}');
        _gaveUp = true;
      case FeedEnded(:final reason):
        // A cable that came out may come back; anything else would end
        // the same way again.
        if (reason != FeedEnd.lostConnection) {
          _gaveUp = true;
        }
        unawaited(_ended());
      case _:
        return;
    }
  }

  Future<void> _play(MirrorAudioConfig config) async {
    final playout = _playout ??= AudioPlayout(
      sink: _createSink(),
      clock: _clock,
    );
    final ready = await playout.configure(config);
    if (!identical(_playout, playout)) {
      return;
    }

    if (!ready) {
      printWarning('This computer cannot play the phone\'s sound');
      _gaveUp = true;
      await _feed?.stop();
      return;
    }

    playout.setVolume(_settings.soundVolume);
  }

  Future<void> _ended() async {
    _feed = null;
    await _events?.cancel();
    _events = null;
    await _closePlayout();
  }

  Future<void> _closePlayout() async {
    final playout = _playout;
    _playout = null;
    try {
      await playout?.close();
    } on Object catch (error) {
      printWarning('Closing the phone\'s sound failed', error);
    }
  }

  /// Plays at the volume chosen now, such as after it changed.
  void syncVolume() => _playout?.setVolume(_settings.soundVolume);

  /// Stops the sound: the phone plays it itself again.
  Future<void> dispose() async {
    _disposed = true;
    final feed = _feed;
    _feed = null;
    await feed?.stop();
    await _events?.cancel();
    _events = null;
    await _closePlayout();
  }
}
