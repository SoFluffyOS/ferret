import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';

/// How setting the decoder up for a new stream went.
enum ConfigureResult {
  ready,

  /// A newer config arrived, or the player closed, before this one was
  /// set up.
  superseded,

  /// This computer can't decode the stream.
  failed,

  /// This computer has no decoder for the stream at all: see
  /// [FeedPlayer.missing] for what to install.
  missingDecoder,
}

/// Plays one feed's frames, whatever route they came through: sets the
/// decoder up for each config, keeps frames while it does, skips to the
/// next keyframe when a frame is lost or the decoder backs up, and counts
/// what it shows.
class FeedPlayer {
  FeedPlayer({
    required MirrorDecoder decoder,
    required DateTime Function() clock,
    required this.maxDecoding,
    required void Function() onShown,
    required void Function() onKeyframeNeeded,
    void Function()? onGaveUp,
  }) : _decoder = decoder,
       _clock = clock,
       _onShown = onShown,
       _onKeyframeNeeded = onKeyframeNeeded,
       _onGaveUp = onGaveUp {
    _subscriptions
      ..add(decoder.decoded.listen(_onDecoded))
      ..add(decoder.errors.listen((_) => _loseKeyframe()))
      ..add(decoder.gaveUp.listen((_) => _giveUp()));
  }

  /// Frames handed to the decoder and not shown yet at which new ones are
  /// dropped, up to the next keyframe. Not for a decoder that keeps up by
  /// itself ([MirrorDecoder.keepsUp]): it takes them all, and a feed that
  /// can't send another keyframe, as an iPhone's, would stand still for
  /// good.
  final int maxDecoding;

  /// Frames kept while the decoder is being set up for a new config.
  static const _maxHeldFrames = 120;

  /// Frames whose decode time is still timed, at most. A decoder that
  /// keeps up may go quiet for good, such as when every decoder it had
  /// broke: its frames still go to it, but are no longer timed.
  static const maxTimed = 240;
  static const _keyframeRequestGap = Duration(milliseconds: 500);

  final MirrorDecoder _decoder;
  final DateTime Function() _clock;
  final void Function() _onShown;
  final void Function() _onKeyframeNeeded;
  final void Function()? _onGaveUp;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  final Map<int, DateTime> _decodingSince = {};
  final List<MirrorFrame> _held = [];

  int _configuration = 0;
  bool _configuring = false;
  bool _needsKeyframe = true;
  bool _closed = false;
  bool _paused = false;
  DateTime? _keyframeAskedAt;
  DecoderMissing? _missing;
  int _shownInWindow = 0;
  int _droppedInWindow = 0;
  int _decodeMs = 0;
  int? _shownPtsUs;

  /// The picture to draw, or null before the first frame.
  ValueListenable<MirrorPicture?> get picture => _decoder.picture;

  /// The time of the picture shown right now, on the feed's own clock.
  int? get shownPtsUs => _shownPtsUs;

  /// How long the last picture took to decode.
  int get decodeMs => _decodeMs;

  /// What the last [configure] found missing, when it answered
  /// [ConfigureResult.missingDecoder].
  DecoderMissing? get missing => _missing;

  /// Sets the decoder up for [config]. Frames that arrive meanwhile wait,
  /// and play in order once it is ready.
  Future<ConfigureResult> configure(MirrorStreamConfig config) async {
    final configuration = ++_configuration;
    _configuring = true;
    _needsKeyframe = true;
    _held.clear();
    _decodingSince.clear();
    try {
      await _decoder.configure(config);
    } on DecoderMissing catch (missing) {
      // A newer config was handed over meanwhile: its answer counts.
      if (_closed || configuration != _configuration) {
        return .superseded;
      }

      printWarning(
        'This computer has no decoder for the mirrored screen: $missing',
      );
      _missing = missing;
      return .missingDecoder;
    } on Object catch (error) {
      if (_closed || configuration != _configuration) {
        return .superseded;
      }

      printWarning('This computer cannot decode the mirrored screen', error);
      return .failed;
    }

    if (_closed || configuration != _configuration) {
      return .superseded;
    }

    _configuring = false;
    final held = List.of(_held);
    _held.clear();
    for (final frame in held) {
      _decode(frame);
    }

    return .ready;
  }

  /// Whether frames are let go of unseen, see [pause].
  bool get isPaused => _paused;

  /// Lets every frame go without decoding it, such as while the picture
  /// can't be seen. They don't count as dropped: nothing fell behind.
  void pause() {
    _paused = true;
    _held.clear();
    _decodingSince.clear();
  }

  /// Decodes again from the next keyframe, and asks for one right away.
  void resume() {
    if (!_paused) {
      return;
    }

    _paused = false;
    _keyframeAskedAt = null;
    _loseKeyframe();
  }

  /// Takes the next frame of the feed, with how many were lost before it.
  void add(MirrorFrame frame, {int lost = 0}) {
    if (_closed || _paused) {
      return;
    }

    _droppedInWindow += lost;
    if (_configuring) {
      if (_held.length < _maxHeldFrames) {
        _held.add(frame);
      }

      return;
    }

    _decode(frame);
  }

  /// Saves the picture shown right now as a PNG file at [path].
  Future<bool> savePicture(String path) async {
    if (_closed) {
      return false;
    }

    return _decoder.savePicture(path);
  }

  /// Pictures shown and frames dropped since the last call.
  ({int shown, int dropped}) takeWindow() {
    final window = (shown: _shownInWindow, dropped: _droppedInWindow);
    _shownInWindow = 0;
    _droppedInWindow = 0;
    return window;
  }

  Future<void> close() async {
    if (_closed) {
      return;
    }

    _closed = true;
    _held.clear();
    _decodingSince.clear();
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }

    try {
      await _decoder.dispose();
    } on Object catch (error) {
      printWarning('Closing the mirror decoder failed', error);
    }
  }

  void _decode(MirrorFrame frame) {
    if (_needsKeyframe && !frame.keyframe) {
      _droppedInWindow++;
      return;
    }

    if (!_decoder.keepsUp && _decodingSince.length >= maxDecoding) {
      _droppedInWindow++;
      _decodingSince.clear();
      _loseKeyframe();
      return;
    }

    _needsKeyframe = false;
    if (_decodingSince.length >= maxTimed) {
      _decodingSince.remove(_decodingSince.keys.first);
    }
    _decodingSince[frame.ptsUs] = _clock();
    _decoder.decode(frame);
  }

  /// Frames handed to the decoder and not shown yet whose decode time is
  /// kept.
  @visibleForTesting
  int get timedFrames => _decodingSince.length;

  void _onDecoded(DecodedFrame frame) {
    _shownInWindow++;
    _shownPtsUs = frame.ptsUs;
    final since = _decodingSince.remove(frame.ptsUs);
    _decodingSince.removeWhere((ptsUs, _) => ptsUs < frame.ptsUs);
    if (since != null) {
      _decodeMs = _clock().difference(since).inMilliseconds;
    }

    _onShown();
  }

  /// The decoder can't go on with this stream, not even from a keyframe:
  /// asking the other side for one would freeze the picture for good.
  /// While a newer config is being set up, the decoder giving up on the
  /// older one says nothing about it: the newer one tries every decoder
  /// again.
  void _giveUp() {
    if (_closed || _configuring) {
      return;
    }

    printWarning('Every decoder here broke on the mirrored screen');
    _onGaveUp?.call();
  }

  /// A frame was lost: nothing decodes until the other side sends a
  /// keyframe. Asks for one, but not again within the gap.
  void _loseKeyframe() {
    _needsKeyframe = true;
    _decodingSince.clear();
    final now = _clock();
    final askedAt = _keyframeAskedAt;
    if (_closed ||
        _paused ||
        (askedAt != null && now.difference(askedAt) < _keyframeRequestGap)) {
      return;
    }

    _keyframeAskedAt = now;
    _onKeyframeNeeded();
  }
}
