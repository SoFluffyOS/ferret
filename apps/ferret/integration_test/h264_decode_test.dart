// An iPhone's mirrored screen, decoded by this computer's own decoder:
// H.264 from test/fixtures in ferret_mirroring, sent the way an iPhone
// sends it over AirPlay (avcC codec packet, then encrypted length-prefixed
// pictures), through the AirPlay stream parser and the platform decoder
// into a texture. Run it on the computer itself:
//
//   flutter test integration_test/h264_decode_test.dart -d windows
//   flutter test integration_test/h264_decode_test.dart -d linux
//
// FERRET_H264_DECODER picks the decoders tried (`libavcodec`, `none`, …),
// as it does for Ferret itself. Quit Ferret first: a second one hands
// over to the one running and closes, taking the test with it.

import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:ferret_mirror_airplay/ferret_mirror_airplay.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

const _fixtures = '../../packages/ferret_mirroring/test/fixtures';
final _key = Uint8List.fromList(List.generate(16, (index) => index));
final _iv = Uint8List.fromList(List.generate(16, (index) => 0xf0 + index));

/// One fixture as NAL units: the parameter sets, and each picture's units.
class _Clip {
  _Clip(this.sps, this.pps, this.pictures);

  /// Splits an Annex-B file with access unit delimiters.
  factory _Clip.read(String name) {
    final bytes = File('$_fixtures/$name').readAsBytesSync();
    final units = <Uint8List>[];
    var start = -1;
    for (var index = 0; index + 3 <= bytes.length; index++) {
      if (bytes[index] != 0 || bytes[index + 1] != 0 || bytes[index + 2] != 1) {
        continue;
      }

      if (start >= 0) {
        var end = index;
        if (bytes[end - 1] == 0) {
          end--;
        }
        units.add(Uint8List.sublistView(bytes, start, end));
      }
      start = index + 3;
      index += 2;
    }
    units.add(Uint8List.sublistView(bytes, start));

    Uint8List? sps;
    Uint8List? pps;
    final pictures = <List<Uint8List>>[];
    for (final unit in units) {
      switch (unit[0] & 0x1f) {
        case 7:
          sps = unit;
        case 8:
          pps = unit;
        case 9:
          pictures.add([]);
        default:
          pictures.last.add(unit);
      }
    }

    if (sps == null || pps == null) {
      throw StateError('$name has no parameter sets');
    }

    return _Clip(sps, pps, pictures);
  }

  final Uint8List sps;
  final Uint8List pps;
  final List<List<Uint8List>> pictures;
}

/// What an iPhone sends for [clip]: the codec packet, then one encrypted
/// video packet per picture.
List<MirrorPacket> _airPlayPackets(
  _Clip clip,
  AesCtrStream phone, {
  required int width,
  required int height,
  required int firstPicture,
}) {
  final avcc = [
    1, 0x64, 0x00, 0x1f, 0xff, 0xe1, //
    clip.sps.length >> 8, clip.sps.length & 0xff, ...clip.sps,
    1, clip.pps.length >> 8, clip.pps.length & 0xff, ...clip.pps,
  ];
  final reader = MirrorPacketReader();
  return [
    ...reader.add(
      _packet(type: 1, payload: avcc, width: width, height: height),
    ),
    for (final (index, picture) in clip.pictures.indexed)
      ...reader.add(
        _packet(
          type: 0,
          payload: phone.process(_lengthPrefixed(picture)),
          timestamp: (firstPicture + index) << 32,
        ),
      ),
  ];
}

Uint8List _packet({
  required int type,
  required List<int> payload,
  int timestamp = 0,
  int width = 0,
  int height = 0,
}) {
  final header = ByteData(128)
    ..setUint32(0, payload.length, Endian.little)
    ..setUint8(4, type)
    ..setUint64(8, timestamp, Endian.little)
    ..setFloat32(40, width.toDouble(), Endian.little)
    ..setFloat32(44, height.toDouble(), Endian.little)
    ..setFloat32(56, width.toDouble(), Endian.little)
    ..setFloat32(60, height.toDouble(), Endian.little);
  return Uint8List.fromList([...header.buffer.asUint8List(), ...payload]);
}

Uint8List _lengthPrefixed(List<Uint8List> units) => Uint8List.fromList([
  for (final unit in units) ...[
    unit.length >> 24 & 0xff,
    unit.length >> 16 & 0xff,
    unit.length >> 8 & 0xff,
    unit.length & 0xff,
    ...unit,
  ],
]);

/// Plays [packets] into [decoder] as the viewer does, as fast as they
/// come, and waits until the last picture is shown. Pictures with newer
/// ones behind them may be skipped: the last one never is.
Future<void> _play(
  MirrorDecoder decoder,
  MirrorStreamDecoder stream,
  List<MirrorPacket> packets,
) async {
  int? lastPts;
  int? shownPts;
  final lastShown = Completer<void>();
  final subscription = decoder.decoded.listen((frame) {
    shownPts = frame.ptsUs;
    if (frame.ptsUs == lastPts && !lastShown.isCompleted) {
      lastShown.complete();
    }
  });

  for (final packet in packets) {
    for (final event in stream.add(packet)) {
      switch (event) {
        case FeedConfigured(:final config):
          await decoder.configure(config);
        case FeedFrame(:final frame):
          lastPts = frame.ptsUs;
          decoder.decode(frame);
        default:
          break;
      }
    }
  }

  if (shownPts == lastPts && !lastShown.isCompleted) {
    lastShown.complete();
  }
  await lastShown.future.timeout(const Duration(seconds: 20));
  await subscription.cancel();
}

/// The saved picture's pixel at the middle of each quarter, as RGB.
Future<List<List<int>>> _quarters(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final pixels = await image.toByteData(format: .rawRgba);
  if (pixels == null) {
    throw StateError('no pixels');
  }

  List<int> at(int x, int y) {
    final offset = (y * image.width + x) * 4;
    return [
      pixels.getUint8(offset),
      pixels.getUint8(offset + 1),
      pixels.getUint8(offset + 2),
    ];
  }

  final width = image.width;
  final height = image.height;
  return [
    at(width ~/ 4, height ~/ 4),
    at(width * 3 ~/ 4, height ~/ 4),
    at(width ~/ 4, height * 3 ~/ 4),
    at(width * 3 ~/ 4, height * 3 ~/ 4),
  ];
}

Matcher _near(List<int> expected) => predicate<List<int>>(
  (actual) => [
    for (var channel = 0; channel < 3; channel++)
      (actual[channel] - expected[channel]).abs() <= 24,
  ].every((close) => close),
  'within 24 of $expected',
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final choice = Platform.environment['FERRET_H264_DECODER'] ?? '';
  final noDecoder = choice == 'none';

  testWidgets('this computer lists its H.264 decoders', (tester) async {
    final decoders = await MirrorDecoder.h264Decoders();
    debugPrint('H.264 decoders: $decoders');

    if (noDecoder) {
      expect(decoders, isEmpty);
      expect(MirrorDecoder.codecsWith(decoders), [MirrorCodec.jpeg]);
      return;
    }

    expect(decoders, isNotEmpty);
    expect(MirrorDecoder.codecsWith(decoders).first, MirrorCodec.h264);
  });

  testWidgets('an iPhone screen over AirPlay shows, and turns', (
    tester,
  ) async {
    final decoder = MirrorDecoder.current();
    final phone = AesCtrStream(_key, _iv);
    final stream = MirrorStreamDecoder(key: _key, iv: _iv);
    final landscape = _Clip.read('quad_320x180.h264');
    final portrait = _Clip.read('quad_180x320.h264');
    final saved = '${Directory.systemTemp.path}/ferret_h264_decode_test.png';
    addTearDown(decoder.dispose);

    if (noDecoder) {
      final packets = _airPlayPackets(
        landscape,
        phone,
        width: 320,
        height: 180,
        firstPicture: 0,
      );
      final config = stream.add(packets.first).single as FeedConfigured;
      await expectLater(
        decoder.configure(config.config),
        throwsA(isA<DecoderMissing>()),
      );
      return;
    }

    await tester.runAsync(() async {
      await _play(
        decoder,
        stream,
        _airPlayPackets(
          landscape,
          phone,
          width: 320,
          height: 180,
          firstPicture: 0,
        ),
      );
    });

    final picture = decoder.picture.value;
    expect(picture, isA<TexturePicture>());
    expect((picture?.width, picture?.height), (320, 180));
    final landscapeSaved = await tester.runAsync(
      () => decoder.savePicture(saved),
    );
    expect(landscapeSaved, isTrue);
    final quarters = await tester.runAsync(() => _quarters(saved));
    expect(quarters?[0], _near([255, 0, 0]));
    expect(quarters?[1], _near([0, 255, 0]));
    expect(quarters?[2], _near([0, 0, 255]));
    expect(quarters?[3], _near([255, 255, 255]));

    await tester.runAsync(() async {
      await _play(
        decoder,
        stream,
        _airPlayPackets(
          portrait,
          phone,
          width: 180,
          height: 320,
          firstPicture: landscape.pictures.length,
        ),
      );
    });

    final turned = decoder.picture.value;
    expect((turned?.width, turned?.height), (180, 320));
    final portraitSaved = await tester.runAsync(
      () => decoder.savePicture(saved),
    );
    expect(portraitSaved, isTrue);
    final turnedQuarters = await tester.runAsync(() => _quarters(saved));
    expect(turnedQuarters?[0], _near([255, 0, 0]));
    expect(turnedQuarters?[3], _near([255, 255, 255]));
  });
}
