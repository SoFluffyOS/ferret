import 'dart:io';

import 'package:ferret_mirroring/src/decoder/jpeg_mirror_decoder.dart';
import 'package:ferret_mirroring/src/decoder/mirror_picture.dart';
import 'package:ferret_mirroring/src/decoder/native_h264_decoder.dart';
import 'package:ferret_mirroring/src/desktop_messages.g.dart';
import 'package:ferret_mirroring/src/stream/mirror_codec.dart';
import 'package:ferret_mirroring/src/stream/mirror_frame.dart';
import 'package:ferret_mirroring/src/stream/mirror_stream_config.dart';
import 'package:flutter/foundation.dart';

/// Turns a mirrored screen's frames into something to draw.
abstract interface class MirrorDecoder {
  /// The best decoder here: VideoToolbox on macOS, MediaCodec on Android,
  /// Media Foundation on Windows, GStreamer or libavcodec on Linux, JPEG
  /// pictures decoded by Flutter itself everywhere else.
  static MirrorDecoder current() {
    if (Platform.isMacOS) {
      return VideoToolboxDecoder();
    }

    if (Platform.isAndroid) {
      return MediaCodecDecoder();
    }

    if (Platform.isWindows) {
      return MediaFoundationDecoder();
    }

    if (Platform.isLinux) {
      return LinuxH264Decoder();
    }

    return JpegMirrorDecoder();
  }

  /// What [current] can decode on this platform, best first, without
  /// asking the system. Windows and Linux decode H.264 only with the
  /// system's decoders: [h264Decoders] says whether they are there.
  static List<MirrorCodec> get platformCodecs {
    if (Platform.isMacOS || Platform.isAndroid) {
      return const [.h264, .jpeg];
    }

    return const [.jpeg];
  }

  /// The H.264 decoder this device would use, such as
  /// `gstreamer 1.28.2 (vah264dec, avdec_h264)`. Empty when there is none.
  /// Windows and Linux look until they find one and load nothing more, so
  /// it is worth asking only when a screen is about to show.
  static Future<List<String>> h264Decoders({DecoderSupportHostApi? api}) async {
    if (Platform.isMacOS) {
      return const ['VideoToolbox'];
    }

    if (Platform.isAndroid) {
      return const ['MediaCodec'];
    }

    if (!Platform.isWindows && !Platform.isLinux) {
      return const [];
    }

    try {
      final support = await (api ?? DecoderSupportHostApi()).support();
      return support.decoders;
    } on Object {
      return const [];
    }
  }

  /// What [current] decodes with [h264Decoders] on this device, best
  /// first: JPEG pictures always work.
  static List<MirrorCodec> codecsWith(List<String> h264Decoders) =>
      switch (h264Decoders.isEmpty) {
        true => const [.jpeg],
        false => const [.h264, .jpeg],
      };

  /// The picture to draw, or null before the first frame.
  ValueListenable<MirrorPicture?> get picture;

  /// Whether this decoder keeps up by itself: it takes every frame, and
  /// when it falls behind it skips showing pictures rather than holding
  /// frames without end. Whoever feeds it then never drops frames for it,
  /// which would cost a keyframe some feeds can't send again.
  bool get keepsUp;

  /// One event per frame that reached [picture].
  Stream<DecodedFrame> get decoded;

  /// A frame couldn't be decoded: the next one must be a keyframe.
  Stream<void> get errors;

  /// The decoder can't decode this stream any more, not even from a
  /// keyframe, until it is set up again: every decoder it had broke.
  Stream<void> get gaveUp;

  /// Sets up for [config]. Throws when the stream can't be decoded here:
  /// a `DecoderMissing` when this computer has no decoder for it at all.
  Future<void> configure(MirrorStreamConfig config);

  void decode(MirrorFrame frame);

  /// Saves the picture shown right now as a PNG file at [path]. False
  /// when there is none yet or the file couldn't be written.
  Future<bool> savePicture(String path);

  Future<void> dispose();
}
