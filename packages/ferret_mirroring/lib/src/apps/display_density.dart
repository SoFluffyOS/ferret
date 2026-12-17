/// A display made for a window whose density can change while its app
/// runs: the window went to a screen with another pixel ratio, or another
/// size was picked. The app lays itself out again, still open.
abstract interface class DisplayDensity {
  /// The display has [dpi] dots per inch from now on, through resizes too.
  void setDisplayDensity(int dpi);
}
