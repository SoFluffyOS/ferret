import 'package:actions/actions.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_actions/ferret_actions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/actions.dart';

import 'helpers/fakes.dart';

void main() {
  test('starting over forgets who ran what here', () async {
    final feature = ActionsFeature(
      computer: const UnsupportedComputerActions(),
      offersActions: false,
    );
    await feature.start(await FakeHost.create());
    addTearDown(feature.stop);
    await feature.settings.addRecord(
      ActionRecord(
        deviceId: 'pixel',
        deviceName: 'Pixel',
        actionId: 'backup',
        kind: .ACTION_KIND_CUSTOM,
        at: DateTime(2026, 12),
        result: .RUN_RESULT_DONE,
        output: 'private output',
      ),
    );
    expect(feature.settings.history, hasLength(1));

    await ActionsFeatureUi(feature: feature).forgetPrivateHistory(_NoContext());

    expect(feature.settings.history, isEmpty);
  });

  test('starting over forgets what this device asked others', () async {
    final host = await FakeHost.create();
    final mac = FakeSession(
      'mac',
      name: 'MacBook Air',
      flags: const [ActionsFeature.runFlag],
      platform: .PLATFORM_MACOS,
      answer: (_) => RunActionReply(result: .RUN_RESULT_DONE),
    );
    host.sessions = [mac];
    final feature = ActionsFeature(offersActions: false);
    await feature.start(host);
    addTearDown(feature.stop);
    await feature.run(
      'mac',
      Action(id: ActionIds.sleep, kind: .ACTION_KIND_SLEEP),
    );
    expect(feature.client?.outgoing, hasLength(1));

    await ActionsFeatureUi(feature: feature).forgetPrivateHistory(_NoContext());

    expect(feature.client?.outgoing, isEmpty);
  });
}

class _NoContext implements FeatureContext {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
