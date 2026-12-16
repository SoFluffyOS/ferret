import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('what a phone\'s app copies goes the viewer\'s way, so a locked '
      'Ferret holds it', () async {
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
  });
}
