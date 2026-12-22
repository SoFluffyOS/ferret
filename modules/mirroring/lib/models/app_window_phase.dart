/// Where one app's window on this computer stands.
enum AppWindowPhase {
  /// The phone is making the app's display.
  starting,

  /// The display is there and the app is on its way to it.
  opening,

  /// The app is in its window.
  shown,

  /// The app didn't come over: some apps only open on the phone's own
  /// screen.
  stayedOnPhone,

  /// The phone is locked: Android shows none of its apps here until it is
  /// unlocked, and then the app comes over by itself.
  locked,

  /// The phone sends as many apps as it can already.
  busy,

  /// The phone couldn't send the app, for another reason.
  failed,

  /// The phone went away, such as its cable pulled. The app is back on
  /// it.
  disconnected,

  /// The app was closed on the phone, or moved back to it there.
  closedOnPhone;

  /// The window has nothing more to show of the app.
  bool get isOver => switch (this) {
    .starting || .opening || .shown || .locked => false,
    _ => true,
  };
}
