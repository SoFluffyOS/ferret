import 'dart:math' as math;

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/l10n/l10n.dart';
import 'package:mirroring/ui/widgets/phone_tasks_panel.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Opens [PhoneTasksPanel] beside the dock's button that [context] is,
/// on the screen's side of a dock along [edge]. It closes before what was
/// picked in it runs, and with a click outside or Esc.
Future<void> showPhoneTasks(
  BuildContext context, {
  required DockEdge edge,
  required String deviceName,
  required List<({PhoneApp app, PhoneTask task})> onPhone,
  required void Function(PhoneApp app, PhoneTask task) onMove,
  void Function(PhoneApp app, PhoneTask task)? onClose,
  void Function(PhoneApp app)? onForceStop,
}) async {
  final navigator = Navigator.of(context);
  final overlay = navigator.overlay?.context.findRenderObject();
  final button = context.findRenderObject();
  if (overlay is! RenderBox || button is! RenderBox || onPhone.isEmpty) {
    return;
  }

  final anchor = Rect.fromPoints(
    button.localToGlobal(Offset.zero, ancestor: overlay),
    button.localToGlobal(
      button.size.bottomRight(Offset.zero),
      ancestor: overlay,
    ),
  );
  late final _PhoneTasksRoute route;
  void closeThen(VoidCallback action) {
    if (route.isActive) {
      navigator.removeRoute(route);
    }
    action();
  }

  route = _PhoneTasksRoute(
    theme: context.fluffyTheme,
    label: context.mirroringL10n.desktopOnPhone(deviceName),
    anchor: anchor,
    edge: edge,
    panel: PhoneTasksPanel(
      deviceName: deviceName,
      onPhone: onPhone,
      onMove: (app, task) => closeThen(() => onMove(app, task)),
      onClose: switch (onClose) {
        final close? => (app, task) => closeThen(() => close(app, task)),
        null => null,
      },
      onForceStop: switch (onForceStop) {
        final stop? => (app) => closeThen(() => stop(app)),
        null => null,
      },
    ),
  );
  await navigator.push(route);
}

class _PhoneTasksRoute extends PopupRoute<void> {
  _PhoneTasksRoute({
    required this.theme,
    required this.label,
    required this.anchor,
    required this.edge,
    required this.panel,
  });

  final FluffyThemeData theme;
  final String label;
  final Rect anchor;
  final DockEdge edge;
  final Widget panel;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => true;

  @override
  String get barrierLabel => label;

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => FluffyTheme(
    data: theme,
    child: Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: label,
      child: CustomSingleChildLayout(
        delegate: _BesideAnchor(anchor, edge: edge, gap: Spacing.d8),
        child: SingleChildScrollView(child: panel),
      ),
    ),
  );
}

/// Places the panel off the dock's side of [anchor], [gap] away, and
/// keeps it on screen.
class _BesideAnchor extends SingleChildLayoutDelegate {
  const _BesideAnchor(this.anchor, {required this.edge, required this.gap});

  final Rect anchor;
  final DockEdge edge;
  final double gap;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(EdgeInsets.all(gap)).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double fit(double start, double room, double extent) =>
        math.max(gap, math.min(start, room - extent - gap));
    final centredX = anchor.center.dx - childSize.width / 2;
    final centredY = anchor.center.dy - childSize.height / 2;

    return switch (edge) {
      .left => Offset(
        fit(anchor.right + gap, size.width, childSize.width),
        fit(centredY, size.height, childSize.height),
      ),
      .right => Offset(
        fit(anchor.left - gap - childSize.width, size.width, childSize.width),
        fit(centredY, size.height, childSize.height),
      ),
      .bottom => Offset(
        fit(centredX, size.width, childSize.width),
        fit(anchor.top - gap - childSize.height, size.height, childSize.height),
      ),
    };
  }

  @override
  bool shouldRelayout(_BesideAnchor oldDelegate) =>
      anchor != oldDelegate.anchor ||
      edge != oldDelegate.edge ||
      gap != oldDelegate.gap;
}
