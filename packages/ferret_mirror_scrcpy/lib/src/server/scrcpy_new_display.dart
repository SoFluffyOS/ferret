/// A display scrcpy's server makes on the phone for one window: it follows
/// the window's size, has no launcher or system bars of its own, and gives
/// its apps back to the phone's screen when it goes.
class ScrcpyNewDisplay {
  const ScrcpyNewDisplay({
    required this.width,
    required this.height,
    required this.dpi,
  });

  final int width;
  final int height;
  final int dpi;

  /// The server's options for it, named [name] in the phone's display
  /// list.
  ///
  /// - `flex_display`: the display follows the window (resize messages).
  /// - `vd_destroy_content=false`: closing the window gives the app back.
  /// - `vd_system_decorations=false`: Ferret draws the chrome; and on
  ///   Android 17 the display stays out of desktop mode, whose desks could
  ///   finish the app instead of giving it back.
  /// - `keep_active`: it keeps drawing while the phone's own screen is off.
  /// - `display_ime_policy=hide`: no on-screen keyboard in a desktop
  ///   window: the computer's keyboard types.
  List<String> options({required String name}) => [
    'new_display=${width}x$height/$dpi',
    'flex_display=true',
    'vd_destroy_content=false',
    'vd_system_decorations=false',
    'vd_name=$name',
    'keep_active=true',
    'display_ime_policy=hide',
  ];
}
