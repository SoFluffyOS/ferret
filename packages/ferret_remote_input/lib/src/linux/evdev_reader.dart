import 'dart:io';
import 'dart:typed_data';

import 'package:ferret_remote_input/src/linux/linux.dart';

/// The keyboards and pointers in `/dev/input`, read and, while capturing,
/// held: `EVIOCGRAB` makes this the only reader of a device, so the
/// desktop no longer sees it. Feeds an [EvdevCaptureState] and does the
/// holds it asks for. Leaves out Ferret's own virtual device, whose input
/// came from another computer.
class EvdevReader {
  EvdevReader(
    this._syscalls,
    this.state, {
    this.directory = '/dev/input',
    List<String> Function(String directory)? list,
    DateTime? Function(String path)? changedAt,
    String? Function(String path)? seatOf,
    String? seat,
    bool Function()? isOneSeat,
    EvdevKind? Function(String path)? sysfsKind,
  }) : _list = list ?? _eventFiles,
       _sysfsKind = sysfsKind ?? sysfsKindOf,
       _changedAt = changedAt ?? _statChanged,
       _seatOf = seatOf ?? udevSeat,
       _isOneSeat = isOneSeat ?? oneSeat,
       seat = seat ?? _sessionSeat;

  final EvdevKind? Function(String path) _sysfsKind;

  /// What the device at [path] is, from the capability bitmaps sysfs shows
  /// anyone: hex words, most significant first, each a C `long`.
  static EvdevKind? sysfsKindOf(String path) {
    final name = path.split('/').last;
    final base = '/sys/class/input/$name/device';
    try {
      final deviceName = File('$base/name').readAsStringSync().trim();
      if (deviceName == UinputDevice.deviceName ||
          deviceName.startsWith('ydotoold')) {
        return null;
      }

      List<int> bits(String file) =>
          bitsFromSysfs(File('$base/capabilities/$file').readAsStringSync());
      return EvdevKind.of(
        types: bits('ev'),
        keys: bits('key'),
        relative: bits('rel'),
        absolute: bits('abs'),
      );
    } on FileSystemException {
      return null;
    }
  }

  static final _byteMask = BigInt.from(0xff);

  /// A sysfs capability bitmap as bytes, least significant first, as the
  /// ioctls give them.
  static List<int> bitsFromSysfs(String text, {int wordBytes = 8}) {
    final words = text.trim().split(RegExp(r'\s+')).reversed;
    return [
      for (final word in words)
        for (var byte = 0; byte < wordBytes; byte++)
          // Masked while still a BigInt: toInt() clamps a word with its top
          // bit set, which would make up bits.
          ((BigInt.parse(word, radix: 16) >> (byte * 8)) & _byteMask).toInt(),
    ];
  }

  /// The seat of this session, whose devices are its own.
  final String seat;
  final String? Function(String path) _seatOf;

  static String get _sessionSeat => switch (Platform.environment['XDG_SEAT']) {
    final seat? when seat.isNotEmpty => seat,
    _ => 'seat0',
  };

  /// The seat udev gave the device at [path]: `seat0` unless it says.
  /// Null when its udev data can't be read: not the same as `seat0`.
  static String? udevSeat(String path) {
    try {
      final name = path.split('/').last;
      final number = File('/sys/class/input/$name/dev').readAsStringSync();
      final data = File('/run/udev/data/c${number.trim()}').readAsLinesSync();
      for (final line in data) {
        if (line.startsWith('E:ID_SEAT=')) {
          return line.substring('E:ID_SEAT='.length);
        }
      }
    } on FileSystemException {
      return null;
    }

    return 'seat0';
  }

  /// Whether this computer has one seat only, so a device whose seat can't
  /// be read is this session's: from systemd's seat list, else logind's.
  /// Not known counts as several.
  static bool oneSeat() {
    try {
      final seats = Directory('/run/systemd/seats').listSync();
      return seats.length == 1;
    } on FileSystemException {
      try {
        final result = Process.runSync('gdbus', [
          'call',
          '--system',
          '--dest',
          'org.freedesktop.login1',
          '--object-path',
          '/org/freedesktop/login1',
          '--method',
          'org.freedesktop.login1.Manager.ListSeats',
        ]);
        if (result.exitCode != 0) {
          return false;
        }

        return RegExp(r"'seat[^']*'").allMatches('${result.stdout}').length ==
            1;
      } on Object {
        return false;
      }
    }
  }

  /// The seat of the device at [path], or null when it can't be told.
  /// Only one seat is remembered: a lookup that failed is tried again.
  String? _seatOfDevice(String path) {
    if (_seatOf(path) case final seat?) {
      return seat;
    }

    if (_oneSeat != true) {
      _oneSeat = _isOneSeat();
    }

    return switch (_oneSeat) {
      true => 'seat0',
      _ => null,
    };
  }

  final bool Function() _isOneSeat;
  bool? _oneSeat;

  final EvdevSyscalls _syscalls;
  final EvdevCaptureState state;
  final String directory;
  final List<String> Function(String directory) _list;

  final Map<String, _Open> _open = {};
  int _nextId = 1;

  /// Input devices this process may not read: the person isn't in the
  /// `input` group yet.
  int denied = 0;

  /// Keyboards and pointers of this seat it may not read: a capture would
  /// leave them here.
  int deniedInputs = 0;

  /// Keyboards and pointers it reads.
  int get readable => _open.length;

  /// Opens devices that appeared and forgets those that went.
  void scan() {
    final paths = _list(directory).toSet();
    for (final path in [..._open.keys]) {
      if (!paths.contains(path)) {
        _forget(path);
      }
    }

    denied = 0;
    deniedInputs = 0;
    for (final path in paths) {
      if (_open.containsKey(path)) {
        continue;
      }

      // The kernel reuses event numbers: a skipped path is looked at again
      // once its node changed, such as a keyboard where a headset was.
      final changed = _changedAt(path);
      if (_skipped[path] case final skippedAt? when skippedAt == changed) {
        continue;
      }

      _skipped.remove(path);
      _openDevice(path, changed);
    }

    _skipped.removeWhere((path, _) => !paths.contains(path));
  }

  /// Devices that aren't keyboards or pointers, by when their node was
  /// made, not opened again.
  final Map<String, DateTime?> _skipped = {};

  final DateTime? Function(String path) _changedAt;

  static DateTime? _statChanged(String path) {
    final stat = FileStat.statSync(path);
    if (stat.type == FileSystemEntityType.notFound) {
      return null;
    }

    return stat.changed;
  }

  void _openDevice(String path, DateTime? changed) {
    final fd = _syscalls.openRead(path);
    if (fd < 0) {
      denied++;
      // Unreadable, it may still be a keyboard of this seat that would go
      // on typing here: sysfs says what it is without opening it.
      if (_seatOfDevice(path) == seat && _sysfsKind(path) != null) {
        deniedInputs++;
      }

      return;
    }

    // Another seat's keyboard is another person's: never this one's to lend.
    // Known to be another seat's: left alone for good. Not known yet: left
    // alone for now, looked at again next scan.
    final deviceSeat = _seatOfDevice(path);
    if (deviceSeat != seat) {
      _syscalls.close(fd);
      if (deviceSeat != null) {
        _skipped[path] = changed;
      }

      return;
    }

    final name = _string(_syscalls.ioctlRead(fd, Evdev.nameRequest(256), 256));
    final kind = switch (name) {
      // Input another computer sends here, through Ferret's own device or
      // ydotool's: it never goes on to a third.
      UinputDevice.deviceName => null,
      _ when name.startsWith('ydotoold') => null,
      _ => EvdevKind.of(
        types: _bits(fd, 0, 4),
        keys: _bits(fd, Evdev.keyType, Evdev.keyMax ~/ 8 + 1),
        relative: _bits(fd, Evdev.relType, Evdev.relMax ~/ 8 + 1),
        absolute: _bits(fd, Evdev.absType, Evdev.absMax ~/ 8 + 1),
      ),
    };
    if (kind == null) {
      _syscalls.close(fd);
      _skipped[path] = changed;
      return;
    }

    final id = _nextId++;
    final relative = _bits(fd, Evdev.relType, Evdev.relMax ~/ 8 + 1);
    state.addDevice(
      id,
      kind,
      down: _keysDown(fd) ?? const {},
      hiResWheel: Evdev.hasBit(relative, Evdev.relWheelHiRes),
      touchScale: _touchScale(fd),
    );
    _open[path] = _Open(id, fd, kind);
  }

  /// Touchpad units to pixels: about 4 pixels per millimetre, like a
  /// pointer at its default speed.
  double _touchScale(int fd) {
    final info = _syscalls.ioctlRead(fd, Evdev.absRequest(Evdev.absX), 24);
    if (info == null) {
      return 0.1;
    }

    final resolution = ByteData.sublistView(info).getInt32(20, Endian.host);
    if (resolution <= 0) {
      return 0.1;
    }

    return 4 / resolution;
  }

  /// The keys down on [fd] now, or null when the kernel didn't say: not
  /// the same as none.
  Set<int>? _keysDown(int fd) {
    const length = Evdev.keyMax ~/ 8 + 1;
    final bits = _syscalls.ioctlRead(
      fd,
      Evdev.keyStateRequest(length),
      length,
    );
    if (bits == null) {
      return null;
    }

    return {
      for (var code = 0; code <= Evdev.keyMax; code++)
        if (Evdev.hasBit(bits, code)) code,
    };
  }

  /// Before a capture: what came before it goes in first, as the desktop
  /// had it, then every device says what is down, and the layout takes the
  /// keyboard's lock lights.
  void prepareStart() {
    // A hold another program had last time may be free now.
    for (final open in _open.values) {
      open.grabFailed = false;
    }

    pump(0);
    var caps = false;
    var num = false;
    for (final open in _open.values) {
      if (_keysDown(open.fd) case final down?) {
        state.resync(open.id, down);
      }

      final leds = _syscalls.ioctlRead(open.fd, Evdev.ledRequest(8), 8);
      if (leds != null) {
        caps = caps || Evdev.hasBit(leds, Evdev.ledCapsLock);
        num = num || Evdev.hasBit(leds, Evdev.ledNumLock);
      }
    }

    state.syncLocks(caps: caps, num: num);
  }

  /// The capability bits for [type].
  List<int> _bits(int fd, int type, int length) =>
      _syscalls.ioctlRead(fd, Evdev.bitsRequest(type, length), length) ??
      Uint8List(length);

  void _forget(String path) {
    final open = _open.remove(path);
    if (open == null) {
      return;
    }

    state.removeDevice(open.id);
    _syscalls.close(open.fd);
  }

  /// Waits up to [timeoutMs] for input, feeds what came to the state, and
  /// holds or lets go of devices as it says.
  void pump(int timeoutMs) {
    final opened = [..._open.entries];
    _resync();
    if (opened.isEmpty) {
      sleep(Duration(milliseconds: timeoutMs));
      return;
    }

    final ready = _syscalls.poll([
      for (final entry in opened) entry.value.fd,
    ], timeoutMs);
    final eventSize = _syscalls.longSize * 2 + 8;
    for (var index = 0; index < opened.length; index++) {
      final MapEntry(key: path, value: open) = opened[index];
      if (ready[index] < 0) {
        _forget(path);
        continue;
      }

      if (ready[index] == 0) {
        continue;
      }

      final bytes = _syscalls.read(open.fd, eventSize * 64);
      // The kernel dropped events: what is down is asked again.
      if (_feed(open.id, bytes, eventSize)) {
        _resyncing.add(open.id);
      }
    }

    _resync();
    applyHolds();
  }

  /// Devices that dropped events and still need asking what is down: a
  /// query that fails is tried again every pump, quiet ones too.
  final Set<int> _resyncing = {};

  void _resync() {
    for (final open in _open.values) {
      if (!_resyncing.contains(open.id)) {
        continue;
      }

      if (_keysDown(open.fd) case final down?) {
        state.resync(open.id, down);
        _resyncing.remove(open.id);
      }
    }
  }

  /// Feeds [bytes] to the state; true when they say events were dropped.
  bool _feed(int id, Uint8List bytes, int eventSize) {
    var dropped = false;
    final data = ByteData.sublistView(bytes);
    final longSize = _syscalls.longSize;
    for (
      var offset = 0;
      offset + eventSize <= bytes.length;
      offset += eventSize
    ) {
      final seconds = switch (longSize) {
        8 => data.getInt64(offset, Endian.host),
        _ => data.getInt32(offset, Endian.host),
      };
      final micros = switch (longSize) {
        8 => data.getInt64(offset + 8, Endian.host),
        _ => data.getInt32(offset + 4, Endian.host),
      };
      final at = longSize * 2 + offset;
      final type = data.getUint16(at, Endian.host);
      final code = data.getUint16(at + 2, Endian.host);
      if (type == Evdev.synType && code == Evdev.synDropped) {
        dropped = true;
        continue;
      }

      state.handle(
        id,
        type,
        code,
        data.getInt32(at + 4, Endian.host),
        Duration(seconds: seconds, microseconds: micros),
      );
    }

    return dropped;
  }

  /// Holds what the state wants held, and only that. A device counts as
  /// held only once the kernel says nothing is down on it: a key that went
  /// down before the hold, the desktop saw, so it waits for it again.
  void applyHolds() {
    final wanted = state.held;
    for (final open in _open.values) {
      final hold = wanted.contains(open.id);
      if (hold == open.grabbed) {
        continue;
      }

      if (!hold) {
        _grab(open, on: false);
        continue;
      }

      if (!_grab(open, on: true)) {
        open.grabFailed = true;
        continue;
      }

      open.grabFailed = false;
      // Unknown is not "nothing down": let go and try again next time.
      final down = _keysDown(open.fd);
      if (down == null || !state.confirmHeld(open.id, down)) {
        _grab(open, on: false);
      }
    }
  }

  /// Whether every keyboard and pointer is held, or waits for its keys to
  /// come up: one left here would type or click here while the person is
  /// told it went to the other computer.
  /// Only what the capture really has counts: a hold the kernel
  /// confirmed, or one waiting for keys down before it, not one tried and
  /// let go of because the kernel wouldn't say what was down.
  /// And every keyboard, not one of several: the others would keep
  /// typing here while the person is told the keyboard went.
  bool get taken =>
      deniedInputs == 0 &&
      _open.values.any((open) => open.kind == EvdevKind.keyboard) &&
      _open.values.every(_has);

  /// Every device held, none still waiting.
  bool get allHeld => _open.values.every((open) => state.isHeld(open.id));

  bool _has(_Open open) => !open.grabFailed && state.heldOrWaiting(open.id);

  bool _grab(_Open open, {required bool on}) {
    final value = switch (on) {
      true => 1,
      false => 0,
    };
    if (_syscalls.ioctlValue(open.fd, Evdev.grabRequest, value) < 0) {
      return false;
    }

    open.grabbed = on;
    return true;
  }

  /// The open file descriptors, to close from elsewhere if this reader
  /// dies.
  List<int> get fds => [for (final open in _open.values) open.fd];

  /// Lets go of every device and closes them.
  void closeAll() {
    state.stop();
    applyHolds();
    for (final path in [..._open.keys]) {
      _forget(path);
    }
  }

  static List<String> _eventFiles(String directory) {
    try {
      return [
        for (final entity in Directory(directory).listSync())
          if (entity.path.split('/').last.startsWith('event')) entity.path,
      ];
    } on FileSystemException {
      return const [];
    }
  }

  static String _string(Uint8List? bytes) {
    if (bytes == null) {
      return '';
    }

    final end = bytes.indexOf(0);
    return String.fromCharCodes(switch (end) {
      -1 => bytes,
      _ => bytes.sublist(0, end),
    });
  }
}

class _Open {
  _Open(this.id, this.fd, this.kind);

  final int id;
  final int fd;
  final EvdevKind kind;
  bool grabbed = false;

  /// The last hold failed: another program holds it.
  bool grabFailed = false;
}
