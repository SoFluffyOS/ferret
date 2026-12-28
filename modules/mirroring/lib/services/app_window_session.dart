import 'dart:async';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/feed_player.dart';
import 'package:mirroring/services/screenshot_store.dart';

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
    ScreenshotStore? screenshots,
    this.resizeDelay = const Duration(milliseconds: 150),
    this.noticeTime = const Duration(seconds: 10),
    this.firstPictureTimeout = const Duration(seconds: 10),
    this.unlockPoll = const Duration(seconds: 2),
  }) : _target = target,
       _route = route,
       _createDecoder = createDecoder,
       _codecs = codecs,
       _clock = clock ?? DateTime.now,
       _readClipboard = readClipboard ?? _readSystemClipboard,
       _writeClipboard = writeClipboard ?? _writeSystemClipboard,
       _screenshots = screenshots ?? ScreenshotStore();

  /// Text on a big window needs more than a phone's screen.
  static const bitrate = 12000000;
  static const maxFps = 60;

  /// The window's last size is sent this long after it stopped changing,
  /// so a drag to resize doesn't restart the phone's encoder at each step.
  final Duration resizeDelay;

  /// How long a notice such as a saved screenshot stays.
  final Duration noticeTime;

  /// How long the app's display has to show its first picture, as a
  /// phone's screen has.
  final Duration firstPictureTimeout;

  /// How often a locked phone is asked whether it is unlocked yet.
  final Duration unlockPoll;

  /// How long closing the app on the phone may take.
  static const closeTimeout = Duration(seconds: 5);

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
  final ScreenshotStore _screenshots;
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
  StageNotice? _notice;
  Timer? _noticeTimer;
  String? _screenshotPath;
  bool _phoneScreenOff = false;
  Timer? _firstPicture;

  /// What the app's display opened with, to open it again after the phone
  /// is unlocked.
  ({int width, int height, int dpi})? _openedWith;
  Timer? _unlockWait;

  /// While Ferret is locked, nothing typed or pasted here reaches the
  /// phone, and nothing is decoded: the window shows only the lock screen.
  /// Unlocked, the picture starts again from the next keyframe.
  bool get locked => _locked;

  set locked(bool locked) {
    if (_locked == locked) {
      return;
    }

    _locked = locked;
    _applyLock();
    notifyListeners();
  }

  bool _locked = false;

  /// While the window can't be seen, such as minimized on Desktop, nothing
  /// is decoded and the window keeps its last picture. Seen again, the
  /// picture starts from a fresh keyframe. Input still reaches the phone.
  bool get hidden => _hidden;

  set hidden(bool hidden) {
    if (_hidden == hidden) {
      return;
    }

    _hidden = hidden;
    _applyLock();
    notifyListeners();
  }

  bool _hidden = false;

  AppWindowPhase get phase => _phase;

  /// What to draw, or null before the first picture.
  ValueListenable<MirrorPicture?> get picture => _picture;

  /// The phone the app is on.
  String get deviceName => _target.name;

  /// What the window says over the app for a moment, such as where a
  /// screenshot went.
  StageNotice? get notice => _notice;

  /// The folder screenshots go to, as people read it.
  String get screenshotFolder => _screenshots.folderLabel;

  /// Starts the app's display at [width] by [height] pixels, the window's
  /// size, drawn at [dpi].
  Future<void> start({
    required int width,
    required int height,
    required int dpi,
  }) {
    if (_stopped) {
      return Future.value();
    }

    // Moved to another window: the app goes on, at that window's size.
    if (_started) {
      setDensity(dpi);
      resize(width, height);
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
    _openedWith = (width: width, height: height, dpi: dpi);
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
    _applyDensity();
    _applySize();
    if (_phoneScreenOff) {
      _applyPhoneScreen();
    }
    final player = FeedPlayer(
      decoder: _createDecoder(),
      clock: _clock,
      maxDecoding: 3,
      onShown: () {},
      onKeyframeNeeded: () => unawaited(feed.requestKeyframe()),
    );
    _player = player;
    _applyLock();
    player.picture.addListener(_onPicture);
    _events = feed.events.listen(
      _onEvent,
      onError: (Object error) {
        printWarning('An app\'s pictures stopped arriving', error);
        _onEvent(const FeedEnded(.failed));
      },
    );
  }

  void _applyLock() {
    final player = _player;
    if (player == null) {
      return;
    }

    if (_locked || _hidden) {
      _firstPicture?.cancel();
      player.pause();
      return;
    }

    player.resume();
    _awaitFirstPicture();
  }

  // Shown with nothing to show, a window would stay blank for good:
  // without a first picture in time, it says it failed. Locked, nothing
  // is decoded, so the wait starts over on unlock.
  void _awaitFirstPicture() {
    if (_picture.value != null || (_firstPicture?.isActive ?? false)) {
      return;
    }

    _firstPicture = Timer(firstPictureTimeout, () {
      if (_picture.value == null && !_phase.isOver && !_stopped) {
        _setPhase(.failed);
      }
    });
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

  /// The window went to a screen with another pixel ratio: the app's
  /// display takes [dpi], and the app lays itself out again, still open.
  void setDensity(int dpi) {
    _density = dpi;
    _applyDensity();
  }

  int? _density;

  void _applyDensity() {
    if ((_feed, _density) case (final DisplayDensity display, final dpi?)) {
      display.setDisplayDensity(dpi);
    }
  }

  /// Brings the app to the front of the phone's own screen, once this
  /// window has given it back.
  Future<bool> showOnPhone() => _route.showOnPhone(_target, app.packageName);

  /// Whether the app's route can close it on the phone.
  bool get canCloseOnPhone => _route is AppClosingRoute;

  /// Closes the app on the phone, as swiping it away from Recents does,
  /// once its display is gone. Never throws: a phone that doesn't answer
  /// in [closeTimeout] keeps the app.
  Future<void> closeOnPhone() async {
    if (_route case final AppClosingRoute route) {
      await stop();
      try {
        await route.closeApp(_target, app.packageName).timeout(closeTimeout);
      } on Object catch (error) {
        printWarning('Closing an app on its phone failed', error.runtimeType);
      }
    }
  }

  /// Whether the phone's own screen can go off while this app shows:
  /// over a cable, once the app's display is there.
  bool get canTurnPhoneScreenOff => _feed?.control is DisplayPowerControl;

  /// Turns the phone's own screen off, or back on, while the app goes on
  /// showing here. Sent again whenever asked: the phone turns it back on
  /// by itself when another window of it closes.
  void setPhoneScreenOff(bool off) {
    _phoneScreenOff = off;
    _applyPhoneScreen();
  }

  void _applyPhoneScreen() {
    if (_feed?.control case final DisplayPowerControl power) {
      power.setDisplayPower(on: !_phoneScreenOff);
    }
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

  /// While Ferret is locked nothing new goes, but the release of a key or
  /// a button pressed before still does: held, it would stay down on the
  /// phone. A release types nothing.
  void perform(InputAction action) {
    final control = _feed?.control;
    if (control == null || _phase.isOver) {
      return;
    }

    if (locked && !_isRelease(action)) {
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
      case TakeScreenshot():
        unawaited(screenshot());
      case OpenTextField() || PickFiles() || NoInput():
        return;
    }
  }

  static bool _isRelease(InputAction action) => switch (action) {
    SendKey(:final key) => key.phase == .up,
    SendPointer(:final pointer) =>
      pointer.phase == .up || pointer.phase == .cancel,
    _ => false,
  };

  /// Saves the app's picture as it is right now to a file named after the
  /// phone and the app, and says where it went. Nothing is saved while
  /// Ferret is locked.
  Future<void> screenshot() async {
    final player = _player;
    if (player == null || _picture.value == null || locked || _stopped) {
      return;
    }

    final path = _screenshots.pathFor('$deviceName ${app.label}', _clock());
    final saved = await player.savePicture(path);
    if (_stopped) {
      return;
    }

    if (!saved) {
      _screenshotPath = null;
      _showNotice(.screenshotFailed);
      return;
    }

    _screenshotPath = path;
    _showNotice(.screenshotSaved);
  }

  /// Shows the last screenshot in its folder.
  Future<void> revealScreenshot() async {
    final path = _screenshotPath;
    if (path == null) {
      return;
    }

    dismissNotice();
    try {
      await _screenshots.reveal(path);
    } on Object catch (error) {
      printWarning('Showing the screenshot in its folder failed', error);
    }
  }

  void dismissNotice() {
    _noticeTimer?.cancel();
    _noticeTimer = null;
    if (_notice == null || _stopped) {
      return;
    }

    _notice = null;
    notifyListeners();
  }

  void _showNotice(StageNotice notice) {
    _noticeTimer?.cancel();
    _notice = notice;
    _noticeTimer = Timer(noticeTime, dismissNotice);
    notifyListeners();
  }

  /// Ends the app's display: the app goes back to the phone's screen.
  /// Every caller waits for the same ending, a start under way included.
  Future<void> stop() => _stopping ??= _stopOnce();

  Future<void> _stopOnce() async {
    _stopped = true;
    _unlockWait?.cancel();
    _resize?.cancel();
    _firstPicture?.cancel();
    _noticeTimer?.cancel();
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

    if (reason == FeedEnd.phoneLocked) {
      _waitForUnlock();
      return;
    }

    _setPhase(switch (reason) {
      .busy => .busy,
      .notConnected || .lostConnection || .noAnswer => .disconnected,
      _ => .failed,
    });
  }

  /// Lets go of the display that showed nothing, and asks the phone every
  /// [unlockPoll] whether it is unlocked: then the app opens again, at the
  /// window's size now.
  void _waitForUnlock() {
    unawaited(_letGoOfFeed());
    _setPhase(.locked);
    _unlockWait?.cancel();
    _unlockWait = Timer.periodic(unlockPoll, (_) => unawaited(_checkUnlock()));
  }

  bool _checking = false;

  Future<void> _checkUnlock() async {
    if (_checking || _stopped || _phase != .locked) {
      return;
    }

    _checking = true;
    final locked = await _route
        .isLocked(_target)
        .catchError((Object _) => true);
    _checking = false;
    final opened = _openedWith;
    if (locked || _stopped || _phase != .locked || opened == null) {
      return;
    }

    _unlockWait?.cancel();
    _unlockWait = null;
    _setPhase(.starting);
    _opening = _open(
      width: _waitingSize?.width ?? opened.width,
      height: _waitingSize?.height ?? opened.height,
      dpi: _density ?? opened.dpi,
    );
  }

  Future<void> _letGoOfFeed() async {
    _firstPicture?.cancel();
    final events = _events;
    final feed = _feed;
    final player = _player;
    _events = null;
    _feed = null;
    _player = null;
    await events?.cancel();
    player?.picture.removeListener(_onPicture);
    await feed?.stop();
    await player?.close();
  }

  void _onPicture() {
    if (_stopped) {
      return;
    }

    _picture.value = _player?.picture.value;
    if (_picture.value != null) {
      _firstPicture?.cancel();
    }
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
