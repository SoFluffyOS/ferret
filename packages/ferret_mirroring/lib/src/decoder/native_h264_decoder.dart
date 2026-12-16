import 'dart:async';

import 'package:ferret_mirroring/src/decoder/jpeg_mirror_decoder.dart';
import 'package:ferret_mirroring/src/decoder/mirror_decoder.dart';
import 'package:ferret_mirroring/src/decoder/mirror_picture.dart';
import 'package:ferret_mirroring/src/messages.g.dart';
import 'package:ferret_mirroring/src/stream/mirror_codec.dart';
import 'package:ferret_mirroring/src/stream/mirror_frame.dart';
import 'package:ferret_mirroring/src/stream/mirror_stream_config.dart';
import 'package:flutter/foundation.dart';

/// H.264 decoded by the platform's own (hardware) decoder into a texture
/// Flutter draws without copying pixels: [VideoToolboxDecoder] on macOS,
/// [MediaCodecDecoder] on Android. JPEG streams go to [JpegMirrorDecoder].
class NativeH264Decoder implements MirrorDecoder {
  NativeH264Decoder({MirrorDecoderHostApi? api, JpegMirrorDecoder? jpeg})
    : _api = api ?? MirrorDecoderHostApi(),
      _jpeg = jpeg ?? JpegMirrorDecoder() {
    _NativeDecoders.listen();
    _jpeg.picture.addListener(_onJpegPicture);
    _subscriptions
      ..add(_jpeg.decoded.listen(_decoded.add))
      ..add(_jpeg.errors.listen(_errors.add));
  }

  final MirrorDecoderHostApi _api;
  final JpegMirrorDecoder _jpeg;
  final ValueNotifier<MirrorPicture?> _picture = .new(null);
  final StreamController<DecodedFrame> _decoded = .broadcast();
  final StreamController<void> _errors = .broadcast();
  final List<StreamSubscription<Object?>> _subscriptions = [];

  MirrorCodec _codec = .h264;
  int? _textureId;

  /// The texture being made, so overlapping configures share one.
  Future<int>? _creating;

  /// The texture's buffers and where the picture starts in them, when
  /// the platform said they are bigger than the picture.
  ({int width, int height, int left, int top})? _buffer;
  bool _disposed = false;

  @override
  ValueListenable<MirrorPicture?> get picture => _picture;

  @override
  Stream<DecodedFrame> get decoded => _decoded.stream;

  @override
  Stream<void> get errors => _errors.stream;

  @override
  Future<void> configure(MirrorStreamConfig config) async {
    _codec = config.codec;
    if (config.codec == .jpeg) {
      return _jpeg.configure(config);
    }

    final sps = config.sps;
    final pps = config.pps;
    if (sps == null || pps == null || sps.isEmpty || pps.isEmpty) {
      throw ArgumentError('An H.264 stream needs its parameter sets');
    }

    final textureId = await (_creating ??= _create());
    _buffer = null;
    await _api.configure(textureId, sps, pps);
  }

  @override
  void decode(MirrorFrame frame) {
    if (_disposed) {
      return;
    }

    if (_codec == .jpeg) {
      _jpeg.decode(frame);
      return;
    }

    final textureId = _textureId;
    if (textureId == null) {
      return;
    }

    unawaited(
      _api
          .decode(textureId, frame.data, frame.ptsUs, frame.keyframe)
          .catchError((Object _) => _reportError()),
    );
  }

  @override
  Future<bool> savePicture(String path) async {
    if (_codec == .jpeg) {
      return _jpeg.savePicture(path);
    }

    final textureId = _textureId;
    if (_disposed || textureId == null) {
      return false;
    }

    try {
      return await _api.savePicture(textureId, path);
    } on Object {
      return false;
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) {
      return;
    }

    _disposed = true;
    _jpeg.picture.removeListener(_onJpegPicture);
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    _picture.value = null;
    await _jpeg.dispose();
    final textureId = _textureId;
    if (textureId != null) {
      _textureId = null;
      _NativeDecoders.byTexture.remove(textureId);
      await _api.dispose(textureId).catchError((Object _) {});
    }

    _picture.dispose();
    await _decoded.close();
    await _errors.close();
  }

  /// A picture reached this decoder's texture.
  @visibleForTesting
  void onDecoded(int ptsUs, int width, int height) {
    final textureId = _textureId;
    if (_disposed || textureId == null || _codec != .h264) {
      return;
    }

    final buffer = _buffer;
    final picture = TexturePicture(
      textureId: textureId,
      width: width,
      height: height,
      bufferWidth: buffer?.width,
      bufferHeight: buffer?.height,
      cropLeft: buffer?.left ?? 0,
      cropTop: buffer?.top ?? 0,
    );
    if (_picture.value != picture) {
      _picture.value = picture;
    }

    _decoded.add(DecodedFrame(ptsUs: ptsUs, width: width, height: height));
  }

  /// A frame couldn't be decoded; the next one must be a keyframe.
  @visibleForTesting
  void onDecodeError(int status) => _reportError();

  /// The texture's buffers are bigger than the picture, see
  /// [MirrorDecoderFlutterApi.onBufferSize].
  @visibleForTesting
  void onBufferSize(
    int bufferWidth,
    int bufferHeight,
    int cropLeft,
    int cropTop,
  ) {
    _buffer = (
      width: bufferWidth,
      height: bufferHeight,
      left: cropLeft,
      top: cropTop,
    );
  }

  Future<int> _create() async {
    final int textureId;
    try {
      textureId = await _api.create();
    } on Object {
      // The next configure tries again.
      _creating = null;
      rethrow;
    }

    _textureId = textureId;
    _NativeDecoders.byTexture[textureId] = this;
    if (_disposed) {
      _NativeDecoders.byTexture.remove(textureId);
      _textureId = null;
      await _api.dispose(textureId).catchError((Object _) {});
      throw StateError('The decoder was disposed while its texture was made');
    }

    return textureId;
  }

  void _onJpegPicture() {
    if (_disposed || _codec != .jpeg) {
      return;
    }

    _picture.value = _jpeg.picture.value;
  }

  void _reportError() {
    if (!_disposed) {
      _errors.add(null);
    }
  }
}

/// Hands what the platform says about each texture to the decoder that
/// owns it: every window plays its own feed.
class _NativeDecoders implements MirrorDecoderFlutterApi {
  _NativeDecoders._();

  static final Map<int, NativeH264Decoder> byTexture = {};
  static bool _listening = false;

  static void listen() {
    if (_listening) {
      return;
    }

    _listening = true;
    MirrorDecoderFlutterApi.setUp(_NativeDecoders._());
  }

  @override
  void onDecoded(int textureId, int ptsUs, int width, int height) =>
      byTexture[textureId]?.onDecoded(ptsUs, width, height);

  @override
  void onDecodeError(int textureId, int status) =>
      byTexture[textureId]?.onDecodeError(status);

  @override
  void onBufferSize(
    int textureId,
    int bufferWidth,
    int bufferHeight,
    int cropLeft,
    int cropTop,
  ) => byTexture[textureId]?.onBufferSize(
    bufferWidth,
    bufferHeight,
    cropLeft,
    cropTop,
  );
}

/// macOS: H.264 decoded by VideoToolbox (the Mac's hardware decoder).
class VideoToolboxDecoder extends NativeH264Decoder {
  VideoToolboxDecoder({super.api, super.jpeg});
}

/// Android: H.264 decoded by MediaCodec, low latency where the decoder
/// has it, onto a SurfaceProducer texture.
class MediaCodecDecoder extends NativeH264Decoder {
  MediaCodecDecoder({super.api, super.jpeg});
}
