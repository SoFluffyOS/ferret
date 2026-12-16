import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/feed_player.dart';

/// One phone app in one window on this computer: the display the phone
/// makes for it, its pictures, and the mouse and keyboard that drive it.
/// Stopping it gives the app back to the phone's own screen.
class AppWindowSession extends ChangeNotifier {
  AppWindowSession({
    required this.app,
    required this.show,
    required MirrorTarget target,
    required AppDisplayRoute route,
    required MirrorDecoder Function() createDecoder,
    required List<MirrorCodec> codecs,
    DateTime Function()? clock,
    Future<String?> Function()? readClipboard,
    Future<void> Function(String text)? writeClipboard,
    this.resizeDelay = const Duration(milliseconds: 150),
  }) : _target = target,
       _route = route,
       _createDecoder = createDecoder,
       _codecs = codecs,
       _clock = clock ?? DateTime.now,
       _readClipboard = readClipboard ?? _readSystemClipboard,
       _writeClipboard = writeClipboard ?? _writeSystemClipboard;

  /// Text on a big window needs more than a phone's screen.
  static const bitrate = 12000000;
  static const maxFps = 60;

  /// The window's last size is sent this long after it stopped changing,
  /// so a drag to resize doesn't restart the phone's encoder at each step.
  final Duration resizeDelay;

  final PhoneApp app;

  /// The app to open, or the task to move over from the phone's screen.
  final AppToShow show;

  final MirrorTarget _target;
  final AppDisplayRoute _route;
  final MirrorDecoder Function() _createDecoder;
  final List<MirrorCodec> _codecs;
  final DateTime Function() _clock;
  final Future<String?> Function() _readClipboard;
  final Future<void> Function(String text) _writeClipboard;
  final ValueNotifier<MirrorPicture?> _picture = .new(null);

  MirrorFeed? _feed;
  FeedPlayer? _player;
  StreamSubscription<FeedEvent>? _events;
  Timer? _resize;
  AppWindowPhase _phase = .starting;
  bool _started = false;
  bool _stopped = false;
  Future<void>? _opening;
  Future<void>? _stopping;
  ({int width, int height})? _waitingSize;

  /// While Ferret is locked, nothing typed or pasted here reaches the
  /// phone: the window shows only the lock screen.
  bool locked = false;

  AppWindowPhase get phase => _phase;

  /// What to draw, or null before the first picture.
  ValueListenable<MirrorPicture?> get picture => _picture;

  /// The phone the app is on.
  String get deviceName => _target.name;

  /// Starts the app's display at [width] by [height] pixels, the window's
  /// size, drawn at [dpi].
  Future<void> start({
    required int width,
    required int height,
    required int dpi,
  }) {
    if (_started || _stopped) {
      return Future.value();
    }

    _started = true;
    return _opening = _open(width: width, height: height, dpi: dpi);
  }

  Future<void> _open({
    required int width,
    required int height,
    required int dpi,
  }) async {
    final MirrorFeed feed;
    try {
      feed = await _route.openApp(
        _target,
        AppDisplayOptions(
          app: show,
          width: width,
          height: height,
          dpi: dpi,
          codecs: [
            for (final codec in _codecs)
              if (codec == .h264) codec,
          ],
          maxFps: maxFps,
          bitrate: bitrate,
        ),
      );
    } on Object catch (error) {
      printWarning('Opening an app on its own display failed', error);
      _setPhase(.failed);
      return;
    }

    if (_stopped) {
      await feed.stop();
      return;
    }

    _feed = feed;
    _applySize();
    final player = FeedPlayer(
      decoder: _createDecoder(),
      clock: _clock,
      maxDecoding: 3,
      onShown: () {},
      onKeyframeNeeded: () => unawaited(feed.requestKeyframe()),
    );
    _player = player;
    player.picture.addListener(_onPicture);
    _events = feed.events.listen(
      _onEvent,
      onError: (Object error) {
        printWarning('An app\'s pictures stopped arriving', error);
        _onEvent(const FeedEnded(.failed));
      },
    );
  }

  /// The window is [width] by [height] pixels now. The app lays itself
  /// out again for it, a moment after the window stops changing.
  void resize(int width, int height) {
    _resize?.cancel();
    _resize = Timer(resizeDelay, () {
      _waitingSize = (width: width, height: height);
      _applySize();
    });
  }

  /// The window's last size goes to the display once there is one to
  /// resize: a resize before the feed came isn't lost.
  void _applySize() {
    final size = _waitingSize;
    if (size == null) {
      return;
    }

    if (_feed?.control case final DisplayResizing display) {
      _waitingSize = null;
      display.resizeDisplay(size.width, size.height);
    }
  }

  void perform(InputAction action) {
    final control = _feed?.control;
    if (control == null || _phase.isOver || locked) {
      return;
    }

    switch (action) {
      case SendPointer(:final pointer):
        control.pointer(pointer);
      case SendKey(:final key):
        control.key(key);
      case SendText(:final text):
        control.text(text);
      case PasteText(:final text):
        control.setClipboard(text, paste: true);
      case PasteClipboard():
        unawaited(_paste(control));
      case PressButton(:final button):
        control.press(button);
      case OpenTextField() || TakeScreenshot() || NoInput():
        return;
    }
  }

  /// Ends the app's display: the app goes back to the phone's screen.
  /// Every caller waits for the same ending, a start under way included.
  Future<void> stop() => _stopping ??= _stopOnce();

  Future<void> _stopOnce() async {
    _stopped = true;
    _resize?.cancel();
    await _opening;
    await _events?.cancel();
    _player?.picture.removeListener(_onPicture);
    await _feed?.stop();
    await _player?.close();
  }

  @override
  void dispose() {
    unawaited(stop());
    _picture.dispose();
    super.dispose();
  }

  void _onEvent(FeedEvent event) {
    switch (event) {
      case FeedConfigured(:final config):
        unawaited(_configure(config));
      case FeedFrame(:final frame, :final lost):
        _player?.add(frame, lost: lost);
      case FeedAppChanged(:final place):
        _onPlace(place);
      case FeedCopied(:final text):
        unawaited(_writeClipboard(text));
      case FeedEnded(:final reason):
        _onEnded(reason);
      case FeedWaiting() ||
          FeedAccepted() ||
          FeedAudioConfigured() ||
          FeedAudio() ||
          FeedAudioUnavailable() ||
          FeedControlChanged() ||
          FeedCameraChanged() ||
          FeedSourceState() ||
          FeedStats():
        return;
    }
  }

  /// A picture this computer can't decode ends the app's window. One a
  /// newer config replaced is no news.
  Future<void> _configure(MirrorStreamConfig config) async {
    final player = _player;
    if (player == null) {
      return;
    }

    final result = await player.configure(config);
    if (result == .failed && identical(_player, player) && !_stopped) {
      _setPhase(.failed);
    }
  }

  void _onPlace(AppPlace place) {
    if (_phase.isOver) {
      return;
    }

    _setPhase(switch (place) {
      .opening => .opening,
      .shown => .shown,
      .stayedOnPhone => .stayedOnPhone,
      .left => .closedOnPhone,
    });
  }

  void _onEnded(FeedEnd reason) {
    if (_phase.isOver || _stopped) {
      return;
    }

    _setPhase(switch (reason) {
      .busy => .busy,
      .notConnected || .lostConnection || .noAnswer => .disconnected,
      _ => .failed,
    });
  }

  void _onPicture() {
    if (_stopped) {
      return;
    }

    _picture.value = _player?.picture.value;
  }

  Future<void> _paste(MirrorControl control) async {
    final text = await _readClipboard();
    // Locked, or closed, while the clipboard was read: nothing goes.
    if (text == null || text.isEmpty || locked || _stopped) {
      return;
    }

    control.setClipboard(text, paste: true);
  }

  /// A phase that is over lets the phone's encoder go at once: the window
  /// keeps saying why until it closes.
  void _setPhase(AppWindowPhase phase) {
    if (_phase == phase) {
      return;
    }

    _phase = phase;
    notifyListeners();
    if (phase.isOver) {
      unawaited(stop());
    }
  }

  static Future<String?> _readSystemClipboard() async {
    try {
      return (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    } on PlatformException {
      return null;
    }
  }

  static Future<void> _writeSystemClipboard(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on PlatformException {
      return;
    }
  }
}
