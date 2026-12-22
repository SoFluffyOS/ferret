import 'dart:ui';

import 'package:core/core.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'test_app.dart';

class _Popover extends TrayPopover {
  _Popover()
    : super(
        windows: EngineWindows.test(),
        desktop: DesktopWindow.withChannel(
          const MethodChannel('test/desktop_window'),
        ),
      );

  @override
  bool isShown = false;
}

class _OtherView extends TestFlutterView {
  _OtherView(TestFlutterView view)
    : super(
        view: view,
        platformDispatcher: view.platformDispatcher,
        display: view.display,
      );

  @override
  int get viewId => 42;

  @override
  void render(Scene scene, {Size? size}) {}

  @override
  void updateSemantics(SemanticsUpdate update) {}
}

/// Ferret's window and the tray popover, both locked: two lock screens,
/// each with a PIN field, and one keyboard.
void main() {
  late _Popover popover;
  late AppLock lock;
  const mainKey = Key('main');
  const popoverKey = Key('popover');

  Future<void> show(WidgetTester tester) async {
    popover = _Popover();
    lock = AppLock(
      secrets: MemorySecretStore(),
      settings: MemorySettingsStore(),
      hasher: const PinHasher(iterations: 10, onIsolate: false),
    );
    await tester.runAsync(() async {
      await lock.load();
      await lock.setPin('1234');
    });
    lock.lock();

    Widget locked(Key key) => testApp(
      AppLockFrame(key: key, child: const Text('Mom: Dinner')),
    );
    await tester.pumpWidget(
      wrapWithView: false,
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: lock),
          ChangeNotifierProvider<TrayPopover>.value(value: popover),
        ],
        child: ViewCollection(
          views: [
            View(view: tester.view, child: locked(mainKey)),
            View(
              view: _OtherView(tester.view),
              child: TrayPopoverScope(
                onClose: () {},
                onOpenWindow: () {},
                child: locked(popoverKey),
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pump();
  }

  bool hasPinFocus(WidgetTester tester, Key key) => tester
      .widget<EditableText>(
        find.descendant(
          of: find.byKey(key),
          matching: find.byType(EditableText),
        ),
      )
      .focusNode
      .hasFocus;

  Future<void> focusView(
    WidgetTester tester,
    int viewId,
    ViewFocusState state,
  ) async {
    tester.binding.handleViewFocusChanged(
      ViewFocusEvent(
        viewId: viewId,
        state: state,
        direction: ViewFocusDirection.undefined,
      ),
    );
    await tester.pump();
  }

  void comeBack(WidgetTester tester) {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
  }

  testWidgets('opening the popover puts the keyboard in its PIN field, and '
      'the window hidden behind it takes nothing', (tester) async {
    await show(tester);
    for (var round = 0; round < 3; round++) {
      popover.isShown = true;
      await focusView(tester, 42, ViewFocusState.focused);
      comeBack(tester);
      await tester.pump();

      expect(hasPinFocus(tester, popoverKey), isTrue, reason: 'round $round');
      expect(hasPinFocus(tester, mainKey), isFalse, reason: 'round $round');

      popover.isShown = false;
      await focusView(tester, 42, ViewFocusState.unfocused);
    }
  });

  testWidgets('clicking the window gets its PIN field, before the popover '
      'says it closed', (tester) async {
    await show(tester);
    popover.isShown = true;
    await focusView(tester, 42, ViewFocusState.focused);
    await focusView(tester, 42, ViewFocusState.unfocused);

    await focusView(tester, tester.view.viewId, ViewFocusState.focused);
    popover.isShown = false;
    await tester.pump();

    expect(hasPinFocus(tester, mainKey), isTrue);
    expect(hasPinFocus(tester, popoverKey), isFalse);
  });
}
