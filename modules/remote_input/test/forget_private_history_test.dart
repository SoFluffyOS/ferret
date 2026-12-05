import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_input/remote_input.dart';

import 'helpers/fakes.dart';

void main() {
  test('starting over forgets who controlled this computer', () async {
    final feature = RemoteInputFeature(
      canBeControlled: false,
      canControl: false,
    );
    await feature.start(await FakeHost.create());
    addTearDown(feature.stop);
    await feature.settings.addRecord(
      ControlRecord(
        deviceId: 'pixel',
        deviceName: 'Pixel',
        startedAt: DateTime(2026, 12),
        endedAt: DateTime(2026, 12, 1, 0, 5),
        end: .controllerDone,
      ),
    );
    expect(feature.settings.history, hasLength(1));

    await RemoteInputFeatureUi(
      feature: feature,
    ).forgetPrivateHistory(_NoContext());

    expect(feature.settings.history, isEmpty);
  });
}

class _NoContext implements FeatureContext {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
