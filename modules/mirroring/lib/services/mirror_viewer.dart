import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/feed_player.dart';
import 'package:mirroring/services/mirror_protocol.dart';
import 'package:mirroring/services/mirror_routes.dart';
import 'package:mirroring/services/phone_sounds.dart';
import 'package:mirroring/services/viewer_stats_sink.dart';

/// The computer's side of screen mirroring: picks the way to a device,
/// opens a feed through it, follows it from the question on the other
/// side to the last picture, picks it up again after a dropped
/// connection, and keeps the numbers behind the quality mark. It only
/// knows feeds, never how they travel. One screen at a time.
class MirrorViewer {
  MirrorViewer({
    required MirrorRoutes routes,
    required MirrorDecoder Function() createDecoder,
    required List<MirrorCodec> codecs,
    required MirroringSettings settings,
    PhoneSounds? sounds,
    Future<List<MirrorCodec>> Function()? findCodecs,
    AudioSink Function()? createAudioSink,
    List<MirrorAudioCodec>? audioCodecs,
    DateTime Function()? clock,
    Future<String?> Function()? readClipboard,
    Future<void> Function(String text)? writeClipboard,
    this.consentMargin = const Duration(seconds: 5),
    this.firstPictureTimeout = const Duration(seconds: 10),
    this.statsInterval = const Duration(seconds: 1),
    this.maxDecoding = 12,
    this.reconnectGrace = const Duration(seconds: 20),
    this.hiddenDisplayLimit = const Duration(minutes: 10),
  }) : _routes = routes,
       _createDecoder = createDecoder,
       _codecs = codecs,
       _findCodecs = findCodecs,
       _settings = settings,
       _sounds = sounds,
       _createAudioSink = createAudioSink ?? AudioSink.current,
       audioCodecs = audioCodecs ?? AudioSink.platformCodecs,
       _clock = clock ?? DateTime.now,
       _readClipboard = readClipboard ?? _readSystemClipboard,
       _writeClipboard = writeClipboard ?? writeSystemClipboard {
    _soundChanges = sounds?.changes.listen((_) => _onSharedSound());
  }

  /// What this computer can play of a device's sound, best first. Empty
  /// where it can't play any.
  final List<MirrorAudioCodec> audioCodecs;

  /// Added to the other side's own consent timeout before giving up on it.
  final Duration consentMargin;

  /// How long a first picture may take once the feed is open, and again
  /// after the owner's yes.
  final Duration firstPictureTimeout;

  final Duration statsInterval;

  /// Frames handed to the decoder and not shown yet at which new ones are
  /// dropped, up to the next keyframe.
  final int maxDecoding;

  /// How long the last picture stays after the connection dropped. The
  /// phone keeps its capture as long, so coming back in time needs no new
  /// prompt.
  final Duration reconnectGrace;

  /// How long another computer's display goes on while it can't be seen
  /// here, such as after Home on a phone, before it stops by itself.
  final Duration hiddenDisplayLimit;

  /// How long a phone turns the same computer away after its owner said
  /// no, so "Ask again" waits as long.
  static const denyCooldown = Duration(seconds: 30);

  final MirrorRoutes _routes;
  final MirrorDecoder Function() _createDecoder;

  /// What this computer decodes, best first. See [_refreshCodecs].
  List<MirrorCodec> _codecs;
  final Future<List<MirrorCodec>> Function()? _findCodecs;
  final MirroringSettings _settings;

  /// Where each phone's sound plays: a phone that can send it alone, such
  /// as over adb, plays it from there, once for everything that shows it.
  final PhoneSounds? _sounds;
  StreamSubscription<void>? _soundChanges;

  /// The phone's sound held while its screen shows.
  PhoneSoundHold? _soundHold;

  /// Whether the screen shown now gets its sound from [_sounds] rather
  /// than with its pictures.
  bool _soundShared = false;
  final AudioSink Function() _createAudioSink;
  final DateTime Function() _clock;
  final Future<String?> Function() _readClipboard;
  final Future<void> Function(String text) _writeClipboard;

  /// What the device copied while Ferret was locked, put on the clipboard
  /// once it unlocks, as with copies that arrive through Ferret.
  String? _heldCopy;

  /// What this computer's clipboard held when [_heldCopy] started waiting:
  /// anything else by the unlock was copied here meanwhile, and wins.
  Future<String?>? _clipboardBeforeHeld;

  /// Counts the device's copies, so an older one never lands over a newer.
  int _copies = 0;

  /// Which of the device's copies [_heldCopy] is.
  int _heldNumber = 0;

  /// What Ferret is putting on this computer's clipboard right now.
  String? _writing;

  /// What Ferret itself put on the clipboard while [_heldCopy] waited, or
  /// was still putting there as it started: no copy made here. An older
  /// write that the clipboard holds again was copied here.
  String? _writtenWhileHeld;

  /// The device's copies land one after another, in the order they came.
  Future<void> _copying = Future.value();

  /// The phone was asked for control by itself in this viewing session,
  /// see [_askControlOnce].
  bool _askedControl = false;

  /// The current attempt went over Ferret because the cable couldn't
  /// start, so it doesn't fall back to that cable again.
  bool _afterCable = false;

  /// The current attempt showed a picture: its setup alone doesn't count,
  /// since a cable may send that and close before any picture.
  bool _hasShown = false;

  /// How the current attempt's stream is encoded, once it said.
  MirrorCodec? _streamCodec;

  /// What the current attempt asked for, when it asked: a stream in any
  /// other codec isn't played, so a JPEG-only retry can't be answered
  /// with H.264 again. Null for a stream the other device started.
  List<MirrorCodec>? _offeredCodecs;

  /// Every decoder here broke on the current attempt's stream, after its
  /// first picture or before.
  bool _decoderGaveUp = false;

  /// Phones whose screen sent H.264 over Ferret that didn't play here
  /// before its first picture, by [ViewSession.deviceId]: their screens
  /// are asked for JPEG pictures instead, for as long as Ferret runs.
  /// Their cameras, and other devices, still get H.264.
  final Set<String> _h264FailedFor = {};

  /// A lookup of what decodes here that is under way, shared by every
  /// screen that asks meanwhile.
  Future<List<MirrorCodec>>? _finding;
  final StreamController<void> _changes = .broadcast();
  final StreamController<void> _statsChanges = .broadcast();
  final ValueNotifier<MirrorPicture?> _picture = .new(null);
  final Map<String, ViewEnd> _lastEnds = {};

  ViewSession? _current;
  MirrorRecord? _lastRecord;
  MirrorFeed? _feed;
  StreamSubscription<FeedEvent>? _feedEvents;
  FeedPlayer? _player;
  AudioPlayout? _sound;

  /// How the feed last said its sound is encoded, kept so the sound can
  /// be turned back on without asking the device again.
  MirrorAudioConfig? _audioConfig;
  StreamSubscription<void>? _reachable;
  Timer? _waitTimer;
  Timer? _statsTimer;
  Timer? _graceTimer;
  Timer? _hiddenTimer;
  int _attempt = 0;

  /// Nothing here can be seen, such as after Home on a phone.
  bool _hidden = false;

  /// Ferret is locked behind its PIN, see [setLocked].
  bool _locked = false;

  /// The feed came through a route this computer can open again, not
  /// from a device that started it itself.
  bool _reopenable = false;
  bool _resuming = false;

  /// The device being asked or shown, or the last attempt and how it ended.
  ViewSession? get current => _current;

  /// The most recent time a screen was shown here since the app started,
  /// until dismissed.
  MirrorRecord? get lastRecord => _lastRecord;

  /// The picture to draw, or null before the first frame.
  ValueListenable<MirrorPicture?> get picture => _picture;

  /// Saves the picture shown right now as a PNG file at [path], turned
  /// upright like on screen. False when nothing is shown or the file
  /// couldn't be written.
  Future<bool> savePicture(String path) async {
    final saved = await _player?.savePicture(path) ?? false;
    final quarterTurns = switch (_picture.value) {
      TurnedPicture(:final quarterTurns) => quarterTurns,
      _ => 0,
    };
    if (!saved || quarterTurns == 0) {
      return saved;
    }

    try {
      await _turnFile(path, quarterTurns);
      return true;
    } on Object catch (error) {
      printWarning('Could not turn the saved picture', error);
      return false;
    }
  }

  /// Mouse, keyboard and buttons on the device being shown, when its route
  /// has them. Null means view only.
  MirrorControl? get control {
    final current = _current;
    if (current == null || !current.isMirroring) {
      return null;
    }

    return _feed?.control;
  }

  /// Asks the owner of the device being shown to let this computer
  /// control it, where its route asks first.
  Future<void> askControl() async {
    final current = _current;
    if (current == null || !current.isMirroring) {
      return;
    }

    if (_feed case final ControlAsking asking) {
      await asking.askControl();
    }
  }

  /// A device that started by itself is asked or shown right now.
  bool get isShowingIncoming => (_current?.isLive ?? false) && !_reopenable;

  /// How the last attempt with [deviceId] ended, for its health. Null when
  /// it never was asked, or shows its screen right now.
  ViewEnd? lastEndFor(String deviceId) => _lastEnds[deviceId];

  /// Fires when the session's phase, config or screen state changes.
  Stream<void> get changes => _changes.stream;

  /// Fires about every second while pictures show, with new numbers.
  Stream<void> get statsChanges => _statsChanges.stream;

  /// Shows the paired device [deviceId] the best way there is right now:
  /// Ferret, where its owner is asked, else the cable. [preferControl]
  /// takes the cable when it is there, to click and type.
  Future<void> show(String deviceId, {bool preferControl = false}) =>
      startTarget(
        _routes.bestTargetFor(deviceId, preferControl: preferControl),
      );

  /// Shows the camera of the paired device [deviceId], with its
  /// microphone, where its owner is asked first.
  Future<void> showCamera(String deviceId) =>
      startTarget(_routes.ferret.cameraTargetFor(deviceId));

  /// Shows the extra display the paired computer [deviceId] lends this
  /// one, after its owner said yes here.
  Future<void> showDisplay(String deviceId) =>
      startTarget(_routes.ferret.displayTargetFor(deviceId));

  /// Switches the camera being shown to [lens], and starts with it next
  /// time.
  Future<void> setLens(MirrorLens lens) async {
    final current = _current;
    if (current == null || !current.isCamera || !current.isMirroring) {
      return;
    }

    await _settings.setCameraLens(lens);
    if (_feed case final CameraSwitching switching) {
      await switching.setLens(lens);
    }
  }

  /// Shows [target] through its route. A live attempt with the same device
  /// the same way is kept; anything else is stopped first.
  Future<void> startTarget(MirrorTarget target) async {
    final current = _current;
    if (current != null && current.isLive) {
      if (current.target == target) {
        return;
      }

      await stop();
    }

    _askedControl = false;
    await _open(target);
  }

  /// Shows a feed the other device started itself, in place of anything
  /// shown now.
  Future<void> showIncoming(MirrorFeed feed) async {
    await stop();

    final attempt = ++_attempt;
    _reopenable = false;
    _soundShared = false;
    _askedControl = false;
    _offeredCodecs = null;
    _set(ViewSession(target: feed.target, phase: .requesting));
    _attach(feed, attempt);
  }

  /// Opens the picture again with the settings as they are now, keeping
  /// the last one on screen meanwhile. Only for a way that doesn't ask
  /// the device's owner: over Ferret a change waits for the next time.
  Future<void> restart() async {
    final current = _current;
    final feed = _feed;
    final asks = current?.target.routeId == _routes.ferret.id;
    if (current == null ||
        feed == null ||
        !current.isMirroring ||
        !_reopenable ||
        asks) {
      return;
    }

    final attempt = ++_attempt;
    _detach();
    await _stopFeed(feed);
    final latest = _current;
    if (attempt != _attempt || latest == null || !latest.isMirroring) {
      return;
    }

    _set(latest.copyWith(phase: .starting, sound: _askedSound));
    await _reopen(latest.target);
  }

  /// Whether a shown screen's sound plays here.
  bool get soundOn => _settings.sound && audioCodecs.isNotEmpty;

  /// Whether the screen shown now gets its sound apart from its pictures,
  /// the one run of its phone's sound everything that shows it shares.
  bool get soundShared => _soundShared;

  double get soundVolume => _settings.soundVolume;

  /// Plays the sound of shown screens here, or leaves it on the device.
  /// Over a way that doesn't ask the device's owner, the picture opens
  /// again right away, with or without sound: a phone on a cable plays
  /// its sound in one place only. Otherwise sound that already arrives is
  /// played or left alone, and anything more waits for the next time.
  Future<void> setSound(bool on) async {
    await _settings.setSound(on);
    final current = _current;
    if (current == null || !current.isMirroring) {
      _emit();
      return;
    }

    // Its sound comes apart: the pictures go on as they are.
    if (_soundShared) {
      _sounds?.sync();
      _onSharedSound();
      return;
    }

    final asks = current.target.routeId == _routes.ferret.id;
    if (_reopenable && !asks) {
      await restart();
      return;
    }

    if (!on) {
      await _closeSound();
      _set(current.copyWith(sound: .off));
      return;
    }

    final config = _audioConfig;
    if (config == null) {
      _emit();
      return;
    }

    await _playSound(config);
  }

  Future<void> setSoundVolume(double volume) async {
    await _settings.setSoundVolume(volume);
    _sound?.setVolume(_settings.soundVolume);
    _sounds?.syncVolume();
    _emit();
  }

  /// Whether nothing here can be seen, see [setHidden].
  bool get isHidden => _hidden;

  /// Says whether this device's screen shows Ferret. While it doesn't,
  /// another computer's display goes on without being decoded, so coming
  /// back is instant and costs no battery meanwhile; it asks for a
  /// keyframe on the way back, and stops after [hiddenDisplayLimit].
  void setHidden(bool hidden) {
    if (_hidden == hidden) {
      return;
    }

    _hidden = hidden;
    _applyHidden();
  }

  /// Says whether Ferret is locked behind its PIN. While it is, whatever
  /// shows here, a phone's screen or another computer's display, goes on
  /// without being decoded, and picks up from a keyframe once unlocked.
  void setLocked(bool locked) {
    if (_locked == locked) {
      return;
    }

    _locked = locked;
    _applyHidden();
    if (!locked) {
      unawaited(_releaseHeldCopy());
    }
  }

  void _applyHidden() {
    final current = _current;
    final hidesDisplay = _hidden && current != null && current.isDisplay;
    final player = _player;
    if (current != null && current.isLive && (hidesDisplay || _locked)) {
      player?.pause();
      if (!hidesDisplay) {
        _hiddenTimer?.cancel();
        _hiddenTimer = null;
      }

      if (hidesDisplay) {
        _hiddenTimer ??= Timer(
          hiddenDisplayLimit,
          () => unawaited(_stopHidden()),
        );
      }

      if (current.phase == .starting) {
        _waitTimer?.cancel();
        _waitTimer = null;
      }

      return;
    }

    _hiddenTimer?.cancel();
    _hiddenTimer = null;
    if (player == null || !player.isPaused) {
      return;
    }

    player.resume();
    if (current != null && current.phase == .starting && _waitTimer == null) {
      final attempt = _attempt;
      _waitTimer = Timer(
        firstPictureTimeout,
        () => unawaited(_endAttempt(attempt, .noAnswer)),
      );
    }
  }

  Future<void> _stopHidden() async {
    _hiddenTimer = null;
    if (_hidden) {
      await stop();
    }
  }

  /// Stop or Back on this computer.
  Future<void> stop() async {
    final current = _current;
    if (current == null || !current.isLive) {
      return;
    }

    await _finish(.stoppedHere);
  }

  /// Forgets an attempt that is over, so its message goes away.
  void dismiss() {
    final current = _current;
    if (current == null || current.isLive) {
      return;
    }

    _current = null;
    _emit();
  }

  void dismissRecord() {
    _lastRecord = null;
    _emit();
  }

  Future<void> clearHistory() async {
    await _settings.clearHistory();
    _lastRecord = null;
    _emit();
  }

  Future<void> dispose() async {
    await stop();
    await _soundChanges?.cancel();
    _soundHold?.release();
    _soundHold = null;
    _waitTimer?.cancel();
    _statsTimer?.cancel();
    _hiddenTimer?.cancel();
    _stopLooking();
    await _closePlayer();
    _picture.dispose();
    await _changes.close();
    await _statsChanges.close();
  }

  Future<void> _open(
    MirrorTarget target, {
    bool viaFallback = false,
    bool afterCable = false,
  }) async {
    final attempt = ++_attempt;
    _afterCable = afterCable;
    _soundShared = _sharesSound(target);
    _hasShown = false;
    _streamCodec = null;
    _decoderGaveUp = false;
    final route = _routes.routeFor(target);
    _reopenable = true;
    if (route == null) {
      _set(
        ViewSession(
          target: target,
          phase: .ended,
          end: .notConnected,
          endedAt: _clock(),
        ),
      );
      return;
    }

    _set(
      ViewSession(
        target: target,
        phase: .requesting,
        viaFallback: viaFallback,
        sound: switch (target.display) {
          true => .off,
          false => _askedSoundOf(target),
        },
      ),
    );
    final status = await _routes.statusOf(route);
    if (!_isAsking(attempt)) {
      return;
    }

    if (status case RouteNeedsSetup(:final step, :final detail)) {
      _set(
        ViewSession(
          target: target,
          phase: .ended,
          end: .needsSetup,
          setup: step,
          setupDetail: detail,
          endedAt: _clock(),
        ),
      );
      return;
    }

    if (status is RouteUnsupported) {
      await _finish(.unsupported);
      return;
    }

    await _refreshCodecs();
    if (!_isAsking(attempt)) {
      return;
    }

    final options = _optionsFor(target);
    _offeredCodecs = options.codecs;
    final MirrorFeed feed;
    try {
      feed = await route.open(target, options);
    } on Object catch (error) {
      printWarning('Opening a screen through ${route.id} failed', error);
      await _endAttempt(attempt, .failed);
      return;
    }

    if (!_isAsking(attempt)) {
      await _stopFeed(feed);
      return;
    }

    _attach(feed, attempt);

    // A feed that already knows its first answer hands it over in the next
    // microtask: whoever awaits this sees where the attempt stands.
    await Future<void>.microtask(() {});
  }

  /// Opens [target] again for the session that is already on screen: after
  /// a dropped connection, or to apply new settings.
  Future<void> _reopen(MirrorTarget target) async {
    final attempt = ++_attempt;
    final route = _routes.routeFor(target);
    if (route == null) {
      await _finish(.lostConnection);
      return;
    }

    final options = _optionsFor(target);
    _offeredCodecs = options.codecs;
    final MirrorFeed feed;
    try {
      feed = await route.open(target, options);
    } on Object catch (error) {
      printWarning('Opening a screen through ${route.id} failed', error);
      await _endAttempt(attempt, .lostConnection);
      return;
    }

    final current = _current;
    if (attempt != _attempt || current == null || !current.isLive) {
      await _stopFeed(feed);
      return;
    }

    _stopLooking();
    _attach(feed, attempt);
  }

  /// Asks the system what decodes here, until it has H.264: a decoder
  /// installed while Ferret runs counts at the next screen shown, and
  /// nothing is loaded before someone shows one.
  Future<void> _refreshCodecs() async {
    final findCodecs = _findCodecs;
    if (findCodecs == null || _codecs.contains(MirrorCodec.h264)) {
      return;
    }

    final finding = _finding ??= findCodecs();
    try {
      _codecs = await finding;
    } finally {
      if (identical(_finding, finding)) {
        _finding = null;
      }
    }
  }

  /// What [target]'s screen is offered: [_codecs], without H.264 once it
  /// failed for that phone over Ferret. Its cable has no JPEG pictures and
  /// a decoder of its own on the phone, so it always gets [_codecs].
  List<MirrorCodec> _screenCodecs(MirrorTarget target) {
    final failed =
        target.routeId == _routes.ferret.id &&
        _h264FailedFor.contains(ViewSession.deviceIdOf(target));
    return [
      for (final codec in _codecs)
        if (codec != .h264 || !failed) codec,
    ];
  }

  /// What a route is asked for: the picture as the settings say, and the
  /// sound when it plays here. A camera comes as video only, at the size
  /// a webcam has, starting with the camera used last.
  FeedOptions _optionsFor(MirrorTarget target) {
    final sound = switch (soundOn && !_soundShared) {
      true => audioCodecs,
      false => const <MirrorAudioCodec>[],
    };
    if (target.display) {
      return FeedOptions(
        codecs: [
          for (final codec in _codecs)
            if (codec == .h264) codec,
        ],
      );
    }

    if (!target.camera) {
      return _settings.quality.options(
        _screenCodecs(target),
        audioCodecs: sound,
      );
    }

    return FeedOptions(
      codecs: [
        for (final codec in _codecs)
          if (codec == .h264) codec,
      ],
      maxSize: MirrorProtocol.cameraLongSide,
      maxFps: MirrorProtocol.cameraFps,
      audioCodecs: sound,
      lens: _settings.cameraLens,
    );
  }

  ViewSound get _askedSound => switch (_current?.target) {
    final target? => _askedSoundOf(target),
    null => _askedSoundHere,
  };

  /// Where [target]'s sound stands as it is asked for.
  ViewSound _askedSoundOf(MirrorTarget target) {
    if (_soundShared) {
      return _sounds?.stateOf(_phoneIdOf(target)) ?? .off;
    }

    return _askedSoundHere;
  }

  ViewSound get _askedSoundHere => switch (soundOn) {
    true => .starting,
    false => .off,
  };

  bool _isAsking(int attempt) =>
      attempt == _attempt && _current?.phase == .requesting;

  void _attach(MirrorFeed feed, int attempt) {
    _feed = feed;
    _waitTimer = Timer(
      firstPictureTimeout,
      () => unawaited(_endAttempt(attempt, .noAnswer)),
    );
    _feedEvents = feed.events.listen(
      (event) => _onEvent(feed, event),
      onError: (Object error) {
        printWarning('A mirrored screen stopped arriving', error);
        _onEvent(feed, const FeedEnded(.failed));
      },
    );
  }

  void _onEvent(MirrorFeed feed, FeedEvent event) {
    if (!identical(feed, _feed)) {
      return;
    }

    switch (event) {
      case FeedWaiting(:final timeout):
        _onWaiting(timeout);
      case FeedAccepted():
        _begin();
      case FeedConfigured(:final config):
        _begin();
        unawaited(_configure(config));
      case FeedFrame(:final frame, :final lost):
        _player?.add(frame, lost: lost);
      case FeedSourceState(:final screenOff):
        _onSourceState(screenOff);
      case FeedControlChanged(:final access):
        _onControlChanged(access);
      case FeedCameraChanged(:final lens, :final lenses):
        _onCameraChanged(lens, lenses);
      case FeedCopied(:final text):
        _onCopied(text);
      case FeedAudioConfigured(:final config):
        _audioConfig = config;
        unawaited(_playSound(config));
      case FeedAudio(:final packet):
        _sound?.add(packet, videoPtsUs: _player?.shownPtsUs);
      case FeedAudioUnavailable(:final reason):
        _onSoundUnavailable(reason);
      case FeedStats():
        _onStats(event);
      // Only an app's own display says where its app is: the stage shows
      // a whole screen.
      case FeedAppChanged():
        break;
      case FeedEnded(:final reason):
        unawaited(_finish(.ofFeed(reason)));
    }
  }

  /// What a device copied, from any of its screens here, such as an app's
  /// own window: on this computer's clipboard, or held while Ferret is
  /// locked, as the stage's own copies are.
  void copyFromDevice(String text) => _onCopied(text);

  /// What the device copied lands on this computer's clipboard. While
  /// Ferret is locked it waits instead: someone at the screen could paste
  /// it.
  void _onCopied(String text) {
    final copy = ++_copies;
    if (_locked) {
      _hold(copy, text);
      return;
    }

    _copying = _copying.then((_) => _copyOrHold(copy, text));
  }

  /// [text] on this computer's clipboard, unless it is there already, such
  /// as text this computer just pasted on the device. Ferret locking while
  /// the clipboard is read holds it all the same.
  Future<void> _copyOrHold(int copy, String text) async {
    if (!_locked) {
      final here = await _readClipboard();
      if (!_locked) {
        if (here != text) {
          await _write(text);
        }

        return;
      }
    }

    _hold(copy, text);
  }

  /// Keeps [text] for the unlock, with what the clipboard holds as it
  /// starts waiting, read right away so a copy made here meanwhile wins.
  /// An older copy still on its way never replaces a newer one held.
  void _hold(int copy, String text) {
    if (copy < _heldNumber) {
      return;
    }

    _heldNumber = copy;
    _heldCopy = text;
    if (_clipboardBeforeHeld == null) {
      _startHolding(_readClipboard());
    }
  }

  void _startHolding(Future<String?> clipboard) {
    _writtenWhileHeld = _writing;
    _clipboardBeforeHeld = clipboard;
  }

  Future<void> _write(String text) async {
    _writing = text;
    if (_clipboardBeforeHeld != null) {
      _writtenWhileHeld = text;
    }

    try {
      await _writeClipboard(text);
    } finally {
      if (identical(_writing, text)) {
        _writing = null;
      }
    }
  }

  /// Puts the newest copy that waited for the unlock on the clipboard,
  /// unless something newer was copied here meanwhile.
  Future<void> _releaseHeldCopy() async {
    final text = _heldCopy;
    final before = _clipboardBeforeHeld;
    final copy = _copies;
    final written = _writtenWhileHeld;
    _heldCopy = null;
    _clipboardBeforeHeld = null;
    _writtenWhileHeld = null;
    if (text == null || before == null) {
      return;
    }

    final then = await before;
    final now = await _readClipboard();
    // An image copied here reads as no text: written is null when Ferret
    // wrote nothing, and matches nothing.
    final copiedHere = now != then && (written == null || now != written);
    if (copiedHere || copy != _copies) {
      return;
    }

    // Locked again while the clipboard was read: the copy waits for the
    // next unlock, unless a newer one arrived meanwhile.
    if (_locked) {
      if (_clipboardBeforeHeld == null) {
        _startHolding(Future.value(now));
      }

      _heldCopy ??= text;
      return;
    }

    if (now != text) {
      await _write(text);
    }
  }

  static Future<String?> _readSystemClipboard() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      return data?.text;
    } on Object catch (error) {
      printWarning("This computer's clipboard could not be read", error);
      return null;
    }
  }

  /// Puts [text] straight on this computer's clipboard, where nothing
  /// else is told it came from a device.
  static Future<void> writeSystemClipboard(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on Object catch (error) {
      printWarning("The device's clipboard could not be copied", error);
    }
  }

  void _onControlChanged(ControlAccess access) {
    final current = _current;
    if (current == null || !current.isLive) {
      return;
    }

    _set(current.copyWith(control: access));
    _askControlOnce(access);
  }

  /// Control comes with the picture, as over a cable: the first time the
  /// phone could be asked in this viewing session, it is. The phone still
  /// asks its owner, unless they said Always for this computer. After a
  /// no, a stop or no answer, only the Control chip asks again, even once
  /// a dropped connection comes back.
  void _askControlOnce(ControlAccess access) {
    if (_askedControl || access != .canAsk) {
      return;
    }

    if (_feed case final ControlAsking asking) {
      _askedControl = true;
      unawaited(asking.askControl());
    }
  }

  void _onCameraChanged(MirrorLens lens, List<MirrorLens> lenses) {
    final current = _current;
    if (current == null || !current.isLive) {
      return;
    }

    _set(current.copyWith(lens: lens, lenses: lenses));
  }

  void _onWaiting(Duration timeout) {
    // No time to answer means nobody is asked: the phone kept its capture
    // and says yes by itself.
    if (timeout == Duration.zero) {
      return;
    }

    final current = _current;
    final asked =
        current?.phase == .requesting || current?.phase == .reconnecting;
    if (current == null || !asked) {
      return;
    }

    final attempt = _attempt;
    _waitTimer?.cancel();
    _waitTimer = Timer(
      timeout + consentMargin,
      () => unawaited(_endAttempt(attempt, .timedOut)),
    );
    unawaited(_closePlayer());
    _set(
      current.copyWith(
        phase: .waitingForPhone,
        waitingUntil: _clock().add(timeout),
        lost: false,
      ),
    );
  }

  /// The other side said yes, or never had to: pictures are on their way.
  void _begin() {
    final current = _current;
    if (current == null || !current.isLive || current.isMirroring) {
      return;
    }

    final attempt = _attempt;
    _waitTimer?.cancel();
    _waitTimer = Timer(
      firstPictureTimeout,
      () => unawaited(_endAttempt(attempt, .noAnswer)),
    );
    if (_player == null) {
      _openPlayer();
    }

    _lastEnds.remove(current.deviceId);
    _statsTimer ??= .periodic(statsInterval, (_) => _onStatsTick());
    _set(
      current.copyWith(
        phase: .starting,
        startedAt: current.startedAt ?? _clock(),
        lost: false,
      ),
    );
    _applyHidden();
  }

  Future<void> _configure(MirrorStreamConfig config) async {
    final player = _player;
    if (player == null) {
      return;
    }

    _streamCodec = config.codec;
    if (_offeredCodecs case final offered?
        when !offered.contains(config.codec)) {
      printWarning(
        'The mirrored screen came as ${config.codec.name}, which wasn\'t '
        'offered',
      );
      await _finish(.failed);
      return;
    }
    final result = await player.configure(config);
    if (!identical(_player, player) || result == .superseded) {
      return;
    }

    if (result == .failed) {
      await _finish(.decoderFailed);
      return;
    }

    if (result == .missingDecoder) {
      await _finish(.decoderMissing, detail: player.missing?.package);
      return;
    }

    _set(_current?.copyWith(config: config));
    _onPicture();
  }

  /// Plays the feed's sound as [config] says, unless it is turned off
  /// here: then it arrives and is left alone.
  Future<void> _playSound(MirrorAudioConfig config) async {
    if (!soundOn) {
      return;
    }

    final sound = _sound ??= AudioPlayout(
      sink: _createAudioSink(),
      clock: _clock,
    );
    final ready = await sound.configure(config);
    if (!identical(_sound, sound)) {
      return;
    }

    final current = _current;
    if (current == null || !current.isLive) {
      return;
    }

    if (!ready) {
      printWarning('This computer cannot play the mirrored sound');
      _set(current.copyWith(sound: .noOutput));
      return;
    }

    sound.setVolume(_settings.soundVolume);
    _set(current.copyWith(sound: .playing));
  }

  void _onSoundUnavailable(AudioUnavailable reason) {
    final current = _current;
    if (current == null || !current.isLive || !soundOn) {
      return;
    }

    unawaited(_closeSound());
    _set(
      current.copyWith(
        sound: switch (reason) {
          .unsupported => .unsupported,
          .notAllowed => .notAllowed,
          .failed => .failed,
        },
      ),
    );
  }

  Future<void> _closeSound() async {
    final sound = _sound;
    _sound = null;
    if (sound == null) {
      return;
    }

    try {
      await sound.close();
    } on Object catch (error) {
      printWarning('Closing the mirrored sound failed', error);
    }
  }

  void _onSourceState(bool screenOff) {
    final current = _current;
    if (current == null || !current.isMirroring) {
      return;
    }

    _set(current.copyWith(screenOff: screenOff));
  }

  /// The other side's numbers: the round trip and its bitrate.
  void _onStats(FeedStats stats) {
    final current = _current;
    if (current == null || !current.isMirroring) {
      return;
    }

    final latencyMs = switch (stats.roundTrip) {
      final roundTrip? =>
        roundTrip.inMilliseconds ~/ 2 + (_player?.decodeMs ?? 0),
      null => current.stats.latencyMs,
    };
    _current = current.copyWith(
      stats: ViewStats(
        fps: current.stats.fps,
        latencyMs: latencyMs,
        bitrateKbps: stats.bitrateKbps,
        droppedFrames: current.stats.droppedFrames + stats.droppedFrames,
      ),
    );
    _emitStats();
  }

  void _openPlayer() {
    late final FeedPlayer player;
    player = FeedPlayer(
      decoder: _createDecoder(),
      clock: _clock,
      maxDecoding: maxDecoding,
      onShown: _onShown,
      onKeyframeNeeded: () => unawaited(_requestKeyframe(_feed)),
      onGaveUp: () => unawaited(_onDecoderGaveUp(player)),
    );
    _player = player;
    player.picture.addListener(_onPicture);
    _applyHidden();
  }

  Future<void> _closePlayer() => _closeTaken(_takePlayer());

  /// Lets go of the current player at once, so nothing started after this
  /// is mistaken for it, and hands it back to be closed.
  FeedPlayer? _takePlayer() {
    final player = _player;
    _player = null;
    if (player == null) {
      return null;
    }

    player.picture.removeListener(_onPicture);
    _picture.value = null;
    return player;
  }

  Future<void> _closeTaken(FeedPlayer? player) async {
    await player?.close();
  }

  static Future<void> _turnFile(String path, int quarterTurns) async {
    final file = File(path);
    final codec = await ui.instantiateImageCodec(await file.readAsBytes());
    final image = (await codec.getNextFrame()).image;
    final odd = quarterTurns.isOdd;
    final width = switch (odd) {
      true => image.height,
      false => image.width,
    };
    final height = switch (odd) {
      true => image.width,
      false => image.height,
    };
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder)
      ..translate(width / 2, height / 2)
      ..rotate(quarterTurns * math.pi / 2)
      ..translate(-image.width / 2, -image.height / 2)
      ..drawImage(image, ui.Offset.zero, ui.Paint());
    final turned = await recorder.endRecording().toImage(width, height);
    final bytes = await turned.toByteData(format: .png);
    image.dispose();
    turned.dispose();
    if (bytes == null) {
      throw StateError('The turned picture has no bytes');
    }

    await file.writeAsBytes(bytes.buffer.asUint8List());
  }

  /// A camera's picture is turned the way its config says, to show
  /// upright however the phone is held.
  void _onPicture() {
    final picture = _player?.picture.value;
    if (picture == null) {
      _picture.value = null;
      return;
    }

    _picture.value = TurnedPicture.of(picture, _current?.config?.turn ?? 0);
  }

  void _onShown() {
    final current = _current;
    if (current == null || current.phase != .starting) {
      return;
    }

    _waitTimer?.cancel();
    _waitTimer = null;
    _hasShown = true;
    _set(current.copyWith(phase: .streaming));
  }

  Future<void> _requestKeyframe(MirrorFeed? feed) async {
    if (feed == null || !identical(feed, _feed)) {
      return;
    }

    try {
      await feed.requestKeyframe();
    } on Object catch (error) {
      printWarning('Asking for a keyframe failed', error);
    }
  }

  void _onStatsTick() {
    final current = _current;
    final player = _player;
    if (current == null || !current.isMirroring || player == null) {
      return;
    }

    final window = player.takeWindow();
    _current = current.copyWith(
      stats: ViewStats(
        fps: window.shown,
        latencyMs: current.stats.latencyMs,
        bitrateKbps: current.stats.bitrateKbps,
        droppedFrames: window.dropped,
      ),
    );
    _emitStats();
    if (_feed case final ViewerStatsSink sink) {
      sink.reportStats(
        sentAt: _clock(),
        fps: window.shown,
        droppedFrames: window.dropped,
      );
    }
  }

  Future<void> _endAttempt(int attempt, ViewEnd end) async {
    if (attempt != _attempt) {
      return;
    }

    await _finish(end);
  }

  /// Ends the current attempt, unless there is a way to go on: over the
  /// cable when Ferret never reached the phone, over Ferret when the
  /// cable couldn't start, or by waiting for a
  /// device whose connection dropped. Otherwise the picture goes away, the
  /// feed is told to stop (one that ended by itself has nothing left to
  /// do), and a session that showed anything is recorded.
  /// Ends what is shown with [end]; [detail] goes with it to the page.
  Future<void> _finish(ViewEnd end, {String? detail}) async {
    final current = _current;
    if (current == null || !current.isLive) {
      return;
    }

    if (_retriesAsJpeg(current, end)) {
      await _askForJpeg(current);
      return;
    }

    if (_fallbackFor(current, end) case final other?) {
      final attempt = _attempt;
      final feed = _detach();
      // Its player goes with it: a setup still pending there can't fail
      // the next attempt.
      await _closePlayer();
      if (feed != null) {
        await _stopFeed(feed);
      }

      // Stopped, or something else shown, while the feed was cleaned up.
      final latest = _current;
      if (attempt != _attempt || latest == null || !latest.isLive) {
        return;
      }

      final afterCable = other.routeId == _routes.ferret.id;
      await _open(other, viaFallback: !afterCable, afterCable: afterCable);
      return;
    }

    // A computer takes its display away the moment the connection drops.
    final reopens = _reopenable && !current.isDisplay;
    if (end == .lostConnection && current.isMirroring && reopens) {
      _reconnect(current);
      return;
    }

    final feed = _detach();
    final player = _takePlayer();
    _stopLooking();
    _statsTimer?.cancel();
    _statsTimer = null;
    _hiddenTimer?.cancel();
    _hiddenTimer = null;
    _current = current.copyWith(
      phase: .ended,
      end: end,
      endedAt: _clock(),
      setupDetail: detail,
    );
    _lastEnds[current.deviceId] = end;
    final record = _recordOf(current, end);
    if (record != null) {
      _lastRecord = record;
    }

    _emit();
    if (feed != null) {
      await _stopFeed(feed);
    }

    await _closeTaken(player);
    if (record != null) {
      await _settings.addRecord(record);
    }

    if (!_reopenable) {
      await _routes.refreshReceivers();
    }

    _emit();
  }

  /// Every decoder here broke on what [player] shows: the picture would
  /// stand still for good, so the attempt ends, or goes on as JPEG
  /// pictures where it can.
  Future<void> _onDecoderGaveUp(FeedPlayer player) async {
    if (!identical(_player, player)) {
      return;
    }

    _decoderGaveUp = true;
    await _finish(.decoderFailed);
  }

  /// H.264 from a phone over Ferret didn't play here before its first
  /// picture, never showed one, or every decoder here broke on it: JPEG
  /// pictures always play. A camera or another computer's display only
  /// comes as H.264.
  bool _retriesAsJpeg(ViewSession session, ViewEnd end) {
    final failed = end == .decoderFailed || end == .noAnswer;
    return failed &&
        !_h264FailedFor.contains(session.deviceId) &&
        (!_hasShown || _decoderGaveUp) &&
        _streamCodec == .h264 &&
        session.target.routeId == _routes.ferret.id &&
        !session.isCamera &&
        !session.isDisplay &&
        _codecs.contains(MirrorCodec.jpeg);
  }

  /// Asks the phone of [session] again, for JPEG pictures, and keeps
  /// H.264 off for its screen for as long as Ferret runs.
  Future<void> _askForJpeg(ViewSession session) async {
    printWarning(
      'H.264 didn\'t play here: asking ${session.deviceName} for JPEG '
      'pictures instead',
    );
    _h264FailedFor.add(session.deviceId);
    final attempt = _attempt;
    final feed = _detach();
    // A reconnect it replaces waits no longer.
    _stopLooking();
    await _closePlayer();
    if (feed != null) {
      await _stopFeed(feed);
    }

    final latest = _current;
    if (attempt != _attempt || latest == null || !latest.isLive) {
      return;
    }

    await _open(
      session.target,
      viaFallback: session.viaFallback,
      afterCable: _afterCable,
    );
  }

  /// The cable's way to the phone of [session], when Ferret couldn't
  /// reach or ask it. Never after its owner answered, and never twice.
  MirrorTarget? _fallbackFor(ViewSession session, ViewEnd end) {
    if (session.isCamera || session.isDisplay) {
      return null;
    }

    if (session.target.routeId != _routes.ferret.id) {
      return switch (_hasShown) {
        true => null,
        false => _ferretAfterCable(session, end),
      };
    }

    if (session.startedAt != null || _afterCable || !end.mayFallBack) {
      return null;
    }

    final cable = _routes.cableTargetFor(session.deviceId);
    if (cable == null || _routes.routeFor(cable) == null) {
      return null;
    }

    return cable;
  }

  /// A phone plugged in by USB that its cable couldn't show goes over
  /// Ferret instead, once, when Ferret reaches it. A no from its owner or
  /// a stop is never one of these.
  MirrorTarget? _ferretAfterCable(ViewSession session, ViewEnd end) {
    final deviceId = session.target.ferretDeviceId;
    // A stream that closes before its first picture failed to start too.
    final failed = end.mayFallBack || end == .failed || end == .lostConnection;
    if (deviceId == null ||
        session.viaFallback ||
        session.target.wireless ||
        !failed ||
        !_routes.ferret.isConnected(deviceId)) {
      return null;
    }

    return _routes.ferret.targetFor(deviceId);
  }

  /// The connection dropped while pictures showed: the last one stays,
  /// and the device is asked again once, as soon as it is back.
  void _reconnect(ViewSession session) {
    _detach();
    _stopLooking();
    _resuming = false;
    _current = session.copyWith(
      phase: .reconnecting,
      screenOff: false,
      sound: _askedSound,
    );
    _emit();
    _graceTimer = Timer(reconnectGrace, _onGraceOver);
    _reachable = _routes.changes.listen((_) => _resume());
    _resume();
  }

  void _onGraceOver() {
    final current = _current;
    if (current == null || current.phase != .reconnecting) {
      return;
    }

    unawaited(_closePlayer());
    _set(current.copyWith(lost: true));
  }

  void _resume() {
    final current = _current;
    final waits = current != null && current.phase == .reconnecting;
    if (current == null ||
        !waits ||
        _resuming ||
        !_routes.isReachable(current.target)) {
      return;
    }

    _resuming = true;
    unawaited(_reopen(current.target));
  }

  void _stopLooking() {
    _graceTimer?.cancel();
    _graceTimer = null;
    unawaited(_reachable?.cancel());
    _reachable = null;
  }

  /// Lets go of the feed without telling it anything, and hands it back.
  MirrorFeed? _detach() {
    final feed = _feed;
    unawaited(_feedEvents?.cancel());
    unawaited(_closeSound());
    _audioConfig = null;
    _feed = null;
    _feedEvents = null;
    _waitTimer?.cancel();
    _waitTimer = null;
    return feed;
  }

  Future<void> _stopFeed(MirrorFeed feed) async {
    try {
      await feed.stop();
    } on Object catch (error) {
      printWarning('Stopping a mirrored screen failed', error);
    }
  }

  MirrorRecord? _recordOf(ViewSession session, ViewEnd end) {
    final startedAt = session.startedAt;
    if (startedAt == null || session.isDisplay) {
      return null;
    }

    return MirrorRecord(
      deviceId: session.deviceId,
      deviceName: session.deviceName,
      role: .viewed,
      startedAt: startedAt,
      endedAt: _clock(),
      end: switch (end) {
        .stoppedHere => .viewerDone,
        .stoppedOnPhone => .stoppedOnPhone,
        .systemEnded => .systemEnded,
        .turnedOff => .turnedOff,
        .lostConnection => .lostConnection,
        _ => .failed,
      },
      camera: session.isCamera,
    );
  }

  void _set(ViewSession? session) {
    if (session == null) {
      return;
    }

    _current = session;
    _emit();
  }

  void _emit() {
    _syncSoundHold();
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }

  /// The phone the screen shows, as Ferret knows it, or by its serial.
  static String _phoneIdOf(MirrorTarget target) =>
      target.ferretDeviceId ?? target.id;

  /// A phone's screen gets its sound apart whenever its phone can send it
  /// alone, such as over adb, whichever way the pictures come.
  bool _sharesSound(MirrorTarget target) {
    if (target.camera || target.display) {
      return false;
    }

    return _sounds?.reachFor(_phoneIdOf(target)) != null;
  }

  /// Holds the phone's sound while its screen shows: the shared run, or,
  /// when the pictures bring it themselves, says so, so it never plays
  /// twice.
  void _syncSoundHold() {
    final current = _current;
    final phoneId = switch (current) {
      final shown? when shown.isLive && !shown.isCamera && !shown.isDisplay =>
        _phoneIdOf(shown.target),
      _ => null,
    };
    final held = _soundHold;
    if (held != null &&
        held.deviceId == phoneId &&
        held.carried == !_soundShared) {
      return;
    }

    _soundHold = null;
    held?.release();
    if (current == null || phoneId == null) {
      return;
    }

    _soundHold = _sounds?.hold(
      phoneId,
      carried: !_soundShared,
      videoPtsUs: switch (_sameClock(current.target)) {
        true => () => _player?.shownPtsUs,
        false => null,
      },
    );
  }

  /// Whether the shared sound comes from the same server as [target]'s
  /// pictures, with the same clock, so the two can be kept together.
  bool _sameClock(MirrorTarget target) {
    final reach = _sounds?.reachFor(_phoneIdOf(target));
    return reach != null &&
        reach.target.routeId == target.routeId &&
        reach.target.id == target.id;
  }

  /// The shared sound changed where it stands: the screen says so.
  void _onSharedSound() {
    final current = _current;
    if (!_soundShared || current == null || !current.isLive) {
      return;
    }

    final sound = _askedSoundOf(current.target);
    if (sound != current.sound) {
      _set(current.copyWith(sound: sound));
    }
  }

  void _emitStats() {
    if (!_statsChanges.isClosed) {
      _statsChanges.add(null);
    }
  }
}
