import 'dart:async';
import 'dart:typed_data';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

/// Answers each configure when the test says, with a refusal or a yes.
class SlowSetupDecoder extends FakeDecoder {
  final List<Completer<void>> answers = [];

  @override
  Future<void> configure(MirrorStreamConfig config) {
    final answer = Completer<void>();
    answers.add(answer);
    return answer.future;
  }
}

MirrorStreamConfig _config(int width) => MirrorStreamConfig(
  codec: .h264,
  width: width,
  height: 2532,
  sps: Uint8List.fromList([0x67]),
  pps: Uint8List.fromList([0x68]),
);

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

  test('a refusal for a config a newer one replaced changes nothing', () async {
    final decoder = SlowSetupDecoder();
    final player = FeedPlayer(
      decoder: decoder,
      clock: DateTime.now,
      maxDecoding: 12,
      onShown: () {},
      onKeyframeNeeded: () {},
    );

    final first = player.configure(_config(1170));
    final second = player.configure(_config(2532));
    decoder.answers.first.completeError(StateError('refused'));
    decoder.answers.last.complete();

    expect(await first, ConfigureResult.superseded);
    expect(await second, ConfigureResult.ready);
    await player.close();
  });

  test('a missing decoder for a config a newer one replaced changes '
      'nothing', () async {
    final decoder = SlowSetupDecoder();
    final player = FeedPlayer(
      decoder: decoder,
      clock: DateTime.now,
      maxDecoding: 12,
      onShown: () {},
      onKeyframeNeeded: () {},
    );

    final first = player.configure(_config(1170));
    final second = player.configure(_config(2532));
    decoder.answers.first.completeError(const DecoderMissing());
    decoder.answers.last.complete();

    expect(await first, ConfigureResult.superseded);
    expect(player.missing, isNull);
    expect(await second, ConfigureResult.ready);
    await player.close();
  });

  test(
    'giving up on a config a newer one is replacing changes nothing',
    () async {
      final decoder = SlowSetupDecoder();
      var gaveUp = 0;
      final player = FeedPlayer(
        decoder: decoder,
        clock: DateTime.now,
        maxDecoding: 12,
        onShown: () {},
        onKeyframeNeeded: () {},
        onGaveUp: () => gaveUp++,
      );
      final first = player.configure(_config(1170));
      decoder.answers.first.complete();
      await first;

      // The phone turned; the old stream's last frames break every decoder
      // while the new config is set up.
      final second = player.configure(_config(2532));
      decoder.giveUp();
      expect(gaveUp, 0);

      // Once it is set up, giving up counts again.
      decoder.answers.last.complete();
      await second;
      decoder.giveUp();
      expect(gaveUp, 1);
      await player.close();
    },
  );

  test(
    'a decoder that gave up is told on, and no keyframe is asked for',
    () async {
      final decoder = FakeDecoder(keepsUp: true);
      var gaveUp = 0;
      var keyframes = 0;
      final player = FeedPlayer(
        decoder: decoder,
        clock: DateTime.now,
        maxDecoding: 12,
        onShown: () {},
        onKeyframeNeeded: () => keyframes++,
        onGaveUp: () => gaveUp++,
      );
      await player.configure(_config(1170));
      player.add(MirrorFrame(data: Uint8List(1), ptsUs: 0, keyframe: true));

      decoder.giveUp();
      expect(gaveUp, 1);
      expect(keyframes, 0);
      await player.close();
    },
  );
}
