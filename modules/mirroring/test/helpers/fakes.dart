import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:ferret_remote_input/ferret_remote_input.dart' as remote;
import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/protocol.dart';

/// A screen capture in memory: the test answers the prompt and makes the
/// frames.
class FakeCapture implements ScreenCapture {
  FakeCapture({this.supportNow = const CaptureSupport(h264: true, jpeg: true)});

  CaptureSupport supportNow;
  AudioCaptureSupport soundNow = .unsupported;

  /// What the owner answers when Android asks to capture sound.
  bool grantsSound = true;
  int soundAsks = 0;
  bool startResult = true;

  /// False keeps the prompt open after a cancel, as when the owner taps
  /// Start at the same moment.
  bool cancelClosesPrompt = true;
  final StreamController<CaptureEvent> _events = .broadcast(sync: true);
  final List<ConsentTexts> asked = [];
  final List<CaptureOptions> started = [];
  final List<int> bitrates = [];
  Completer<ConsentResult>? _consent;
  int keyframeRequests = 0;
  int stops = 0;
  int cancels = 0;
  bool disposed = false;

  /// Answers the system prompt.
  void answer(ConsentResult result) => _consent?.complete(result);

  void emit(CaptureEvent event) => _events.add(event);

  void emitFrame({bool keyframe = false, int bytes = 10, int ptsUs = 0}) =>
      emit(
        CaptureFrame(
          MirrorFrame(data: Uint8List(bytes), ptsUs: ptsUs, keyframe: keyframe),
        ),
      );

  @override
  Stream<CaptureEvent> get events => _events.stream;

  @override
  Future<CaptureSupport> support() async => supportNow;

  @override
  Future<AudioCaptureSupport> audioSupport() async => soundNow;

  @override
  Future<bool> requestAudioPermission() async {
    soundAsks++;
    if (grantsSound && soundNow == .needsPermission) {
      soundNow = .ready;
    }

    return soundNow == .ready;
  }

  @override
  Future<ConsentResult> requestConsent(ConsentTexts texts, Duration timeout) {
    asked.add(texts);
    final consent = Completer<ConsentResult>();
    _consent = consent;
    return consent.future;
  }

  @override
  Future<void> cancelConsent() async {
    cancels++;
    final consent = _consent;
    if (cancelClosesPrompt && consent != null && !consent.isCompleted) {
      consent.complete(.timedOut);
    }
  }

  @override
  Future<bool> start(CaptureOptions options) async {
    started.add(options);
    return startResult;
  }

  @override
  Future<void> stop() async => stops++;

  @override
  Future<void> requestKeyframe() async => keyframeRequests++;

  @override
  Future<void> setBitrate(int bitrate) async => bitrates.add(bitrate);

  @override
  Future<void> dispose() async => disposed = true;
}

/// A phone's cameras in memory: the test grants Android's permissions and
/// makes the frames.
class FakeCamera implements CameraCapture {
  FakeCamera({
    this.lenses = const [.back, .front],
    this.cameraGranted = true,
    this.microphoneGranted = true,
  });

  List<MirrorLens> lenses;
  bool cameraGranted;
  bool microphoneGranted;

  /// What the owner answers when Android asks for the camera and the
  /// microphone.
  bool grantsCamera = true;
  bool grantsMicrophone = true;

  /// False for a phone that can't start its camera, as from the
  /// background.
  bool starts = true;
  final StreamController<CaptureEvent> _events = .broadcast(sync: true);
  final List<bool> accessAsks = [];
  final List<CameraCaptureOptions> started = [];
  final List<CameraTexts> texts = [];
  final List<MirrorLens> switches = [];
  final List<int> bitrates = [];
  int keyframeRequests = 0;
  int stops = 0;
  bool disposed = false;

  void emit(CaptureEvent event) => _events.add(event);

  /// A config and a first keyframe, as a camera that just opened sends.
  void play({int turn = 0}) {
    emit(
      CaptureConfigured(
        MirrorStreamConfig(
          codec: .h264,
          width: 1280,
          height: 720,
          fps: 30,
          sps: Uint8List.fromList([0x67, 0x42]),
          pps: Uint8List.fromList([0x68, 0xce]),
          turn: turn,
        ),
      ),
    );
    emit(
      CaptureFrame(
        MirrorFrame(
          data: Uint8List.fromList([0, 0, 0, 1, 0x65, 9]),
          ptsUs: 1000,
          keyframe: true,
        ),
      ),
    );
  }

  @override
  Stream<CaptureEvent> get events => _events.stream;

  @override
  Future<CameraSupport> support() async => CameraSupport(
    h264: true,
    lenses: lenses,
    cameraGranted: cameraGranted,
    microphoneGranted: microphoneGranted,
  );

  @override
  Future<CameraSupport> requestAccess({required bool withMicrophone}) {
    accessAsks.add(withMicrophone);
    cameraGranted = cameraGranted || grantsCamera;
    microphoneGranted =
        microphoneGranted || (withMicrophone && grantsMicrophone);
    return support();
  }

  @override
  Future<MirrorLens?> start(
    CameraCaptureOptions options,
    CameraTexts texts,
  ) async {
    if (!starts) {
      return null;
    }

    started.add(options);
    this.texts.add(texts);
    if (lenses.contains(options.lens)) {
      return options.lens;
    }

    return lenses.first;
  }

  @override
  Future<MirrorLens?> setLens(MirrorLens lens) async {
    switches.add(lens);
    return lens;
  }

  @override
  Future<void> stop() async => stops++;

  @override
  Future<void> requestKeyframe() async => keyframeRequests++;

  @override
  Future<void> setBitrate(int bitrate) async => bitrates.add(bitrate);

  @override
  Future<void> dispose() async => disposed = true;
}

/// The words a test phone puts on its camera notice.
CameraTexts cameraTextsFor(String deviceName, {bool withSound = false}) =>
    CameraTexts(
      title: 'Camera on for $deviceName',
      body: switch (withSound) {
        true => 'Sees and hears',
        false => 'Sees',
      },
      stopLabel: 'Stop',
      channelName: 'Camera',
    );

/// A decoder in memory: shows a picture for each frame when told to.
class FakeDecoder implements MirrorDecoder {
  FakeDecoder({
    this.failConfigure = false,
    this.failH264 = false,
    this.missing,
    this.autoShow = true,
    this.keepsUp = false,
  });

  /// Like the Windows and Linux decoders: takes every frame, and keeps up
  /// by itself.
  @override
  final bool keepsUp;

  final bool failConfigure;

  /// Only H.264 can't be decoded; JPEG pictures can.
  final bool failH264;

  /// Thrown by configure, as a computer without any decoder does.
  final DecoderMissing? missing;

  /// Every decoded frame reaches the screen right away.
  final bool autoShow;
  final ValueNotifier<MirrorPicture?> _picture = .new(null);
  final StreamController<DecodedFrame> _decoded = .broadcast(sync: true);
  final StreamController<void> _errors = .broadcast(sync: true);
  final List<MirrorStreamConfig> configs = [];
  final List<MirrorFrame> frames = [];
  Completer<void>? configureGate;
  bool disposed = false;

  /// Where pictures were saved, and whether saving works.
  final List<String> saved = [];
  bool canSave = true;

  /// What a save writes to the file, when the test reads it back.
  List<int>? png;

  @override
  Future<bool> savePicture(String path) async {
    if (!canSave || _picture.value == null) {
      return false;
    }

    saved.add(path);
    if (png case final bytes?) {
      await File(path).writeAsBytes(bytes);
    }

    return true;
  }

  void show(MirrorFrame frame) {
    final config = configs.last;
    _picture.value = TexturePicture(
      textureId: 7,
      width: config.width,
      height: config.height,
    );
    _decoded.add(
      DecodedFrame(
        ptsUs: frame.ptsUs,
        width: config.width,
        height: config.height,
      ),
    );
  }

  void fail() => _errors.add(null);

  @override
  ValueListenable<MirrorPicture?> get picture => _picture;

  @override
  Stream<DecodedFrame> get decoded => _decoded.stream;

  @override
  Stream<void> get errors => _errors.stream;

  final StreamController<void> _gaveUp = .broadcast(sync: true);

  @override
  Stream<void> get gaveUp => _gaveUp.stream;

  /// Every decoder broke on the stream, as Windows and Linux report it.
  void giveUp() => _gaveUp.add(null);

  @override
  Future<void> configure(MirrorStreamConfig config) async {
    await configureGate?.future;
    if (missing case final missing?) {
      throw missing;
    }

    if (failConfigure || (failH264 && config.codec == .h264)) {
      throw StateError('cannot decode');
    }

    configs.add(config);
  }

  @override
  void decode(MirrorFrame frame) {
    frames.add(frame);
    if (autoShow) {
      show(frame);
    }
  }

  @override
  Future<void> dispose() async => disposed = true;
}

/// The app's windows for features, in memory: remembers what was opened
/// and every shape it was given.
class FakeWindows extends ChangeNotifier implements FeatureWindows {
  FakeWindows({this.canOpen = true, this.canKeepOnTop = true});

  @override
  final bool canKeepOnTop;

  /// The Mac says whether it opens windows a moment after start.
  @override
  bool canOpen;

  /// Says it can open windows, then fails to open the next one.
  bool refusesAlongside = false;

  /// The windows opened alongside that fill their screen, where that
  /// can change.
  final Set<String> fullScreenAlongside = {};

  /// Whether full screen can change, as on Windows and Linux.
  bool canFullScreen = false;

  @override
  bool get canOpenAlongside => canOpen;

  @override
  bool? isAlongsideFullScreen(String id) => switch (canFullScreen) {
    true => fullScreenAlongside.contains(id),
    false => null,
  };

  @override
  Future<void> setAlongsideFullScreen(
    String id, {
    required bool fullScreen,
  }) async {
    if (fullScreen) {
      fullScreenAlongside.add(id);
    }

    if (!fullScreen) {
      fullScreenAlongside.remove(id);
    }

    notifyListeners();
  }

  /// The window [id] leaves full screen on its own, as from a Mac's green
  /// button.
  void leaveFullScreen(String id) {
    fullScreenAlongside.remove(id);
    notifyListeners();
  }

  FeatureWindow? window;
  final List<Size> shapes = [];
  int broughtToFront = 0;
  int drags = 0;

  @override
  String? get openId => window?.id;

  @override
  Future<bool> open(FeatureWindow window) async {
    if (!canOpen) {
      return false;
    }

    if (this.window?.id == window.id) {
      broughtToFront++;
      return true;
    }

    // As the host does, the window it replaces closes.
    final replaced = this.window;
    this.window = window;
    replaced?.onClosed?.call();
    shapes.add(window.contentSize);
    notifyListeners();
    return true;
  }

  @override
  Future<void> setContentSize(Size contentSize) async =>
      shapes.add(contentSize);

  @override
  Future<void> bringToFront() async => broughtToFront++;

  /// What a panel on the window gives back; null where there is none.
  List<String>? picked;

  @override
  Future<List<String>?> pickFiles() async => picked;

  @override
  Future<void> startDrag() async => drags++;

  @override
  Future<void> close() async {
    final closed = window;
    if (closed == null) {
      return;
    }

    window = null;
    closed.onClosed?.call();
    notifyListeners();
  }

  bool fullScreen = false;

  @override
  Future<void> setFullScreen(bool fullScreen) async =>
      this.fullScreen = fullScreen;

  @override
  Future<bool> isFullScreen() async => fullScreen;

  /// The windows open next to the others, by id.
  final Map<String, FeatureWindow> alongside = {};

  @override
  Future<bool> openAlongside(FeatureWindow window) async {
    if (!canOpen || refusesAlongside) {
      return false;
    }

    if (alongside.containsKey(window.id)) {
      broughtToFront++;
      return true;
    }

    alongside[window.id] = window;
    notifyListeners();
    return true;
  }

  @override
  bool isOpenAlongside(String id) => alongside.containsKey(id);

  @override
  Future<void> bringAlongsideToFront(String id) async => broughtToFront++;

  @override
  Future<void> startAlongsideDrag(String id) async => drags++;

  /// The windows kept above other apps' windows.
  final Set<String> onTop = {};

  @override
  Future<void> setAlongsideOnTop(String id, {required bool onTop}) async {
    if (onTop) {
      this.onTop.add(id);
      return;
    }

    this.onTop.remove(id);
  }

  @override
  Future<void> closeAlongside(String id) async {
    final closed = alongside.remove(id);
    if (closed == null) {
      return;
    }

    // As the Mac says a window closed: once.
    closed.onClosed?.call();

    notifyListeners();
  }
}

/// A window that remembers whether it is full screen.
class FakeWindow implements MirrorWindow {
  FakeWindow({this.can = true});

  final bool can;
  bool fullScreen = false;

  @override
  Future<bool> canFullScreen() async => can;

  @override
  Future<bool> isFullScreen() async => fullScreen;

  @override
  Future<void> setFullScreen(bool fullScreen) async =>
      this.fullScreen = fullScreen;
}

/// A connected device: records what was sent, and answers requests with
/// [answer].
class FakeSession implements Session {
  FakeSession(
    this.remoteDeviceId, {
    this.name = 'Pixel',
    this.flags = const [MirroringFeature.shareFlag],
    this.supported = true,
    this.answer,
  });

  @override
  final String remoteDeviceId;
  final String name;
  final List<String> flags;
  final bool supported;

  /// Answers a request, or throws to fail it. Null fails with a timeout.
  FutureOr<GeneratedMessage> Function(GeneratedMessage request)? answer;

  /// Holds every [send] until completed, like a connection that backs up.
  Completer<void>? sendGate;
  final List<GeneratedMessage> sent = [];
  final List<GeneratedMessage> requests = [];
  bool hasClosed = false;

  List<T> sentOf<T>() => [
    for (final message in sent)
      if (message case final T typed) typed,
  ];

  @override
  bool get isClosed => hasClosed;

  @override
  DeviceInfo? get remoteDevice => DeviceInfo(id: remoteDeviceId, name: name);

  @override
  bool supports(String featureId) =>
      supported && featureId == MirroringFeature.featureId;

  @override
  FeatureSupport? remoteFeature(String featureId) {
    if (!supports(featureId)) {
      return null;
    }

    return FeatureSupport(id: featureId, version: 1, flags: flags);
  }

  @override
  Future<void> send(String feature, GeneratedMessage message) async {
    sent.add(message);
    await sendGate?.future;
  }

  @override
  Future<Envelope> request(
    String feature,
    GeneratedMessage message, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    requests.add(message);
    final answer = this.answer;
    if (answer == null) {
      throw TimeoutException('no answer', timeout);
    }

    final reply = await answer(message);
    return Envelope(
      id: Int64(2),
      replyTo: Int64(1),
      feature: feature,
      type: reply.payloadType,
      payload: reply.toPayload(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Just enough of the engine for the feature: settings and sessions.
class FakeHost implements FeatureHost {
  FakeHost(this.identity, this.trustStore, {Map<String, Object?>? settings})
    : settings = MemorySettingsStore(settings);

  static Future<FakeHost> create({Map<String, Object?>? settings}) async =>
      FakeHost(
        await DeviceIdentity.generate(),
        await TrustStore.open(MemorySecretStore()),
        settings: settings,
      );

  @override
  final DeviceIdentity identity;

  @override
  final TrustStore trustStore;

  @override
  final MemorySettingsStore settings;

  @override
  DeviceInfo get localDevice =>
      DeviceInfo(id: identity.deviceId, name: 'This device');

  final StreamController<List<Session>> _sessionChanges = .broadcast(
    sync: true,
  );

  @override
  List<Session> sessions = [];

  /// Connects or drops devices, and tells whoever follows the sessions.
  void setSessions(List<Session> now) {
    sessions = now;
    _sessionChanges.add(now);
  }

  @override
  Session? sessionFor(String deviceId) {
    for (final session in sessions) {
      if (session.remoteDeviceId == deviceId) {
        return session;
      }
    }

    return null;
  }

  @override
  Stream<List<Session>> get sessionChanges => _sessionChanges.stream;

  @override
  Future<void> broadcast(String featureId, GeneratedMessage message) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// [message] as it arrives in an envelope from another device.
Envelope envelopeOf(GeneratedMessage message, {bool expectsReply = false}) =>
    Envelope(
      id: Int64(1),
      feature: MirroringFeature.featureId,
      type: message.payloadType,
      payload: message.toPayload(),
      expectsReply: expectsReply,
    );

/// The words a test phone puts on its notices.
ConsentTexts textsFor(String deviceName, {bool withSound = false}) =>
    ConsentTexts(
      askTitle: '$deviceName wants to see this screen',
      askBody: 'Tap to answer',
      askChannelName: 'Requests',
      sharingTitle: switch (withSound) {
        true => 'Sharing screen and sound with $deviceName',
        false => 'Sharing screen with $deviceName',
      },
      sharingBody: 'Visible there',
      stopLabel: 'Stop',
      sharingChannelName: 'Sharing',
    );

/// Lets queued stream events and futures run.
Future<void> settle() async {
  for (var turn = 0; turn < 5; turn++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// A way to control a device that remembers what it was told, like a
/// cable's, which can also turn the device's own screen off.
class FakeControl implements MirrorControl, DisplayPowerControl {
  FakeControl({
    this.abilities = const {
      ControlAbility.pointer,
      ControlAbility.keys,
      ControlAbility.buttons,
    },
  });

  @override
  final Set<ControlAbility> abilities;
  final List<MirrorPointer> pointers = [];
  final List<MirrorKey> keys = [];
  final List<DeviceButton> pressed = [];
  final List<String> typed = [];
  final List<String> pasted = [];

  /// Every display power asked for: false is off.
  final List<bool> displayPower = [];

  @override
  void pointer(MirrorPointer event) => pointers.add(event);

  @override
  void key(MirrorKey event) => keys.add(event);

  @override
  void press(DeviceButton button) => pressed.add(button);

  @override
  void text(String text) => typed.add(text);

  @override
  void setClipboard(String text, {bool paste = false}) => pasted.add(text);

  @override
  void setDisplayPower({required bool on}) => displayPower.add(on);
}

/// A feed the test drives by hand.
class FakeFeed implements MirrorFeed {
  FakeFeed(this.target, {this.control});

  @override
  final MirrorTarget target;

  @override
  final MirrorControl? control;
  final StreamController<FeedEvent> _events = .new(sync: true);
  int keyframeRequests = 0;
  int stops = 0;

  /// What [stop] waits on, for a route that takes its time to clean up.
  Future<void>? stopping;

  void emit(FeedEvent event) => _events.add(event);

  /// A config and a first keyframe, as a route without a prompt starts.
  void play({int width = 1080, int height = 2400}) {
    emit(
      FeedConfigured(
        MirrorStreamConfig(codec: .h264, width: width, height: height),
      ),
    );
    emit(FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 0, keyframe: true)));
  }

  @override
  Stream<FeedEvent> get events => _events.stream;

  @override
  Future<void> requestKeyframe() async => keyframeRequests++;

  @override
  Future<void> setBitrate(int bitrate) async {}

  @override
  Future<void> stop() async {
    stops++;
    await stopping;
  }
}

/// A phone's sound alone, kept: how often it was handed back.
class FakeSoundFeed extends FakeFeed implements SoundFeed {
  FakeSoundFeed(super.target);

  int handBacks = 0;

  @override
  Future<void> handBack() async {
    handBacks++;
    await stop();
  }
}

/// A route in memory: the test says where it stands and what it finds.
class FakeRoute implements MirrorRoute {
  FakeRoute(this.id, {this.statusNow = const RouteReady(), this.control});

  @override
  final String id;
  RouteStatus statusNow;
  final MirrorControl? control;
  final StreamController<List<MirrorTarget>> _targets = .broadcast(sync: true);
  final List<FakeFeed> feeds = [];
  final List<FeedOptions> options = [];
  List<MirrorTarget> found = const [];
  bool failOpen = false;
  bool disposed = false;

  MirrorTarget target(
    String id,
    String name, {
    String? ferretDeviceId,
    bool wireless = false,
  }) => MirrorTarget(
    routeId: this.id,
    id: id,
    name: name,
    ferretDeviceId: ferretDeviceId,
    wireless: wireless,
  );

  void find(List<MirrorTarget> targets) {
    found = targets;
    _targets.add(targets);
  }

  @override
  Future<RouteStatus> status() async => statusNow;

  /// What it found so far, then each change. It follows the changes from
  /// the moment it is listened to, so a phone found right after is never
  /// missed.
  @override
  Stream<List<MirrorTarget>> get targets => Stream.multi((listener) {
    listener.add(found);
    // A change reaches it at once, as the cable's own list does.
    final changes = _targets.stream.listen(
      listener.addSync,
      onError: listener.addErrorSync,
    );
    listener.onCancel = changes.cancel;
  });

  @override
  Future<MirrorFeed> open(MirrorTarget target, FeedOptions options) async {
    if (failOpen) {
      throw StateError('cannot open');
    }

    this.options.add(options);
    final feed = FakeFeed(target, control: control);
    feeds.add(feed);
    return feed;
  }

  @override
  Future<void> dispose() async => disposed = true;
}

/// A receiver in memory: the test makes devices show up on it.
class FakeReceiver implements MirrorReceiver {
  FakeReceiver(
    this.id, {
    this.statusNow = const RouteReady(),
    this.listensByDefault = true,
  });

  @override
  final String id;
  RouteStatus statusNow;
  final StreamController<MirrorFeed> _incoming = .broadcast(sync: true);
  String? listeningAs;
  ReceiverAllow? _allow;
  bool disposed = false;

  @override
  final bool listensByDefault;

  void receive(MirrorFeed feed) => _incoming.add(feed);

  /// A device asks to be let in, as it would over the network.
  Future<bool> ask(String deviceName) async =>
      await _allow?.call(deviceName) ?? false;

  @override
  Future<RouteStatus> status() async => statusNow;

  @override
  Future<void> start(String name, {ReceiverAllow? allow}) async {
    listeningAs = name;
    _allow = allow;
  }

  @override
  Future<void> stop() async => listeningAs = null;

  @override
  bool get isListening => listeningAs != null;

  @override
  Stream<MirrorFeed> get incoming => _incoming.stream;

  @override
  Future<void> dispose() async => disposed = true;
}

/// A route that can download the tool it misses, like adb's. The test
/// says whether it may, and whether the download works. Given [files], it
/// puts files and apps on what it shows too.
class FakeToolRoute extends FakeRoute
    implements ToolInstaller, DeviceFilesRoute {
  FakeToolRoute(super.id, {super.control});

  DeviceFiles? files;

  @override
  DeviceFiles? filesFor(MirrorTarget target) => files;

  static const String notStarted = 'start it yourself';

  @override
  bool canInstallTool = true;

  @override
  String get toolNotStartedDetail => notStarted;

  Completer<void>? download;
  bool failDownload = false;
  int installs = 0;

  @override
  Future<void> installTool() async {
    installs++;
    if (failDownload) {
      throw StateError('offline');
    }

    if (download case final pending?) {
      await pending.future;
    }

    statusNow = const RouteReady();
  }
}

/// Pairs [deviceId] in [store] and names it [nickname] on this device only.
Future<void> nameHere(
  TrustStore store,
  String deviceId,
  String nickname,
) async {
  await store.save(
    TrustedDevice(
      id: deviceId,
      name: deviceId,
      platform: .PLATFORM_ANDROID,
      formFactor: .FORM_FACTOR_PHONE,
      publicKey: Uint8List(32),
      pairedAt: DateTime(2026, 11),
    ),
  );
  await store.rename(deviceId, nickname);
}

/// A sound output that remembers what it was asked to play.
class FakeAudioSink implements AudioSink {
  final List<MirrorAudioConfig> configs = [];
  final List<MirrorAudioPacket> played = [];
  bool refuse = false;
  bool disposed = false;
  double volume = 1;

  @override
  Future<void> configure(
    MirrorAudioConfig config, {
    bool silent = false,
  }) async {
    if (refuse) {
      throw StateError('no output');
    }

    configs.add(config);
  }

  @override
  void play(MirrorAudioPacket packet) => played.add(packet);

  @override
  void flush() {}

  @override
  void setVolume(double volume) => this.volume = volume;

  @override
  Future<AudioSinkStats> stats() async => const AudioSinkStats();

  @override
  Future<void> dispose() async => disposed = true;
}

/// A Mac's extra display in memory: the test says what is allowed and
/// makes the frames.
class FakeDisplayCapture implements DisplayCapture {
  FakeDisplayCapture({
    this.supportNow = const DisplaySupport(
      canExtend: true,
      screenRecordingGranted: true,
      inputGranted: true,
    ),
    this.grantsScreenRecording = false,
    this.screenNow = const ScreenPanel(
      width: 2560,
      height: 1664,
      scale: 2,
      refreshHz: 60,
    ),
    this.startSucceeds = true,
  });

  DisplaySupport supportNow;
  bool grantsScreenRecording;
  ScreenPanel? screenNow;
  bool startSucceeds;
  final List<DisplayCaptureOptions> started = [];
  final List<MirrorPointer> pointers = [];
  final List<int> bitrates = [];
  int screenRecordingAsks = 0;
  int inputAsks = 0;
  int stops = 0;
  int keyframeRequests = 0;
  int settingsOpened = 0;
  bool disposed = false;
  final StreamController<CaptureEvent> _events = .broadcast(sync: true);

  void emit(CaptureEvent event) => _events.add(event);

  /// The first config and a keyframe, as the encoder sends them.
  void play() {
    emit(
      CaptureConfigured(
        MirrorStreamConfig(
          codec: .h264,
          width: 2560,
          height: 1664,
          fps: 60,
          sps: Uint8List.fromList([0x67, 0x64]),
          pps: Uint8List.fromList([0x68, 0xee]),
        ),
      ),
    );
    emit(
      CaptureFrame(
        MirrorFrame(
          data: Uint8List.fromList([0, 0, 0, 1, 0x65, 1, 2, 3]),
          ptsUs: 1000,
          keyframe: true,
        ),
      ),
    );
  }

  @override
  Stream<CaptureEvent> get events => _events.stream;

  @override
  Future<DisplaySupport> support() async => supportNow;

  @override
  Future<ScreenPanel?> screen() async => screenNow;

  @override
  Future<bool> requestScreenRecording() async {
    screenRecordingAsks++;
    return grantsScreenRecording;
  }

  @override
  Future<bool> requestInput() async {
    inputAsks++;
    return supportNow.inputGranted;
  }

  @override
  Future<void> openScreenRecordingSettings() async => settingsOpened++;

  @override
  Future<bool> start(DisplayCaptureOptions options) async {
    started.add(options);
    return startSucceeds;
  }

  @override
  Future<void> stop() async => stops++;

  @override
  Future<void> requestKeyframe() async => keyframeRequests++;

  @override
  Future<void> setBitrate(int bitrate) async => bitrates.add(bitrate);

  @override
  Future<void> pointer(MirrorPointer event) async => pointers.add(event);

  @override
  Future<void> dispose() async => disposed = true;
}

/// Keys and text that would have been pressed on this computer.
class FakeInjector implements remote.InputInjector {
  final List<remote.InputAction> injected = [];

  @override
  Future<remote.InjectorStatus> status() async =>
      const .ready(remote.InjectorBackend.quartz);

  @override
  Future<remote.InjectorStatus> requestAccess() => status();

  @override
  Future<void> openAccessSettings() async {}

  @override
  Future<void> inject(List<remote.InputAction> actions) async =>
      injected.addAll(actions);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A phone's files and apps over adb, in memory: what was copied and
/// installed, in order. The test says what each app is and how its install
/// goes, and can hold a copy or an install half way.
class FakeDeviceFiles implements DeviceFiles {
  /// What each `.apk` is, by its path.
  final Map<String, AppPackage> apps = {};
  final Set<String> installed = {};
  final Set<String> launchable = {};

  /// How each install goes, by its first file; it works otherwise.
  final Map<String, InstallResult> results = {};

  /// What happened, such as `copy report.pdf` or `install -d notes.apk`.
  final List<String> log = [];
  final List<String> opened = [];

  /// Copies wait here before each step.
  Completer<void>? holdCopy;

  /// Installs wait here once copied.
  Completer<void>? holdInstall;

  /// Reading an app waits here, as a big one takes a while.
  Completer<void>? holdRead;

  /// Opening an app fails, as when the phone refuses.
  bool failOpen = false;

  /// What the phone says it is; another phone at the same address says
  /// something else.
  String? identityNow = 'R58N12345';

  @override
  Future<String?> identity() async => identityNow;

  @override
  Future<AppPackage?> readApp(String path) async {
    if (holdRead case final hold?) {
      await hold.future;
    }

    return apps[path];
  }

  @override
  Future<String> copyToDownloads(
    String path, {
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  }) async {
    await _copy(onProgress, isCancelled);
    log.add('copy ${path.split('/').last}');
    return path.split('/').last;
  }

  @override
  Future<bool> isInstalled(String packageName) async =>
      installed.contains(packageName);

  @override
  Future<InstallResult> install(
    List<String> apks, {
    bool allowDowngrade = false,
    CopyProgress? onProgress,
    bool Function()? isCancelled,
    void Function()? onInstalling,
  }) async {
    await _copy(onProgress, isCancelled);
    onInstalling?.call();
    if (holdInstall case final hold?) {
      await hold.future;
    }

    final names = apks.map((apk) => apk.split('/').last).join(' ');
    log.add(switch (allowDowngrade) {
      true => 'install -d $names',
      false => 'install $names',
    });
    final result = results[apks.first] ?? const InstallResult.installed();
    if (result.succeeded) {
      for (final apk in apks) {
        if (apps[apk] case final app?) {
          installed.add(app.packageName);
        }
      }
    }

    return result;
  }

  @override
  Future<bool> canOpen(String packageName) async =>
      launchable.contains(packageName);

  @override
  Future<void> open(String packageName) async {
    if (failOpen) {
      throw StateError('not opened');
    }

    opened.add(packageName);
  }

  Future<void> _copy(
    CopyProgress? onProgress,
    bool Function()? isCancelled,
  ) async {
    for (final sent in [50, 100]) {
      if (holdCopy case final hold?) {
        await hold.future;
      }

      if (isCancelled?.call() ?? false) {
        throw const CopyCancelled();
      }

      onProgress?.call(sent, 100);
    }
  }
}
