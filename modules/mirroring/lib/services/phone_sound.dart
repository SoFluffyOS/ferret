import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:mirroring/models/mirroring_settings.dart';
import 'package:mirroring/models/view_sound.dart';

/// The way to a phone's sound: a route that brings it alone, and the
/// phone on it.
typedef SoundReach = ({SoundRoute route, MirrorTarget target});

/// One run of a phone's sound, played on this computer: the phone goes
/// quiet meanwhile, and plays it again once this stops. [PhoneSounds]
/// keeps one per phone.
///
/// It needs Android 11; on an older phone, or one that can't, the sound
/// stays on the phone and this tries no more.
class PhoneSound {
  PhoneSound({
    required this.reach,
    required MirroringSettings settings,
    required AudioSink Function() createSink,
    required List<MirrorAudioCodec> codecs,
    int? Function()? videoPtsUs,
    void Function()? onChanged,
    void Function()? onLost,
    DateTime Function()? clock,
  }) : _onLost = onLost,
       _settings = settings,
       _createSink = createSink,
       _codecs = codecs,
       _videoPtsUs = videoPtsUs,
       _onChanged = onChanged,
       _clock = clock ?? DateTime.now;

  /// The way to the phone now, or null while there is none, such as with
  /// no cable.
  final SoundReach? Function() reach;

  final MirroringSettings _settings;
  final AudioSink Function() _createSink;
  final List<MirrorAudioCodec> _codecs;

  /// The time of the picture of the same phone shown now, when one shows
  /// with the same clock: late sound is let go to keep up with it.
  final int? Function()? _videoPtsUs;
  final void Function()? _onChanged;

  /// Told when the sound stopped coming without being asked to, such as
  /// with the cable pulled: the phone plays it from its speaker now.
  final void Function()? _onLost;
  final DateTime Function() _clock;

  MirrorFeed? _feed;
  StreamSubscription<FeedEvent>? _events;
  AudioPlayout? _playout;
  bool _opening = false;
  bool _gaveUp = false;
  bool _disposed = false;
  ViewSound _state = .starting;

  /// Where the sound stands: starting until it plays, or why it can't.
  ViewSound get state => _state;

  /// Whether the phone's sound is coming here now.
  bool get isOn => _feed != null;

  void _setState(ViewSound state) {
    if (state == _state) {
      return;
    }

    _state = state;
    _onChanged?.call();
  }

  /// Starts the sound unless it comes already or can't. Call it again
  /// whenever the way to the phone may have changed, such as when a cable
  /// came in.
  Future<void> ensure() async {
    if (_disposed || _gaveUp || _opening || _feed != null) {
      return;
    }

    if (_codecs.isEmpty) {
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
        _playout?.add(packet, videoPtsUs: _videoPtsUs?.call());
      case FeedAudioUnavailable(:final reason):
        printWarning('The phone\'s sound stays on the phone: ${reason.name}');
        _gaveUp = true;
        _setState(switch (reason) {
          .unsupported => .unsupported,
          .notAllowed => .notAllowed,
          .failed => .failed,
        });
      case FeedEnded(:final reason):
        // Playing here, and not stopped from here: the phone plays it from
        // its speaker now.
        final lost = !_disposed && _state == .playing;
        // A cable that came out may come back; anything else would end
        // the same way again.
        if (reason != FeedEnd.lostConnection) {
          _gaveUp = true;
        }
        if (reason == FeedEnd.lostConnection) {
          _setState(.starting);
        }
        if (lost) {
          _onLost?.call();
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
      _setState(.noOutput);
      await _feed?.stop();
      return;
    }

    playout.setVolume(_settings.soundVolume);
    _setState(.playing);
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
