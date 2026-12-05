import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  test('starting over forgets which screens were shown', () async {
    final feature = MirroringFeature(
      canShare: false,
      canView: false,
      canExtend: false,
      canBeDisplay: false,
    );
    await feature.start(await FakeHost.create());
    addTearDown(feature.stop);
    await feature.settings.addRecord(
      MirrorRecord(
        deviceId: 'pixel',
        deviceName: 'Pixel',
        role: .viewed,
        startedAt: DateTime(2026, 12),
        endedAt: DateTime(2026, 12, 1, 0, 5),
        end: .viewerDone,
      ),
    );
    expect(feature.settings.history, hasLength(1));

    await MirroringFeatureUi(
      feature: feature,
    ).forgetPrivateHistory(_NoContext());

    expect(feature.settings.history, isEmpty);
  });
}

class _NoContext implements FeatureContext {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
