import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('what a phone\'s app copies goes the viewer\'s way, so a locked '
      'Ferret holds it', () async {
    // This computer's clipboard, fixed: nothing copied here meanwhile.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.getData') {
            return {'text': 'already here'};
          }
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );
    final written = <String>[];
    final feature = MirroringFeature(
      decoder: FakeDecoder.new,
      codecs: const [.h264],
      canShare: false,
      canView: true,
    )..putCopiedText = (text) async => written.add(text);
    await feature.start(await FakeHost.create());
    addTearDown(feature.stop);

    feature.viewer?.setLocked(true);
    await feature.putCopied('a secret');
    await Future<void>.delayed(Duration.zero);

    expect(written, isEmpty);

    // Unlocked, the copy it held goes on, once.
    feature.viewer?.setLocked(false);
    await pumpEventQueue();
    expect(written, ['a secret']);
  });
}
