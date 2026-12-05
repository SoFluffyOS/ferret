import 'package:flutter/widgets.dart';
import 'package:sofluffy_ui/sofluffy_ui.dart';

/// Fades [child] out at each end where it scrolls on past the edge, so a
/// row cut off by its box reads as "more this way" rather than as the end.
/// An end with nothing more stays sharp.
class ScrollEdgeFade extends StatefulWidget {
  const ScrollEdgeFade({
    super.key,
    required this.controller,
    required this.child,
    this.axis = .horizontal,
  });

  /// The controller of the scroll view in [child].
  final ScrollController controller;
  final Widget child;
  final Axis axis;

  /// How far each fade reaches into the view.
  static double get extent => Spacing.d32;

  @override
  State<ScrollEdgeFade> createState() => _ScrollEdgeFadeState();
}

class _ScrollEdgeFadeState extends State<ScrollEdgeFade> {
  bool _moreBefore = false;
  bool _moreAfter = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _update();
      }
    });
  }

  @override
  void didUpdateWidget(ScrollEdgeFade oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller == widget.controller) {
      return;
    }

    oldWidget.controller.removeListener(_update);
    widget.controller.addListener(_update);
    _update();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    super.dispose();
  }

  void _update() {
    final controller = widget.controller;
    if (!controller.hasClients || !controller.position.hasContentDimensions) {
      return;
    }

    final position = controller.position;
    final moreBefore = position.pixels > position.minScrollExtent + 0.5;
    final moreAfter = position.pixels < position.maxScrollExtent - 0.5;
    if (moreBefore == _moreBefore && moreAfter == _moreAfter) {
      return;
    }

    setState(() {
      _moreBefore = moreBefore;
      _moreAfter = moreAfter;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Items coming and going change how far it scrolls, with no scroll.
    final child = NotificationListener<ScrollMetricsNotification>(
      onNotification: (_) {
        _update();
        return false;
      },
      child: widget.child,
    );
    if (!_moreBefore && !_moreAfter) {
      return child;
    }

    final direction = Directionality.of(context);
    final (begin, end) = switch (widget.axis) {
      .horizontal => (
        AlignmentDirectional.centerStart.resolve(direction),
        AlignmentDirectional.centerEnd.resolve(direction),
      ),
      .vertical => (Alignment.topCenter, Alignment.bottomCenter),
    };
    const shown = Color(0xFFFFFFFF);
    const gone = Color(0x00FFFFFF);
    Color edge(bool more) => switch (more) {
      true => gone,
      false => shown,
    };

    return ShaderMask(
      blendMode: .dstIn,
      shaderCallback: (bounds) {
        final length = switch (widget.axis) {
          .horizontal => bounds.width,
          .vertical => bounds.height,
        };
        final reach = switch (length > 0) {
          true => (ScrollEdgeFade.extent / length).clamp(0.0, 0.5),
          false => 0.0,
        };
        return LinearGradient(
          begin: begin,
          end: end,
          colors: [edge(_moreBefore), shown, shown, edge(_moreAfter)],
          stops: [0, reach, 1 - reach, 1],
        ).createShader(bounds);
      },
      child: child,
    );
  }
}
