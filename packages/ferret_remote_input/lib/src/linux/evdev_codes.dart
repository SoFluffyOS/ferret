/// The evdev numbers capture needs (`linux/input-event-codes.h`,
/// `linux/input.h`).
abstract final class Evdev {
  static const synType = 0x00;
  static const keyType = 0x01;
  static const relType = 0x02;
  static const absType = 0x03;

  static const synReport = 0;

  /// The kernel's buffer overflowed: what is down must be asked again.
  static const synDropped = 3;

  static const ledNumLock = 0;
  static const ledCapsLock = 1;

  static const relX = 0x00;
  static const relY = 0x01;
  static const relHWheel = 0x06;
  static const relWheel = 0x08;
  static const relWheelHiRes = 0x0b;
  static const relHWheelHiRes = 0x0c;

  static const absX = 0x00;
  static const absY = 0x01;

  static const keyEscape = 1;
  static const keyLeftCtrl = 29;
  static const keyLeftShift = 42;
  static const keyRightShift = 54;
  static const keyLeftAlt = 56;
  static const keyCapsLock = 58;
  static const keyNumLock = 69;
  static const keyRightCtrl = 97;
  static const keyRightAlt = 100;
  static const keyRight = 106;
  static const keyLeftMeta = 125;
  static const keyRightMeta = 126;
  static const keyA = 30;
  static const keyEnter = 28;

  static const btnLeft = 0x110;
  static const btnRight = 0x111;
  static const btnMiddle = 0x112;
  static const btnToolFinger = 0x145;
  static const btnTouch = 0x14a;
  static const btnToolDoubleTap = 0x14d;
  static const btnToolTripleTap = 0x14e;

  /// Codes at or above this are buttons, not keys.
  static const firstButton = 0x100;

  static const keyMax = 0x2ff;
  static const relMax = 0x0f;
  static const absMax = 0x3f;

  static const _read = 2;
  static const _write = 1;

  static int _ioc(int direction, int number, int size) =>
      (direction << 30) | (size << 16) | (0x45 << 8) | number;

  /// `EVIOCGNAME(length)`: the device's name.
  static int nameRequest(int length) => _ioc(_read, 0x06, length);

  /// `EVIOCGLED(length)`: the keyboard's lights.
  static int ledRequest(int length) => _ioc(_read, 0x19, length);

  /// `EVIOCGKEY(length)`: the keys down on it now.
  static int keyStateRequest(int length) => _ioc(_read, 0x18, length);

  /// `EVIOCGBIT(type, length)`: the codes of [type] it has; type 0 for
  /// the types themselves.
  static int bitsRequest(int type, int length) =>
      _ioc(_read, 0x20 + type, length);

  /// `EVIOCGABS(axis)`: an axis's range and resolution (6 ints).
  static int absRequest(int axis) => _ioc(_read, 0x40 + axis, 24);

  /// `EVIOCGRAB`: only this file gets the device's events while set.
  static int get grabRequest => _ioc(_write, 0x90, 4);

  /// Whether bit [index] is set in [bits], as the kernel lays them out.
  static bool hasBit(List<int> bits, int index) {
    final byte = index ~/ 8;
    if (byte >= bits.length) {
      return false;
    }

    return bits[byte] & (1 << (index % 8)) != 0;
  }
}
