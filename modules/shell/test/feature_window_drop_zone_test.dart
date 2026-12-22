import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_menubar/ferret_menubar.dart';
// The host API is only reachable from the plugin's sources.
// ignore: implementation_imports
import 'package:ferret_menubar/src/messages.g.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/shell.dart';

import 'test_app.dart';

class _Lock extends ChangeNotifier implements AppLockStatus {
  @override
  bool isLocked = false;
}

class _FakeEngine implements FerretEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeMenubarApi implements MenubarHostApi {
  final List<bool> allowed = [];

  @override
  Future<void> setDropAllowed(int viewId, bool allowed) async =>
      this.allowed.add(allowed);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A phone's screen that takes what is dropped on it.
class _Screen implements DropReceiver {
  final List<bool> hovers = [];
  final List<List<String>> files = [];

  @override
  void hover({required bool over}) => hovers.add(over);

  @override
  Future<bool> takeFiles(List<String> paths) async {
    files.add(paths);
    return true;
  }

  @override
  Future<bool> takeText(String text, {required bool isLink}) async => false;
}

int get _viewId =>
    WidgetsBinding.instance.platformDispatcher.implicitView?.viewId ?? 0;

void main() {
  late _FakeMenubarApi api;
  late FerretMenubar menubar;
  late _Screen screen;
  late _Lock lock;

  setUp(() {
    api = _FakeMenubarApi();
    menubar = FerretMenubar(api: api, supported: true);
    screen = _Screen();
    lock = _Lock();
  });

  Future<void> pumpWindow(WidgetTester tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(400, 400);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      Provider<ViewDrops?>.value(
        value: MenubarViewDrops(menubar),
        child: ShellScope(
          features: const [],
          featureContext: FeatureContext(
            engine: _FakeEngine(),
            navigatorKey: GlobalKey<NavigatorState>(),
            notifier: _FakeNotifier(),
          )..appLock = lock,
          child: testApp(
            FeatureWindowDropZone(
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  const SizedBox(height: 100, child: Text('Bar')),
                  Expanded(
                    child: DropReceiverRegion(
                      receiver: screen,
                      child: const ColoredBox(color: Color(0xFF000000)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('what is dropped on the feature\'s place goes to it', (
    tester,
  ) async {
    await pumpWindow(tester);

    menubar.onDragEntered(_viewId, 200, 300, 1, .files, false);
    await tester.pump();
    expect(screen.hovers, [true]);
    expect(api.allowed.last, isTrue);

    menubar.onDragPerformed(_viewId, ['/app.apk'], 200, 300);
    await tester.pump();
    expect(screen.files, [
      ['/app.apk'],
    ]);
    expect(screen.hovers.last, isFalse);
  });

  testWidgets('nothing else in the window takes a drop', (tester) async {
    await pumpWindow(tester);

    menubar.onDragEntered(_viewId, 200, 50, 1, .files, false);
    await tester.pump();
    expect(api.allowed.last, isFalse);

    menubar.onDragUpdated(_viewId, 200, 300);
    await tester.pump();
    expect(api.allowed.last, isTrue);

    menubar.onDragUpdated(_viewId, 200, 50);
    await tester.pump();
    expect(api.allowed.last, isFalse);
    expect(screen.hovers, [true, false]);

    menubar.onDragPerformed(_viewId, ['/photo.jpg'], 200, 50);
    await tester.pump();
    expect(screen.files, isEmpty);
  });

  testWidgets('drags over another window are left to it', (tester) async {
    await pumpWindow(tester);

    menubar.onDragEntered(_viewId + 1, 200, 300, 1, .files, false);
    await tester.pump();

    expect(screen.hovers, isEmpty);
  });

  testWidgets('a locked Ferret takes nothing', (tester) async {
    lock.isLocked = true;
    await pumpWindow(tester);

    menubar.onDragEntered(_viewId, 200, 300, 1, .files, false);
    menubar.onDragPerformed(_viewId, ['/app.apk'], 200, 300);
    await tester.pump();

    expect(screen.files, isEmpty);
  });
}
