import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

/// A decoder whose first setup fails late, after a second one is asked.
class _FirstFailsLate extends FakeDecoder {
  final Completer<void> firstAnswer = Completer();
  int setups = 0;

  @override
  Future<void> configure(MirrorStreamConfig config) async {
    setups++;
    if (setups == 1) {
      await firstAnswer.future;
      throw StateError('cannot decode the old size');
    }
  }
}

void main() {
  test(
    'a setup that fails after a newer one was asked is superseded',
    () async {
      final decoder = _FirstFailsLate();
      final player = FeedPlayer(
        decoder: decoder,
        clock: DateTime.now,
        maxDecoding: 3,
        onShown: () {},
        onKeyframeNeeded: () {},
      );
      addTearDown(player.close);

      final older = player.configure(
        const MirrorStreamConfig(codec: .h264, width: 1080, height: 2400),
      );
      final newer = await player.configure(
        const MirrorStreamConfig(codec: .h264, width: 2400, height: 1080),
      );
      decoder.firstAnswer.complete();

      expect(newer, ConfigureResult.ready);
      expect(await older, ConfigureResult.superseded);
    },
  );
}
