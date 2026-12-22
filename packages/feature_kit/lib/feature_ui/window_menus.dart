import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

/// Where a window's own menus go. On a Mac the menu bar shows them, after
/// the app's own, while that window has the keyboard.
abstract interface class WindowMenuBar {
  /// [menus] for the window drawn in view [viewId], in place of any it had.
  void show(int viewId, List<PlatformMenu> menus);

  /// The window drawn in view [viewId] has no menus of its own any more.
  void remove(int viewId);
}

/// Puts [menus] in the Mac's menu bar while the window around [child] has
/// the keyboard, such as a feature window's commands. Elsewhere, and where
/// nothing takes them, it only shows [child].
class WindowMenus extends StatefulWidget {
  const WindowMenus({super.key, required this.menus, required this.child});

  final List<PlatformMenu> menus;
  final Widget child;

  @override
  State<WindowMenus> createState() => _WindowMenusState();
}

class _WindowMenusState extends State<WindowMenus> {
  WindowMenuBar? _bar;
  int _view = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bar = context.read<WindowMenuBar?>();
    _view = View.of(context).viewId;
  }

  @override
  void dispose() {
    _bar?.remove(_view);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // After the frame: the menu bar redraws the app's own window.
    final menus = widget.menus;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _bar?.show(_view, menus);
      }
    });

    return widget.child;
  }
}
