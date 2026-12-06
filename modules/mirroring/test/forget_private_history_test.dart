import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protocol/mirroring.dart';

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

  test('starting over forgets the last camera and display too', () async {
    final camera = FakeCamera();
    final feature = MirroringFeature(
      canShare: false,
      canShareCamera: true,
      canView: false,
      canExtend: true,
      canBeDisplay: false,
      camera: () => camera,
      display: FakeDisplayCapture.new,
      injector: FakeInjector.new,
    );
    final host = await FakeHost.create();
    final mac = FakeSession('mac', name: 'MacBook', flags: const ['view']);
    host.sessions = [mac];
    await feature.start(host);
    addTearDown(feature.stop);
    final source = feature.camera;
    await source?.onRequest(
      mac,
      StartRequest(
        version: 1,
        codecs: const [.CODEC_H264],
        maxWidth: 1280,
        maxHeight: 1280,
        maxFps: 30,
        source: .SOURCE_CAMERA,
      ),
    );
    await source?.answer(.once);
    await settle();
    await source?.stop();
    await feature.display?.offer('mac');
    expect(source?.lastRecord, isNotNull);
    expect(feature.display?.lastRecord, isNotNull);

    await MirroringFeatureUi(
      feature: feature,
    ).forgetPrivateHistory(_NoContext());

    expect(source?.lastRecord, isNull);
    expect(feature.display?.lastRecord, isNull);
  });
}

class _NoContext implements FeatureContext {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
