import 'dart:typed_data';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeDecoderApi implements MirrorDecoderHostApi {
  final List<String> calls = [];
  bool refuseConfig = false;
  bool fullScreen = false;

  int _nextTexture = 11;

  /// Every call goes to one texture, so the call names it when there is
  /// more than the first.
  String _on(int textureId) => textureId == 11 ? '' : ' @$textureId';

  @override
  Future<int> create() async {
    calls.add('create');
    return _nextTexture++;
  }

  @override
  Future<void> configure(int textureId, Uint8List sps, Uint8List pps) async {
    if (refuseConfig) {
      throw StateError('bad_config');
    }

    calls.add('configure ${sps.length} ${pps.length}${_on(textureId)}');
  }

  @override
  Future<void> decode(
    int textureId,
    Uint8List data,
    int ptsUs,
    bool keyframe,
  ) async {
    calls.add('decode $ptsUs $keyframe${_on(textureId)}');
  }

  @override
  Future<void> dispose(int textureId) async =>
      calls.add('dispose${_on(textureId)}');

  @override
  Future<bool> savePicture(int textureId, String path) async {
    calls.add('savePicture $path${_on(textureId)}');
    return true;
  }

  @override
  Future<bool> canFullScreen() async => true;

  @override
  Future<bool> isFullScreen() async => fullScreen;

  @override
  Future<void> setFullScreen(bool fullScreen) async =>
      this.fullScreen = fullScreen;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

MirrorStreamConfig h264({int width = 1080, int height = 2400}) =>
    MirrorStreamConfig(
      codec: .h264,
      width: width,
      height: height,
      sps: Uint8List.fromList([0x67, 1, 2]),
      pps: Uint8List.fromList([0x68, 3]),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeDecoderApi api;
  late VideoToolboxDecoder decoder;

  setUp(() {
    api = FakeDecoderApi();
    decoder = VideoToolboxDecoder(api: api);
  });

  tearDown(() => decoder.dispose());

  test('an H.264 stream creates one texture and hands over the parameter '
      'sets', () async {
    await decoder.configure(h264());
    await decoder.configure(h264(width: 2400, height: 1080));

    expect(api.calls, ['create', 'configure 3 2', 'configure 3 2']);
  });

  test('saving the picture reads it back from the texture, and there is '
      'nothing to save before a stream is set up', () async {
    expect(await decoder.savePicture('/tmp/early.png'), isFalse);

    await decoder.configure(h264());

    expect(await decoder.savePicture('/tmp/pixel.png'), isTrue);
    expect(api.calls.last, 'savePicture /tmp/pixel.png');
  });

  test('the picture is the texture once a frame was decoded, at the decoded '
      'size', () async {
    await decoder.configure(h264());
    final shown = <DecodedFrame>[];
    decoder.decoded.listen(shown.add);
    expect(decoder.picture.value, isNull);

    decoder.decode(
      MirrorFrame(data: Uint8List(4), ptsUs: 1000, keyframe: true),
    );
    decoder.onDecoded(1000, 1080, 2400);
    await pumpEventQueue();

    expect(api.calls.last, 'decode 1000 true');
    final picture = decoder.picture.value;
    expect(picture, isA<TexturePicture>());
    expect((picture as TexturePicture).textureId, 11);
    expect((picture.width, picture.height), (1080, 2400));
    expect(shown.single.ptsUs, 1000);

    decoder.onDecoded(2000, 2400, 1080);
    expect(decoder.picture.value?.width, 2400);
  });

  test('a stream without parameter sets, or one VideoToolbox refuses, '
      'throws', () async {
    await expectLater(
      decoder.configure(
        const MirrorStreamConfig(codec: .h264, width: 8, height: 8),
      ),
      throwsArgumentError,
    );

    api.refuseConfig = true;
    await expectLater(decoder.configure(h264()), throwsStateError);
  });

  test('a decoding error is reported', () async {
    await decoder.configure(h264());
    var errors = 0;
    decoder.errors.listen((_) => errors++);

    decoder.onDecodeError(-12909);
    await pumpEventQueue();

    expect(errors, 1);
  });

  test('a JPEG stream never touches the native decoder', () async {
    await decoder.configure(
      const MirrorStreamConfig(codec: .jpeg, width: 4, height: 2),
    );

    expect(api.calls, isEmpty);
  });

  test('dispose lets go of the texture', () async {
    await decoder.configure(h264());

    await decoder.dispose();

    expect(api.calls.last, 'dispose');
  });

  test('two decoders at once each get a texture of their own, and the '
      'platform\'s news about one texture reaches only its decoder', () async {
    final second = VideoToolboxDecoder(api: api);
    addTearDown(second.dispose);
    await decoder.configure(h264());
    await second.configure(h264(width: 1280, height: 720));

    decoder.decode(MirrorFrame(data: Uint8List(4), ptsUs: 1, keyframe: true));
    second.decode(MirrorFrame(data: Uint8List(4), ptsUs: 2, keyframe: true));
    expect(api.calls, [
      'create',
      'configure 3 2',
      'create',
      'configure 3 2 @12',
      'decode 1 true',
      'decode 2 true @12',
    ]);

    final firstShown = <DecodedFrame>[];
    final secondShown = <DecodedFrame>[];
    decoder.decoded.listen(firstShown.add);
    second.decoded.listen(secondShown.add);
    var firstErrors = 0;
    var secondErrors = 0;
    decoder.errors.listen((_) => firstErrors++);
    second.errors.listen((_) => secondErrors++);

    // As the platform calls back over its channel.
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          'dev.flutter.pigeon.ferret_mirroring.MirrorDecoderFlutterApi'
          '.onDecoded',
          MirrorDecoderFlutterApi.pigeonChannelCodec.encodeMessage([
            12,
            2,
            1280,
            720,
          ]),
          (_) {},
        );
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          'dev.flutter.pigeon.ferret_mirroring.MirrorDecoderFlutterApi'
          '.onDecodeError',
          MirrorDecoderFlutterApi.pigeonChannelCodec.encodeMessage([12, -1]),
          (_) {},
        );
    await pumpEventQueue();

    expect(decoder.picture.value, isNull);
    expect(firstShown, isEmpty);
    final picture = second.picture.value! as TexturePicture;
    expect((picture.textureId, picture.width), (12, 1280));
    expect(secondShown.single.ptsUs, 2);
    expect(secondErrors, 1);
    expect(firstErrors, 0);

    await second.dispose();
    expect(api.calls.last, 'dispose @12');
    decoder.decode(MirrorFrame(data: Uint8List(4), ptsUs: 3, keyframe: false));
    expect(api.calls.last, 'decode 3 false');

    // The first decoder still hears about its own texture.
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          'dev.flutter.pigeon.ferret_mirroring.MirrorDecoderFlutterApi'
          '.onDecoded',
          MirrorDecoderFlutterApi.pigeonChannelCodec.encodeMessage([
            11,
            3,
            1080,
            2400,
          ]),
          (_) {},
        );
    await pumpEventQueue();

    expect((decoder.picture.value! as TexturePicture).textureId, 11);
    expect(firstShown.single.ptsUs, 3);
  });

  test('the window goes full screen through the plugin', () async {
    final window = MacMirrorWindow(api: api);

    expect(await window.canFullScreen(), isTrue);
    await window.setFullScreen(true);

    expect(await window.isFullScreen(), isTrue);
    expect(await const FixedMirrorWindow().canFullScreen(), isFalse);
  });

  test('a picture in bigger buffers is cut to its own size', () async {
    final android = MediaCodecDecoder(api: api);
    addTearDown(android.dispose);
    await android.configure(h264());
    android
      ..onBufferSize(1088, 2400, 0, 0)
      ..onDecoded(1000, 1080, 2400);

    final picture = android.picture.value! as TexturePicture;
    expect(picture.width, 1080);
    expect(picture.bufferWidth, 1088);
    expect(picture.isCropped, isTrue);

    android.onDecoded(2000, 1080, 2400);
    expect(identical(android.picture.value, picture), isTrue);
  });

  test('a new stream forgets the old buffers', () async {
    decoder
      ..onBufferSize(1088, 2400, 0, 0)
      ..onDecoded(1000, 1080, 2400);
    await decoder.configure(h264(width: 1280, height: 720));
    decoder.onDecoded(2000, 1280, 720);

    final picture = decoder.picture.value! as TexturePicture;
    expect(picture.isCropped, isFalse);
  });

  test('a screen is measured in pixels, sharp from 1.5 pixels per point', () {
    final pixel = DisplayScreen.panelOf(
      physicalSize: const Size(1080, 2400),
      devicePixelRatio: 2.625,
      refreshRate: 90,
    );
    expect(
      (pixel.width, pixel.height, pixel.scale, pixel.refreshHz),
      (1080, 2400, 2, 90),
    );

    final tablet = DisplayScreen.panelOf(
      physicalSize: const Size(1280, 800),
      devicePixelRatio: 1,
      refreshRate: 0,
    );
    expect((tablet.scale, tablet.refreshHz), (1, 60));
  });
}
