import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:ferret_remote_input/src/input_capture.dart';
import 'package:ferret_remote_input/src/keys/key_modifier.dart';
import 'package:ferret_remote_input/src/linux/linux.dart';
import 'package:ferret_remote_input/src/messages.g.dart';

/// Takes a Linux computer's own keyboard and mouse, on X11 and every
/// Wayland desktop alike: it reads them from `/dev/input` and holds them
/// with `EVIOCGRAB`, as rkvm does, in an isolate of its own so a blocking
/// read never touches the app. Ctrl+Alt+Esc lets go right there. Needs
/// read access to the devices: the `input` group.
class LinuxInputCapture implements InputCapture {
  factory LinuxInputCapture({String directory = '/dev/input'}) =>
      _instance ??= LinuxInputCapture._(directory);

  LinuxInputCapture._(this._directory);

  /// One per app: the devices can only be held once.
  static LinuxInputCapture? _instance;

  /// How long an answer from the reader may take.
  static const answerTimeout = Duration(seconds: 3);

  final String _directory;
  final StreamController<List<NativeCapturedEvent>> _events = .broadcast(
    sync: true,
  );
  final StreamController<NativeSwitchKey> _switchKeys = .broadcast();
  final StreamController<NativeCaptureEnd> _ends = .broadcast();
  final Map<int, Completer<Object?>> _waiting = {};
  Future<SendPort>? _reader;
  int _nextRequest = 0;

  /// The reader's open devices: if it dies, closing them here lets the
  /// kernel give the keyboard and mouse back.
  List<int> _readerFds = const [];
  bool _capturing = false;
  Timer? _lockWatch;

  /// How often a capture checks the session isn't locked.
  static const lockCheckEvery = Duration(seconds: 2);

  Future<SendPort> _start() => _reader ??= _spawn();

  Future<SendPort> _spawn() async {
    final layout = await KeyboardLayout.detect();
    final replies = ReceivePort();
    final exits = ReceivePort();
    final commands = Completer<SendPort>();
    exits.listen((_) {
      exits.close();
      replies.close();
      _readerDied();
    });
    replies.listen((message) {
      switch (message) {
        case final SendPort port:
          commands.complete(port);
        case ('fds', final List<int> fds):
          _readerFds = fds;
        case ('reply', final int id, final Object? value):
          _waiting.remove(id)?.complete(value);
        case ('events', final List<NativeCapturedEvent> events):
          _events.add(events);
        case ('switch', final int key):
          _switchKeys.add(NativeSwitchKey.values[key]);
        case ('ended', final int reason):
          _capturing = false;
          _lockWatch?.cancel();
          _ends.add(NativeCaptureEnd.values[reason]);
      }
    });
    await Isolate.spawn(
      _readerMain,
      (replies.sendPort, layout, _directory),
      debugName: 'ferret keyboard and mouse',
      onExit: exits.sendPort,
      onError: exits.sendPort,
    );
    return commands.future;
  }

  /// The reader stopped, which it never does on its own: what it held is
  /// let go of here, and the next ask starts a new one.
  void _readerDied() {
    final syscalls = FfiEvdevSyscalls();
    for (final fd in _readerFds) {
      // Only if it still is an input device: the reader may have closed it,
      // and the number gone to something else.
      try {
        final target = Link('/proc/self/fd/$fd').targetSync();
        if (target.startsWith('/dev/input/event')) {
          syscalls.close(fd);
        }
      } on FileSystemException {
        continue;
      }
    }

    _readerFds = const [];
    _reader = null;
    for (final waiting in _waiting.values) {
      waiting.complete(null);
    }

    _waiting.clear();
    if (_capturing) {
      _capturing = false;
      _lockWatch?.cancel();
      _ends.add(.tapFailed);
    }
  }

  Future<Object?> _ask(String command, [Object? value]) async {
    final port = await _start();
    final id = _nextRequest++;
    final answer = Completer<Object?>();
    _waiting[id] = answer;
    port.send((command, id, value));
    return answer.future.timeout(
      answerTimeout,
      onTimeout: () {
        _waiting.remove(id);
        return null;
      },
    );
  }

  /// Reading the devices is all it needs: Input Monitoring stands for it,
  /// Accessibility is always there.
  @override
  Future<CaptureAccess> access() async {
    final readable = await _ask('access');
    return CaptureAccess(
      inputMonitoring: readable == true,
      accessibility: true,
    );
  }

  /// No system prompt: the person joins the `input` group themselves.
  @override
  Future<CaptureAccess> requestAccess() => access();

  @override
  Future<void> openAccessSettings() async {}

  @override
  Future<bool> secureInputOn() async => false;

  @override
  Future<bool> setSwitchKeys({required bool enabled}) async {
    await _ask('switchKeys', enabled);
    return true;
  }

  @override
  Future<Set<KeyModifier>?> start() async {
    final bits = await _ask('start');
    if (bits is! int || bits < 0) {
      // An answer too late would hold the devices with nobody to say so.
      unawaited(_ask('stop'));
      return null;
    }

    _capturing = true;
    _watchLock();
    return {
      for (final modifier in KeyModifier.values)
        if (bits & modifier.bit != 0) modifier,
    };
  }

  @override
  Future<void> stop() async {
    _capturing = false;
    _lockWatch?.cancel();
    await _ask('stop');
  }

  /// A lock screen takes input below the desktop, which a hold would keep
  /// from it: a locked session brings everything home, as on Windows.
  void _watchLock() {
    _lockWatch?.cancel();
    _lockWatch = Timer.periodic(lockCheckEvery, (_) async {
      if (!_capturing || !await _sessionLocked()) {
        return;
      }

      _lockWatch?.cancel();
      _capturing = false;
      await _ask('stop');
      _ends.add(.locked);
    });
  }

  static Future<bool> _sessionLocked() async {
    final session = switch (Platform.environment['XDG_SESSION_ID']) {
      final id? when id.isNotEmpty => id,
      _ => 'auto',
    };
    try {
      final result = await Process.run('loginctl', [
        'show-session',
        session,
        '-p',
        'LockedHint',
        '--value',
      ]);
      return '${result.stdout}'.trim() == 'yes';
    } on Object {
      return false;
    }
  }

  @override
  Stream<List<NativeCapturedEvent>> get events => _events.stream;

  @override
  Stream<NativeSwitchKey> get switchKeys => _switchKeys.stream;

  @override
  Stream<NativeCaptureEnd> get ends => _ends.stream;
}

/// How long the reader waits for input before it looks at its commands.
const _pumpMs = 20;

/// How often it looks for keyboards and mice plugged in or out.
const _scanEvery = Duration(seconds: 2);

Future<void> _readerMain((SendPort, KeyboardLayout, String) start) async {
  final (out, layout, directory) = start;
  final commands = ReceivePort();
  out.send(commands.sendPort);

  final state = EvdevCaptureState(text: XkbKeyText.open(layout));
  final reader = EvdevReader(
    FfiEvdevSyscalls(),
    state,
    directory: directory,
  )..scan();
  var lastScan = DateTime.now();
  var sentFds = <int>[];

  void reportFds() {
    final fds = reader.fds;
    if (fds.length != sentFds.length || !fds.every(sentFds.contains)) {
      sentFds = fds;
      out.send(('fds', fds));
    }
  }

  reportFds();

  void flush() {
    final events = state.take();
    if (events.isNotEmpty) {
      out.send(('events', events));
    }

    for (final key in state.takeSwitchKeys()) {
      out.send(('switch', key.index));
    }

    if (state.takeEnded() case final reason?) {
      out.send(('ended', reason.index));
    }
  }

  commands.listen((message) {
    switch (message) {
      case ('access', final int id, _):
        reader.scan();
        reportFds();
        out.send(('reply', id, reader.readable > 0));
      case ('switchKeys', final int id, final bool on):
        state.switchKeysOn = on;
        out.send(('reply', id, true));
      case ('start', final int id, _):
        reader.scan();
        reportFds();
        if (reader.readable == 0) {
          out.send(('reply', id, -1));
          return;
        }

        reader.prepareStart();
        reportFds();
        final bits = state.start();
        reader.applyHolds();
        reportFds();
        // Without a keyboard to take, such as one another program holds,
        // it would look away while typing stays here.
        if (reader.readable == 0 || !reader.keyboardTaken) {
          state.stop();
          reader.applyHolds();
          out.send(('reply', id, -1));
          return;
        }

        out.send(('reply', id, bits));
      case ('stop', final int id, _):
        state.stop();
        reader.applyHolds();
        flush();
        out.send(('reply', id, 0));
    }
  });

  try {
    while (true) {
      // One bad read or device never ends the reader: it holds the
      // keyboard and mouse.
      try {
        reader.pump(_pumpMs);
        flush();
        if (DateTime.now().difference(lastScan) > _scanEvery) {
          reader.scan();
          reportFds();
          lastScan = DateTime.now();
        }
      } on Object {
        state.stop();
        reader.applyHolds();
        out.send(('ended', NativeCaptureEnd.tapFailed.index));
      }

      // Lets the commands in.
      await Future<void>.delayed(Duration.zero);
    }
  } finally {
    reader.closeAll();
  }
}
