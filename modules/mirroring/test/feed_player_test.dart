import 'dart:typed_data';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  test('a decoder that keeps up gets every frame, even one that went quiet, '
      'and only so many are timed', () async {
    final decoder = FakeDecoder(autoShow: false, keepsUp: true);
    final player = FeedPlayer(
      decoder: decoder,
      clock: DateTime.now,
      maxDecoding: 12,
      onShown: () {},
      onKeyframeNeeded: () {},
    );
    await player.configure(
      MirrorStreamConfig(
        codec: .h264,
        width: 1170,
        height: 2532,
        sps: Uint8List.fromList([0x67]),
        pps: Uint8List.fromList([0x68]),
      ),
    );

    for (var index = 0; index < 1000; index++) {
      player.add(
        MirrorFrame(data: Uint8List(1), ptsUs: index, keyframe: index == 0),
      );
    }

    expect(decoder.frames, hasLength(1000));
    expect(player.timedFrames, FeedPlayer.maxTimed);

    // Showing a picture lets go of the ones before it, as always.
    decoder.show(decoder.frames.last);
    expect(player.timedFrames, 0);
    await player.close();
  });
}
