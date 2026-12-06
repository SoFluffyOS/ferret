import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

void main() {
  test('turning everything off takes away approving a forgotten PIN too, '
      'and turning anything back on gives it back', () async {
    final access = DeviceAccess(MemorySettingsStore());
    final viewModel = DeviceAccessViewModel(
      access: access,
      deviceId: 'pixel',
      featureIds: const ['clipboard', 'drop'],
    );
    addTearDown(viewModel.dispose);

    await viewModel.turnAllOff();
    expect(access.isBlocked('pixel', PinResetFeature.featureId), isTrue);
    expect(viewModel.allOff, isTrue);

    await viewModel.setAllowed('drop', true);
    expect(access.isBlocked('pixel', PinResetFeature.featureId), isFalse);
  });

  test('features turned off one by one still offer to turn everything off, '
      'since approving a forgotten PIN is still on', () async {
    final access = DeviceAccess(MemorySettingsStore());
    final viewModel = DeviceAccessViewModel(
      access: access,
      deviceId: 'pixel',
      featureIds: const ['clipboard', 'drop'],
    );
    addTearDown(viewModel.dispose);

    await viewModel.setAllowed('clipboard', false);
    await viewModel.setAllowed('drop', false);
    expect(viewModel.allOff, isFalse);

    await viewModel.turnAllOff();
    expect(viewModel.allOff, isTrue);
  });

  test('turning everything off while an enable is saving keeps approving '
      'a forgotten PIN off', () async {
    final access = DeviceAccess(MemorySettingsStore());
    final viewModel = DeviceAccessViewModel(
      access: access,
      deviceId: 'pixel',
      featureIds: const ['clipboard', 'drop'],
    );
    addTearDown(viewModel.dispose);
    await viewModel.turnAllOff();

    final enabling = viewModel.setAllowed('drop', true);
    await viewModel.turnAllOff();
    await enabling;

    expect(access.isBlocked('pixel', PinResetFeature.featureId), isTrue);
  });
}
