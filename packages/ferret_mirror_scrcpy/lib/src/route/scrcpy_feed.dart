import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:ferret_mirror_scrcpy/src/adb/adb.dart';
import 'package:ferret_mirror_scrcpy/src/apps/apps.dart';
import 'package:ferret_mirror_scrcpy/src/protocol/protocol.dart';
import 'package:ferret_mirror_scrcpy/src/route/scrcpy_control.dart';
import 'package:ferret_mirror_scrcpy/src/route/scrcpy_sockets.dart';
import 'package:ferret_mirror_scrcpy/src/server/server.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// One Android device's screen, encoded on the device by scrcpy's server
/// and read here through adb.
///
/// The device's owner isn't asked again: allowing this computer to debug
/// the device was the question. So there is never a [FeedWaiting].
class ScrcpyFeed implements MirrorFeed, DisplayDensity {
  ScrcpyFeed({
    required MirrorTarget target,
    required AdbBridge adb,
    required ScrcpyServerBundle serverBundle,
    required FeedOptions options,
    Random? random,
    void Function()? onEnded,
  }) : this._(
         target: target,
         adb: adb,
         serverBundle: serverBundle,
         options: options,
         serverOptions: .from(options, scid: _scid(random)),
         onEnded: onEnded,
       );

  /// One app on a display of its own, sized for its window. [tasks] says
  /// what is open on the phone, and is asked every [appPollInterval] to
  /// follow the app, and freshly before a task is moved.
  ScrcpyFeed.app({
    required MirrorTarget target,
    required AdbBridge adb,
    required ScrcpyServerBundle serverBundle,
    required AppDisplayOptions app,
    required TaskLooker tasks,
    Random? random,
    void Function()? onEnded,
    Duration appPollInterval = const Duration(seconds: 2),
    Duration appArrivalTimeout = const Duration(seconds: 8),
    Duration displayPoll = const Duration(milliseconds: 250),
    Duration displayWait = const Duration(seconds: 8),
  }) : this._(
         target: target,
         adb: adb,
         serverBundle: serverBundle,
         options: FeedOptions(
           codecs: app.codecs,
           maxFps: app.maxFps,
           bitrate: app.bitrate,
           control: true,
         ),
         serverOptions: .forApp(app, scid: _scid(random)),
         onEnded: onEnded,
         app: app,
         tasks: tasks,
         appPollInterval: appPollInterval,
         appArrivalTimeout: appArrivalTimeout,
         displayPoll: displayPoll,
         displayWait: displayWait,
       );

  ScrcpyFeed._({
    required this.target,
    required AdbBridge adb,
    required ScrcpyServerBundle serverBundle,
    required FeedOptions options,
    required ScrcpyServerOptions serverOptions,
    void Function()? onEnded,
    AppDisplayOptions? app,
    TaskLooker? tasks,
    this.appPollInterval = const Duration(seconds: 2),
    this.appArrivalTimeout = const Duration(seconds: 8),
    this.displayPoll = const Duration(milliseconds: 250),
    this.displayWait = const Duration(seconds: 8),
  }) : _adb = adb,
       _onEnded = onEnded,
       _serverBundle = serverBundle,
       _options = options,
       _serverOptions = serverOptions,
       _app = app,
       _tasks = tasks,
       _assembler = .new(fps: options.maxFps) {
    _control = ScrcpyControl(_sendControl);
    unawaited(_start());
  }

  static const Duration _serverExitGrace = Duration(seconds: 1);

  /// How long a move that is under way may hold up the ending.
  static const Duration _placingGrace = Duration(seconds: 3);

  /// How long an app's display that ended before its first picture waits
  /// for the server's last words: they may say its encoder had no room.
  static const Duration _lastWordsGrace = Duration(seconds: 1);

  /// How long one density change may take on the phone, and how many
  /// times a failed one is tried.
  static const Duration densityTimeout = Duration(seconds: 1);
  static const int densityAttempts = 3;

  /// How often an app's display is looked at, to follow the app on it.
  final Duration appPollInterval;

  /// How long an app has to come onto its display before it is said to
  /// have stayed on the phone.
  final Duration appArrivalTimeout;

  /// How often, and how long, the phone's display list is read for the
  /// app's display.
  final Duration displayPoll;
  final Duration displayWait;

  @override
  final MirrorTarget target;

  final AdbBridge _adb;
  final ScrcpyServerBundle _serverBundle;
  final FeedOptions _options;
  final ScrcpyServerOptions _serverOptions;
  final AppDisplayOptions? _app;
  final TaskLooker? _tasks;
  final H264FeedAssembler _assembler;
  final ScrcpyDemuxer _demuxer = .new();
  final ScrcpyDemuxer _audioDemuxer = .audio();
  final AudioFeedAssembler _audioAssembler = .new();
  final StreamController<FeedEvent> _events = .new();
  late final ScrcpyControl _control;

  AdbShell? _server;
  ScrcpySockets? _sockets;
  StreamSubscription<Uint8List>? _videoSubscription;
  StreamSubscription<Uint8List>? _audioSubscription;
  StreamSubscription<List<int>>? _repliesSubscription;

  /// Told once the feed has ended and cleaned up, so its route lets go.
  final void Function()? _onEnded;
  final DeviceMessageReader _replies = DeviceMessageReader();
  String _lastServerLine = '';
  bool _ended = false;
  bool _encoderExhausted = false;

  /// Finding the app's display and putting the app on it: the feed ends
  /// only once that is done, so a task is never moved onto a display that
  /// is going away.
  Future<void>? _placing;

  /// The one ending every [stop] waits for.
  Future<void>? _ending;

  /// The feed's own messages sent before the sockets were there, such as
  /// the window's size: the server can say which display it made a moment
  /// before they are. Input from that moment is let go, so a lock that
  /// comes before the sockets can't let a held tap or key through after.
  final List<Uint8List> _waitingControl = [];

  /// The messages kept until the sockets are there; all others are input.
  /// Turning the phone's screen off or on is a setting, not input: the
  /// toolbar already says it is done, so it must reach the phone.
  static const _kept = {
    ControlMessage.typeResizeDisplay,
    ControlMessage.typeResetVideo,
    ControlMessage.typeSetDisplayPower,
  };
  bool _framesArrived = false;

  /// The display the server made for the app, once it said which.
  int? displayId;

  /// The density asked for the app's display; null keeps the one it was
  /// made with.
  int? _density;

  /// The density the phone took last: an override from Ferret, once one
  /// went. Only a change that went counts, so a failed one is tried again.
  /// Null after one that failed too, as it may have gone all the same.
  int? _densityApplied;

  /// Whether Ferret has sent a density for the display at all.
  bool _densityTried = false;

  /// Density changes, one after the other, in the order asked.
  Future<void> _densityChanges = Future.value();
  AppPlace? _appPlace;
  DateTime? _displaySince;
  Timer? _appPoll;
  bool _polling = false;
  int _failedLooks = 0;

  /// Failed looks in a row at what is open before an app on its way is
  /// given up on.
  static const maxFailedLooks = 5;

  @override
  Stream<FeedEvent> get events => _events.stream;

  @override
  MirrorControl? get control {
    if (!_options.control) {
      return null;
    }

    return _control;
  }

  /// The device's name as its scrcpy server reports it, once connected.
  String? deviceName;

  /// Restarts the device's encoder (scrcpy's "reset video"), which starts
  /// with a keyframe.
  @override
  Future<void> requestKeyframe() async =>
      _sendControl(ControlMessage.resetVideo());

  /// scrcpy's server takes its bitrate once, when it starts, so this does
  /// nothing. Open a new feed for another bitrate.
  @override
  Future<void> setBitrate(int bitrate) async {}

  @override
  Future<void> stop() => _end(.stoppedHere);

  Future<void> _start() async {
    if (!_options.codecs.contains(MirrorCodec.h264)) {
      return _end(.noCodec);
    }

    // A locked phone puts the app to sleep on its display: nothing would
    // ever show.
    if (_app != null && await _phoneLocked()) {
      return _end(.phoneLocked);
    }

    try {
      final serverFile = await _serverBundle.ensure();
      await _launch(serverFile);
    } on ScrcpyServerException catch (error) {
      await _end(.failed, detail: error.message);
    } on AdbException catch (error) {
      await _end(.notConnected, detail: error.message);
    } on IOException catch (error) {
      await _end(.failed, detail: '$error');
    }
  }

  Future<void> _launch(File serverFile) async {
    final serial = target.id;
    await _adb.push(serial, serverFile, _serverOptions.devicePath);
    if (_ended) {
      return _removeServerFile();
    }

    final server = await _adb.startShell(serial, _serverOptions.shellCommand);
    _server = server;
    _watch(server);

    final sockets = await ScrcpySockets.connect(
      () => _adb.open(serial, _serverOptions.socketName),
      shouldGiveUp: () => _ended,
      audio: _serverOptions.audio,
    );
    if (_ended) {
      sockets?.close();
      return _cleanUp();
    }

    if (sockets == null) {
      return _end(.failed, detail: 'No answer from scrcpy: $_lastServerLine');
    }

    _sockets = sockets;
    _waitingControl.forEach(sockets.sendControl);
    _waitingControl.clear();
    if (_app != null) {
      _placing = _findDisplay();
    }
    _videoSubscription = sockets.video.listen(
      _onVideo,
      onDone: () => unawaited(_end(.lostConnection)),
    );
    _audioSubscription = sockets.audio?.listen(
      _onAudio,
      onError: (Object _) => _loseAudio(),
    );
    _repliesSubscription = sockets.replies.listen(_onReplies);
  }

  /// The device's clipboard comes to this computer, as scrcpy's own
  /// window does it.
  void _onReplies(List<int> chunk) {
    for (final message in _replies.add(chunk)) {
      if (message case DeviceClipboard(:final text) when !_ended) {
        _events.add(FeedCopied(text));
      }
    }
  }

  /// Keeps the server's last words for a failure's detail, and ends the
  /// feed when the server ends first.
  void _watch(AdbShell server) {
    server.lines.listen((line) {
      if (line.trim().isNotEmpty) {
        _lastServerLine = line.trim();
      }

      if (ServerLog.isEncoderExhausted(line)) {
        _encoderExhausted = true;
      }
    }, onError: (Object _) {});
    unawaited(
      server.done.then((_) {
        final reason = switch (_sockets) {
          null => FeedEnd.failed,
          _ => FeedEnd.lostConnection,
        };
        return _end(reason, detail: 'scrcpy ended: $_lastServerLine');
      }),
    );
  }

  void _onVideo(Uint8List chunk) {
    try {
      _demuxer.add(chunk).forEach(_onPacket);
    } on FormatException catch (error) {
      unawaited(_end(.failed, detail: error.message));
    }
  }

  /// Sound that stops making sense is given up on; the pictures go on.
  void _onAudio(Uint8List chunk) {
    if (_ended) {
      return;
    }

    try {
      for (final packet in _audioDemuxer.add(chunk)) {
        _audioAssembler.add(packet).forEach(_events.add);
      }
    } on FormatException {
      _loseAudio();
    }
  }

  void _loseAudio() {
    unawaited(_audioSubscription?.cancel());
    _audioSubscription = null;
    if (!_ended) {
      _events.add(const FeedAudioUnavailable(.failed));
    }
  }

  void _onPacket(ScrcpyPacket packet) {
    if (_ended) {
      return;
    }

    switch (packet) {
      case DeviceMetaPacket(:final deviceName):
        this.deviceName = deviceName;
      case CodecPacket(codecId: CodecPacket.h264):
        break;
      case CodecPacket(codecId: CodecPacket.disabled):
        unawaited(_end(.failed, detail: 'The device turned the video off'));
      case CodecPacket(codecId: CodecPacket.configurationError):
        unawaited(_end(.failed, detail: 'The device could not set up video'));
      case CodecPacket(:final codecId):
        unawaited(_end(.noCodec, detail: 'Codec ${codecId.toRadixString(16)}'));
      case SessionPacket(:final width, :final height):
        _control.setVideoSize(width, height);
      case MediaPacket(:final isConfig):
        _framesArrived = _framesArrived || !isConfig;
        _assembler.add(packet).forEach(_events.add);
    }
  }

  void _sendControl(Uint8List message) {
    if (_ended) {
      return;
    }

    final sockets = _sockets;
    if (sockets == null) {
      if (message.isNotEmpty && _kept.contains(message.first)) {
        _waitingControl.add(message);
      }

      return;
    }

    sockets.sendControl(message);
  }

  /// The display the server made, by its name in the phone's display
  /// list. The server doesn't say it here: it would have to log it, with
  /// what it opens.
  Future<void> _findDisplay() async {
    final deadline = DateTime.now().add(displayWait);
    while (!_ended && DateTime.now().isBefore(deadline)) {
      try {
        // Within what is left of the wait, however slow the phone is.
        final displays = await _adb.shell(target.id, [
          'dumpsys',
          'display',
        ], timeout: deadline.difference(DateTime.now()));
        final id = ServerLog.displayIdIn(
          displays,
          _serverOptions.displayName,
        );
        if (id != null) {
          await _onDisplay(id);
          return;
        }
      } on AdbException catch (error) {
        printDebug('Looking for the app\'s display: ${error.message}');
      }

      final left = deadline.difference(DateTime.now());
      await Future<void>.delayed(switch (left < displayPoll) {
        true => left,
        false => displayPoll,
      });
    }

    if (!_ended) {
      unawaited(_end(.failed, detail: 'The app\'s display never showed'));
    }
  }

  /// Puts the app on the display [id] the server made: opens it there, or
  /// moves its task over. Then follows it.
  Future<void> _onDisplay(int id) async {
    final app = _app;
    displayId = id;
    if (_density != null) {
      _applyDensity();
    }
    if (app == null || _ended) {
      return;
    }

    if (!PhoneApp.isPackageName(app.app.packageName)) {
      unawaited(_end(.failed, detail: 'Not a package name'));
      return;
    }

    _displaySince = DateTime.now();
    _setAppPlace(.opening);
    switch (app.app) {
      case OpenApp(:final packageName):
        _control.startApp(packageName);
      case MoveTask(:final rootTaskId, :final packageName):
        final movesAlone = await _movesAlone(rootTaskId, packageName);
        // Stopped while the phone was asked: nothing moves.
        if (_ended) {
          return;
        }

        if (!movesAlone) {
          _setAppPlace(.stayedOnPhone);
          return;
        }

        await _quietly(
          () => _adb.shell(target.id, [
            'am',
            'display',
            'move-stack',
            '$rootTaskId',
            '$id',
          ]),
        );
    }

    if (_ended) {
      return;
    }

    _appPoll = Timer.periodic(appPollInterval, (_) => unawaited(_followApp()));
  }

  /// Where the app is, from what is open on the phone. A move that Android
  /// refused says nothing, so this is how it is known.
  Future<void> _followApp() async {
    final tasks = _tasks;
    final id = displayId;
    if (tasks == null || id == null || _polling || _ended) {
      return;
    }

    _polling = true;
    final TaskLook look;
    try {
      look = await tasks(fresh: false);
    } on Object catch (error) {
      _onLookFailed(error);
      return;
    } finally {
      _polling = false;
    }

    _failedLooks = 0;
    if (_ended) {
      return;
    }

    final wanted = _app?.app.packageName;
    final isThere = look.tasks.any(
      (task) => task.displayId == id && task.packageName == wanted,
    );
    if (isThere) {
      _setAppPlace(.shown);
      return;
    }

    if (_appPlace == .shown) {
      _setAppPlace(.left);
      return;
    }

    // Only a look taken after the deadline says the app didn't come: an
    // earlier one, answered late or shared with another window, may have
    // missed it arriving.
    final since = _displaySince;
    final waited =
        since != null && look.at.difference(since) >= appArrivalTimeout;
    if (_appPlace == .opening && waited) {
      _setAppPlace(.stayedOnPhone);
    }
  }

  /// The phone keeps not saying what is open: an app on its way can't be
  /// told from one that stayed, so the feed says it failed. An app already
  /// shown stays: its pictures say enough.
  void _onLookFailed(Object error) {
    _failedLooks++;
    printDebug('Looking at what is open on the phone failed: $error');
    if (_failedLooks >= maxFailedLooks && _appPlace == .opening) {
      unawaited(_end(.failed, detail: 'The phone stopped saying what is open'));
    }
  }

  /// Whether the root task [rootTaskId] still holds [packageName] alone,
  /// on the phone's own screen: the move takes the whole root, so the
  /// phone is asked right now, not a moment ago.
  Future<bool> _movesAlone(int rootTaskId, String packageName) async {
    final tasks = _tasks;
    if (tasks == null) {
      return false;
    }

    try {
      final inRoot = [
        for (final task in (await tasks(fresh: true)).tasks)
          if (task.rootTaskId == rootTaskId) task,
      ];
      return inRoot.length == 1 &&
          inRoot.single.packageName == packageName &&
          inRoot.single.onPhone;
    } on Object catch (error) {
      printDebug('Looking at the task to move failed: $error');
      return false;
    }
  }

  /// scrcpy keeps a display's density through resizes, so Android's own
  /// override changes it: the app on it lays itself out again, still open.
  /// Each change names its dpi, the first one too: a resize can move the
  /// display's own density, so `reset` is only for the end.
  @override
  void setDisplayDensity(int dpi) {
    final app = _app;
    if (app == null || _ended) {
      return;
    }

    _density = dpi;
    if (displayId != null) {
      _applyDensity();
    }
  }

  void _applyDensity() {
    _densityChanges = _densityChanges.then((_) async {
      for (var attempt = 1; attempt <= densityAttempts; attempt++) {
        final id = displayId;
        final wanted = _density;
        // Asked for the density it was made with, before any override:
        // nothing to change.
        final isMade = !_densityTried && wanted == _app?.dpi;
        if (id == null || wanted == null || _ended || isMade) {
          return;
        }

        if (wanted == _densityApplied) {
          return;
        }

        _densityTried = true;
        _densityApplied = null;
        try {
          await _adb.shell(target.id, [
            'wm',
            'density',
            '$wanted',
            '-d',
            '$id',
          ], timeout: densityTimeout);
          _densityApplied = wanted;
        } on Object catch (error) {
          printDebug('Setting the app display\'s density failed: $error');
        }
      }
    });
  }

  void _setAppPlace(AppPlace place) {
    if (_appPlace == place || _ended) {
      return;
    }

    _appPlace = place;
    _events.add(FeedAppChanged(place));
  }

  /// Ends the feed once: every caller gets the same ending, and waits for
  /// all of it.
  Future<void> _end(FeedEnd reason, {String? detail}) =>
      _ending ??= _endOnce(reason, detail);

  Future<void> _endOnce(FeedEnd reason, String? detail) async {
    _ended = true;
    _appPoll?.cancel();
    final server = _server;
    if (_app != null && !_framesArrived && server != null) {
      await server.done.timeout(_lastWordsGrace, onTimeout: () {});
    }
    // An app's display whose encoder had no room: the phone is sending as
    // many pictures as it can already.
    final reasonHere = switch (_app != null &&
        _encoderExhausted &&
        !_framesArrived) {
      true => FeedEnd.busy,
      false => reason,
    };
    _events.add(FeedEnded(reasonHere, detail: detail));
    await _placing?.timeout(_placingGrace, onTimeout: () {});
    await _cleanUp();
    unawaited(_events.close());
    _onEnded?.call();
  }

  /// Closing the sockets is what tells the server to end. It gets a moment
  /// to do so and delete its own file, then it is cut off.
  Future<void> _cleanUp() async {
    // Briefly: the sockets close, and the display goes, whatever the phone
    // says. An override names the display by a key a later one never
    // reuses, but none is left behind when the phone answers in time.
    await _densityChanges.timeout(densityTimeout, onTimeout: () {});
    if ((displayId, _densityTried) case (final id?, true)) {
      try {
        await _adb.shell(target.id, [
          'wm',
          'density',
          'reset',
          '-d',
          '$id',
        ], timeout: densityTimeout);
      } on Object catch (error) {
        printDebug('Resetting the app display\'s density failed: $error');
      }
    }

    await _videoSubscription?.cancel();
    await _audioSubscription?.cancel();
    await _repliesSubscription?.cancel();
    _replies.clear();
    _sockets?.close();

    if (_server case final server?) {
      _server = null;
      await server.done.timeout(_serverExitGrace, onTimeout: server.kill);
    }

    await _quietly(() => _adb.release(target.id, _serverOptions.socketName));
    await _removeServerFile();
  }

  Future<void> _removeServerFile() => _quietly(
    () => _adb.shell(target.id, ['rm', '-f', _serverOptions.devicePath]),
  );

  /// How long the phone may take to say whether it is locked.
  static const Duration lockCheckTimeout = Duration(seconds: 2);

  Future<bool> _phoneLocked() async {
    try {
      final policy = await _adb.shell(
        target.id,
        PhoneLock.command,
        timeout: lockCheckTimeout,
      );
      return PhoneLock.isShowing(policy);
    } on AdbException catch (error) {
      printDebug('Whether the phone is locked is unknown: ${error.message}');
      return false;
    }
  }

  static int _scid(Random? random) =>
      (random ?? Random.secure()).nextInt(1 << 31);

  static Future<void> _quietly(Future<Object?> Function() command) async {
    try {
      await command();
    } on AdbException catch (error) {
      printDebug('adb clean-up skipped: ${error.message}');
    }
  }
}
