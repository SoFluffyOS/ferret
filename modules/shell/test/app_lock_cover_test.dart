import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';
import 'package:shell/ui/ui.dart';

import 'test_app.dart';

void main() {
  Future<AppLock> show(WidgetTester tester, {required bool withPin}) async {
    final lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await tester.runAsync(() async {
      await lock.load();
      if (withPin) {
        await lock.setPin('1234');
      }
    });
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: lock,
        child: testApp(const AppLockFrame(child: Text('Mom: Dinner at 7?'))),
      ),
    );
    return lock;
  }

  Finder cover() => find.byWidgetPredicate(
    (widget) => widget is ColoredBox && widget.child == null,
  );

  testWidgets('a phone with a PIN covers Ferret while it is away', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = .android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await show(tester, withPin: true);
    expect(cover(), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(.inactive);
    await tester.pump();
    expect(cover(), findsNothing, reason: 'shade or prompt over Ferret');

    // No frames are drawn while hidden; the cover shows on the way back,
    // before the last screen can.
    tester.binding.handleAppLifecycleStateChanged(.hidden);
    tester.binding.handleAppLifecycleStateChanged(.inactive);
    await tester.pump();
    expect(cover(), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(.resumed);
    await tester.pump();
    expect(cover(), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('no cover without a PIN, or on a computer', (tester) async {
    debugDefaultTargetPlatformOverride = .iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await show(tester, withPin: false);

    tester.binding.handleAppLifecycleStateChanged(.inactive);
    tester.binding.handleAppLifecycleStateChanged(.hidden);
    await tester.pump();
    expect(cover(), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(.inactive);
    tester.binding.handleAppLifecycleStateChanged(.resumed);
    debugDefaultTargetPlatformOverride = .macOS;
    await show(tester, withPin: true);
    tester.binding.handleAppLifecycleStateChanged(.inactive);
    tester.binding.handleAppLifecycleStateChanged(.hidden);
    await tester.pump();
    expect(cover(), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(.inactive);
    tester.binding.handleAppLifecycleStateChanged(.resumed);
    debugDefaultTargetPlatformOverride = null;
  });
}
