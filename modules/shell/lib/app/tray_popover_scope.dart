import 'package:flutter/widgets.dart';

/// Marks the view under the tray icon on Windows and Linux, which is one column that
/// hands whole pages to Ferret's window. Null everywhere else, the Mac's
/// popover included: that one is told by its view.
class TrayPopoverScope extends InheritedWidget {
  const TrayPopoverScope({
    super.key,
    required this.onClose,
    required this.onOpenWindow,
    required super.child,
  });

  /// Closes the popover.
  final VoidCallback onClose;

  /// Opens Ferret's window in place of the popover.
  final VoidCallback onOpenWindow;

  static TrayPopoverScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TrayPopoverScope>();

  @override
  bool updateShouldNotify(TrayPopoverScope oldWidget) =>
      oldWidget.onClose != onClose || oldWidget.onOpenWindow != onOpenWindow;
}
