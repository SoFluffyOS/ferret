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
}
