import 'package:pigeon/pigeon.dart';

// Regenerate with `dart run pigeon --input pigeon/desktop_messages.dart`
// from the package folder (or `flutter pub run pigeon …`).
//
// The decoder of messages.dart, for Windows and Linux: MirrorDecoderHostApi
// and MirrorDecoderFlutterApi are repeated here word for word, so they use
// the same channels, while the C++ and GObject code is made from this file
// only. (Pigeon's GObject output of the whole messages.dart doesn't
// compile: a parameter named `codec` there clashes with its own.) Change
// both files together. The Dart side talks to all platforms through
// messages.dart; from this file it uses only DecoderSupportHostApi.
@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'ferret_mirroring',
    dartOut: 'lib/src/desktop_messages.g.dart',
    cppHeaderOut: 'windows/messages.g.h',
    cppSourceOut: 'windows/messages.g.cpp',
    cppOptions: CppOptions(namespace: 'ferret_mirroring'),
    gobjectHeaderOut: 'linux/messages.g.h',
    gobjectSourceOut: 'linux/messages.g.cc',
  ),
)
/// Decodes H.264 into a Flutter texture: Media Foundation on Windows,
/// GStreamer or libavcodec on Linux.
@HostApi()
abstract class MirrorDecoderHostApi {
  /// Registers a new texture with its own decoder and returns its id.
  int create();

  /// Sets up [textureId]'s decoder for these parameter sets (NAL units
  /// without start codes). Throws when the decoder refuses them, with the code
  /// `decoder_missing` when this computer has no H.264 decoder at all.
  /// Asynchronous here, where messages.dart has it synchronous: opening a
  /// decoder may take a while, and the channel is the same either way.
  @async
  void configure(int textureId, Uint8List sps, Uint8List pps);

  /// Decodes one Annex-B access unit onto [textureId]. Results arrive
  /// through [MirrorDecoderFlutterApi].
  void decode(int textureId, Uint8List data, int ptsUs, bool keyframe);

  /// Lets go of [textureId] and its decoder.
  void dispose(int textureId);

  /// Saves the picture that is on [textureId] right now as a PNG file at
  /// [path], making its folder when it isn't there. False when there is no
  /// picture yet or the file couldn't be written.
  @async
  bool savePicture(int textureId, String path);

  /// Whether the window showing Flutter can go full screen.
  bool canFullScreen();

  bool isFullScreen();

  void setFullScreen(bool fullScreen);
}

@FlutterApi()
abstract class MirrorDecoderFlutterApi {
  /// A picture reached [textureId].
  void onDecoded(int textureId, int ptsUs, int width, int height);

  /// A frame couldn't be decoded onto [textureId]; the next one must be a
  /// keyframe.
  void onDecodeError(int textureId, int status);

  /// Android: [textureId]'s buffers are [bufferWidth] × [bufferHeight] and
  /// only the part from ([cropLeft], [cropTop]) the size [onDecoded] gives
  /// is the picture. Sent before the first picture of a new size, only
  /// where Flutter doesn't cut the buffers itself.
  void onBufferSize(
    int textureId,
    int bufferWidth,
    int bufferHeight,
    int cropLeft,
    int cropTop,
  );
}

/// The H.264 decoders this computer has, in the order they are tried.
class NativeDecoderSupport {
  NativeDecoderSupport({required this.decoders});

  /// The best one that would work here, such as
  /// `gstreamer 1.28.2 (vah264dec, avdec_h264)` or
  /// `libavcodec.so.62 (h264)`. Empty when there is none. Only the first
  /// found is listed: looking for the others loads their libraries too.
  List<String> decoders;
}

/// Which decoders [MirrorDecoderHostApi] can use here. Their libraries are
/// the system's, loaded while Ferret runs, so this is only known then.
@HostApi()
abstract class DecoderSupportHostApi {
  @async
  NativeDecoderSupport support();
}
