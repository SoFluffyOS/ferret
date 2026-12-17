import 'dart:io';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers [configure] the way the Windows and Linux plugins do.
class DesktopDecoderApi implements MirrorDecoderHostApi {
  DesktopDecoderApi({this.configureError});

  final PlatformException? configureError;
  final List<String> calls = [];

  @override
  Future<int> create() async {
    calls.add('create');
    return 4;
  }

  @override
  Future<void> configure(int textureId, Uint8List sps, Uint8List pps) async {
    calls.add('configure');
    if (configureError case final error?) {
      throw error;
    }
  }

  @override
  Future<void> dispose(int textureId) async => calls.add('dispose');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeSupportApi implements DecoderSupportHostApi {
  FakeSupportApi(this.decoders);

  final List<String>? decoders;

  @override
  Future<NativeDecoderSupport> support() async {
    final decoders = this.decoders;
    if (decoders == null) {
      throw PlatformException(code: 'channel-error');
    }

    return NativeDecoderSupport(decoders: decoders);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _h264 = MirrorStreamConfig(
  codec: .h264,
  width: 1170,
  height: 2532,
  sps: Uint8List.fromList([0x67, 1, 2]),
  pps: Uint8List.fromList([0x68, 3]),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('which codecs a computer offers', () {
    test('H.264 first when the system has a decoder for it', () {
      expect(
        MirrorDecoder.codecsWith(['gstreamer 1.28.2 (vah264dec, avdec_h264)']),
        [MirrorCodec.h264, MirrorCodec.jpeg],
      );
    });

    test('JPEG pictures only when it has none', () {
      expect(MirrorDecoder.codecsWith(const []), [MirrorCodec.jpeg]);
    });
  });

  group('the decoders a Windows or Linux computer has', () {
    final desktop = Platform.isWindows || Platform.isLinux;

    test('are what the plugin found, best first', () async {
      final decoders = await MirrorDecoder.h264Decoders(
        api: FakeSupportApi(['gstreamer (vah264dec)', 'libavcodec.so.62']),
      );

      expect(decoders, ['gstreamer (vah264dec)', 'libavcodec.so.62']);
    }, skip: !desktop);

    test('are none when the plugin can\'t be asked', () async {
      final decoders = await MirrorDecoder.h264Decoders(
        api: FakeSupportApi(null),
      );

      expect(decoders, isEmpty);
    }, skip: !desktop);
  });

  group('a computer without an H.264 decoder', () {
    test('says what to install, not just that it failed', () async {
      final api = DesktopDecoderApi(
        configureError: PlatformException(
          code: NativeH264Decoder.decoderMissingCode,
          message: 'No H.264 decoder on this computer',
        ),
      );
      final decoder = LinuxH264Decoder(
        api: api,
        missing: () => const DecoderMissing(package: 'gstreamer1.0-libav'),
      );

      await expectLater(
        decoder.configure(_h264),
        throwsA(
          isA<DecoderMissing>().having(
            (missing) => missing.package,
            'package',
            'gstreamer1.0-libav',
          ),
        ),
      );
      await decoder.dispose();
      expect(api.calls, ['create', 'configure', 'dispose']);
    });

    test('other refusals stay what they were', () async {
      final decoder = MediaFoundationDecoder(
        api: DesktopDecoderApi(
          configureError: PlatformException(code: 'decoder_refused'),
        ),
        missing: DecoderMissing.new,
      );

      await expectLater(
        decoder.configure(_h264),
        throwsA(
          isA<PlatformException>().having(
            (error) => error.code,
            'code',
            'decoder_refused',
          ),
        ),
      );
      await decoder.dispose();
    });

    test('every decoder breaking is giving up, not a lost frame', () async {
      final decoder = LinuxH264Decoder(
        api: DesktopDecoderApi(),
        missing: DecoderMissing.new,
      );
      var errors = 0;
      var gaveUp = 0;
      decoder.errors.listen((_) => errors++);
      decoder.gaveUp.listen((_) => gaveUp++);

      decoder
        ..onDecodeError(1)
        ..onDecodeError(NativeH264Decoder.noDecoderLeftStatus);
      await pumpEventQueue();

      expect(errors, 1);
      expect(gaveUp, 1);
      await decoder.dispose();
    });

    test('on Windows points at the Media Feature Pack', () {
      const missing = DecoderMissing();

      expect(missing.package, isNull);
      expect('$missing', contains('Media Feature Pack'));
    });
  });

  group('the package to install on Linux', () {
    String packageFor(String osRelease) =>
        DecoderMissing.linuxPackage(osRelease);

    test('follows the distribution and the ones it is like', () {
      expect(
        packageFor('NAME="Ubuntu"\nID=ubuntu\nID_LIKE=debian\n'),
        'gstreamer1.0-libav',
      );
      expect(
        packageFor('ID=linuxmint\nID_LIKE="ubuntu debian"\n'),
        'gstreamer1.0-libav',
      );
      expect(packageFor('ID=fedora\n'), 'gstreamer1-plugin-openh264');
      expect(
        packageFor('ID="rocky"\nID_LIKE="rhel centos fedora"\n'),
        'gstreamer1-plugin-openh264',
      );
      expect(packageFor('ID=manjaro\nID_LIKE=arch\n'), 'gst-libav');
      expect(
        packageFor('ID="opensuse-tumbleweed"\nID_LIKE="opensuse suse"\n'),
        'gstreamer-plugins-libav',
      );
    });

    test('is GStreamer\'s libav plugin where the distribution is unknown', () {
      expect(packageFor(''), 'gst-libav');
      expect(packageFor('ID=nixos\n'), 'gst-libav');
    });

    test('is the runtime\'s codecs inside a Flatpak', () {
      expect(
        DecoderMissing.linuxPackage(
          'ID=org.freedesktop.platform\n',
          flatpak: true,
        ),
        'org.freedesktop.Platform.codecs-extra',
      );
    });
  });
}
