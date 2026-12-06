import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the phone hears when a PIN is set or taken off', () async {
    final told = <Object?>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SwitcherPrivacy.channel, (call) async {
      told.add(call.arguments);
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SwitcherPrivacy.channel, null),
    );
    final changes = ChangeNotifier();
    var isOn = false;
    final privacy = SwitcherPrivacy(changes: changes, isOn: () => isOn)
      ..start();
    addTearDown(privacy.dispose);
    await pumpEventQueue();

    isOn = true;
    changes.notifyListeners();
    changes.notifyListeners();
    await pumpEventQueue();

    expect(told, [
      {'private': false},
      {'private': true},
    ]);
  });

  test(
    'an app that was not listening yet hears it once Ferret is back',
    () async {
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final changes = ChangeNotifier();
      final privacy = SwitcherPrivacy(changes: changes, isOn: () => true)
        ..start();
      addTearDown(privacy.dispose);
      await pumpEventQueue();

      final told = <Object?>[];
      messenger.setMockMethodCallHandler(SwitcherPrivacy.channel, (call) async {
        told.add(call.arguments);
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SwitcherPrivacy.channel, null),
      );
      TestWidgetsFlutterBinding.instance
        ..handleAppLifecycleStateChanged(.inactive)
        ..handleAppLifecycleStateChanged(.resumed);
      await pumpEventQueue();

      expect(told, [
        {'private': true},
      ]);
    },
  );
}
