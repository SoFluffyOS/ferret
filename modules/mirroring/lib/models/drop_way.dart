/// How files dropped on a device's screen reach it.
enum DropWay {
  /// Over adb, the cable or Wireless debugging: apps install, other files
  /// go to its Downloads.
  adb,

  /// An Android over Ferret's own connection: everything goes with Drop,
  /// and apps aren't installed.
  ferretAndroid,

  /// Another paired device, such as a computer: everything goes with
  /// Drop.
  ferret,

  /// Nothing can be dropped here: no picture, a camera, or a device Ferret
  /// can't send to.
  none;

  bool get takesDrops => this != none;
}
