/// How big apps draw themselves in Ferret Desktop's windows. The window
/// gives the size; this says how much room each of Android's dp takes.
enum DesktopScale {
  normal(100),
  larger(125),
  largest(150);

  const DesktopScale(this.percent);

  final int percent;

  /// Android lays out one dp per pixel at 160 dpi. Times the window's own
  /// pixel ratio, one dp is one point of this screen at 100 %: a window
  /// 1200 points wide shows an app 1200 dp wide, a tablet's layout.
  int dpiFor(double devicePixelRatio) =>
      (160 * devicePixelRatio * percent / 100).round();
}
