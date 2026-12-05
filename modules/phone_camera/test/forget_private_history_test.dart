import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phone_camera/phone_camera.dart';

void main() {
  test('starting over takes the pictures out of Activity', () async {
    final ui = CameraFeatureUi(feature: CameraFeature());
    ui.feature.jobs.add(
      CaptureJob(
        id: 'photo-1',
        deviceId: 'pixel',
        kind: .photo,
        startedAt: DateTime(2026, 12),
      ),
    );

    await ui.forgetPrivateHistory(_NoContext());

    expect(ui.feature.jobs.all, isEmpty);
  });
}

class _NoContext implements FeatureContext {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
