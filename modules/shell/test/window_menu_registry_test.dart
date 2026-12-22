import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shell/services/services.dart';

class _MenuDelegate extends PlatformMenuDelegate {
  List<PlatformMenuItem> menus = const [];

  @override
  void setMenus(List<PlatformMenuItem> topLevelMenus) => menus = topLevelMenus;

  @override
  void clearMenus() => menus = const [];

  @override
  bool debugLockDelegate(BuildContext context) => true;

  @override
  bool debugUnlockDelegate(BuildContext context) => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const desktop = PlatformMenu(label: 'Desktop', menus: []);

  test('the window with the keyboard gives its menus; others give none', () {
    final registry = WindowMenuRegistry();
    addTearDown(registry.dispose);
    var changes = 0;
    registry.addListener(() => changes++);

    registry.show(2, const [desktop]);
    expect(registry.focusedMenus, isEmpty, reason: 'no window has keys');
    expect(changes, 0);

    registry.focus(2);
    expect(registry.focusedMenus.single.label, 'Desktop');
    expect(changes, 1);

    registry.focus(0);
    expect(registry.focusedMenus, isEmpty);
    expect(changes, 2);

    registry.focus(2);
    registry.remove(2);
    expect(registry.focusedMenus, isEmpty);
    expect(changes, 4);
  });

  test('with Ferret\'s window closed, the menus it left take the focused '
      'window\'s', () {
    final delegate = _MenuDelegate();
    final binding = WidgetsBinding.instance;
    final before = binding.platformMenuDelegate;
    binding.platformMenuDelegate = delegate;
    addTearDown(() => binding.platformMenuDelegate = before);
    final registry = WindowMenuRegistry();
    addTearDown(registry.dispose);

    List<PlatformMenuItem> left(List<PlatformMenu> windowMenus) => [
      const PlatformMenu(label: 'Ferret', menus: []),
      ...windowMenus,
    ];
    registry.leave(left);
    expect(delegate.menus.map((m) => (m as PlatformMenu).label), ['Ferret']);

    registry
      ..show(2, const [desktop])
      ..focus(2);
    expect(delegate.menus.map((m) => (m as PlatformMenu).label), [
      'Ferret',
      'Desktop',
    ]);

    registry.reclaim();
    registry.focus(0);
    expect(
      delegate.menus.map((m) => (m as PlatformMenu).label),
      ['Ferret', 'Desktop'],
      reason: 'the open window builds the menus again',
    );
  });

  testWidgets('a plain Provider takes its bar, which hands menus on', (
    t,
  ) async {
    final registry = WindowMenuRegistry()..focus(0);
    addTearDown(registry.dispose);
    await t.pumpWidget(
      Provider<WindowMenuBar?>.value(
        value: registry.bar,
        child: const SizedBox(),
      ),
    );
    expect(t.takeException(), isNull);

    registry.bar.show(0, const [desktop]);
    expect(registry.focusedMenus, const [desktop]);
    registry.bar.remove(0);
    expect(registry.focusedMenus, isEmpty);
  });
}
