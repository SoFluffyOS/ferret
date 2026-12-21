import 'package:ferret_mirror_scrcpy/src/files/shell_quote.dart';
import 'package:ferret_mirror_scrcpy/src/server/scrcpy_new_display.dart';
import 'package:ferret_mirror_scrcpy/src/server/scrcpy_release.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';

/// How one run of scrcpy's server is started on the device.
class ScrcpyServerOptions {
  const ScrcpyServerOptions({
    required this.scid,
    this.maxSize = 0,
    this.maxFps = 0,
    this.videoBitRate = 0,
    this.audioCodec,
    this.newDisplay,
    this.soundOnly = false,
  });

  /// The device's sound alone, in [codec]: no pictures and no control, so
  /// the only socket is the sound's.
  const ScrcpyServerOptions.forSound(
    MirrorAudioCodec codec, {
    required this.scid,
  }) : maxSize = 0,
       maxFps = 0,
       videoBitRate = 0,
       audioCodec = codec,
       newDisplay = null,
       soundOnly = true;

  /// A display of its own for one app, the size of the window that shows
  /// it: no sound, and the app goes back to the phone's screen when the
  /// display goes.
  factory ScrcpyServerOptions.forApp(
    AppDisplayOptions options, {
    required int scid,
  }) {
    return ScrcpyServerOptions(
      scid: scid,
      maxFps: options.maxFps,
      videoBitRate: options.bitrate,
      newDisplay: ScrcpyNewDisplay(
        width: options.width,
        height: options.height,
        dpi: options.dpi,
      ),
    );
  }

  factory ScrcpyServerOptions.from(FeedOptions options, {required int scid}) {
    return ScrcpyServerOptions(
      scid: scid,
      maxSize: options.maxSize,
      maxFps: options.maxFps,
      videoBitRate: options.bitrate,
      audioCodec: _audioCodecFor(options.audioCodecs),
    );
  }

  /// 31 random bits that name this run's socket on the device, so two runs
  /// on one device don't meet.
  final int scid;

  /// Each 0 leaves the server's own default.
  final int maxSize;
  final int maxFps;
  final int videoBitRate;

  /// How the device's sound is sent, or null for pictures only. While it
  /// is sent, the device itself goes quiet: Android plays it in one place.
  /// Needs Android 11.
  final MirrorAudioCodec? audioCodec;

  /// A new display to show instead of the phone's own screen.
  final ScrcpyNewDisplay? newDisplay;

  /// Whether the server sends the sound only: see [ScrcpyServerOptions.forSound].
  final bool soundOnly;

  bool get audio => audioCodec != null;

  String get scidHex => scid.toRadixString(16).padLeft(8, '0');

  /// The abstract socket the server listens on.
  String get socketName => 'scrcpy_$scidHex';

  /// The name of the display made for an app, in the phone's display list:
  /// nothing but this run's id.
  String get displayName => 'ferret-$scidHex';

  /// What the server writes to the phone's log. For an app's display, only
  /// warnings: at info it would name every app it opens. The display is
  /// found by [displayName] instead.
  String get _logLevel => switch (newDisplay) {
    null => 'info',
    _ => 'warn',
  };

  /// Where the server's file goes on the device. One per run: the server
  /// deletes its own file when it ends.
  String get devicePath => '/data/local/tmp/ferret-scrcpy-server-$scidHex.jar';

  /// What goes after `adb shell`. Every key is one `Options.java` of the
  /// pinned version reads.
  ///
  /// The control socket is always open, because asking for a keyframe goes
  /// through it. The device's clipboard comes back on it whenever it
  /// changes, as in scrcpy's own window. Only what plays on the device is
  /// ever captured, never its microphone.
  /// For the sound alone: the server, in a shell on the phone that
  /// outlives the connection, as scrcpy's own clean-up does. However the
  /// server ends, the shell then pauses what played, so it doesn't carry
  /// on from the phone's speaker, unless [handBackPath] is there.
  List<String> get shellCommand {
    if (!soundOnly) {
      return _serverCommand;
    }

    final server = _serverCommand.join(' ');
    final script = [
      // adb hangs up as it goes: the shell stays for what follows.
      "trap '' HUP",
      server,
      '[ -e $handBackPath ] || cmd media_session dispatch pause >/dev/null 2>&1',
      'rm -f $handBackPath',
    ].join('; ');
    return ['sh', '-c', ShellQuote.quote(script)];
  }

  /// Left there before the sound stops on purpose, for the phone to play
  /// it on: the shell doesn't pause then.
  String get handBackPath => '/data/local/tmp/ferret-sound-$scidHex.handback';

  List<String> get _serverCommand => [
    'CLASSPATH=$devicePath',
    'app_process',
    '/',
    'com.genymobile.scrcpy.Server',
    ScrcpyRelease.version,
    'scid=$scidHex',
    'log_level=$_logLevel',
    'tunnel_forward=true',
    ...switch (soundOnly) {
      true => const ['video=false'],
      false => const ['video_codec=h264'],
    },
    ...switch (audioCodec) {
      null => const ['audio=false'],
      .opus => const ['audio=true', 'audio_codec=opus', 'audio_source=output'],
      .pcm => const ['audio=true', 'audio_codec=raw', 'audio_source=output'],
    },
    ...switch (soundOnly) {
      true => const ['control=false'],
      false => const ['control=true', 'clipboard_autosync=true'],
    },
    if (maxSize > 0) 'max_size=$maxSize',
    if (maxFps > 0) 'max_fps=$maxFps',
    if (videoBitRate > 0) 'video_bit_rate=$videoBitRate',
    ...?newDisplay?.options(name: displayName),
  ];

  /// Lists the apps with a launcher icon, then ends: no sockets.
  List<String> get listAppsCommand => [
    'CLASSPATH=$devicePath',
    'app_process',
    '/',
    'com.genymobile.scrcpy.Server',
    ScrcpyRelease.version,
    'scid=$scidHex',
    'log_level=warn',
    'list_apps=true',
    'video=false',
    'audio=false',
    'control=false',
  ];

  static MirrorAudioCodec? _audioCodecFor(List<MirrorAudioCodec> wanted) {
    if (wanted.isEmpty) {
      return null;
    }

    return wanted.first;
  }
}
