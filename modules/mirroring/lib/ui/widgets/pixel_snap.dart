import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Paints [child] on whole pixels of the screen, so a picture drawn one
/// pixel for one pixel stays sharp wherever its window sits: half a pixel
/// off, every pixel would be blended with its neighbours. Hit testing
/// stays where layout put it, less than a pixel away.
class PixelSnap extends SingleChildRenderObjectWidget {
  const PixelSnap({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderPixelSnap(MediaQuery.devicePixelRatioOf(context));

  @override
  void updateRenderObject(BuildContext context, _RenderPixelSnap renderObject) {
    renderObject.ratio = MediaQuery.devicePixelRatioOf(context);
  }
}

class _RenderPixelSnap extends RenderProxyBox {
  _RenderPixelSnap(this._ratio);

  double _ratio;

  double get ratio => _ratio;

  set ratio(double ratio) {
    if (ratio == _ratio) {
      return;
    }

    _ratio = ratio;
    markNeedsPaint();
  }

  double _snap(double value) => (value * _ratio).roundToDouble() / _ratio;

  @override
  void paint(PaintingContext context, Offset offset) {
    final global = localToGlobal(Offset.zero);
    final shift = Offset(
      _snap(global.dx) - global.dx,
      _snap(global.dy) - global.dy,
    );

    super.paint(context, offset + shift);
  }
}
