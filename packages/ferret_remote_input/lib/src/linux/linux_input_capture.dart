import 'dart:async';
import 'dart:convert';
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
  Process? _sessionSignals;

  /// Counts captures, so a lock check of one never ends the next.
  int _generation = 0;

  /// Goes up whenever the switch moves: a start, a stop, an end. Switch
  /// keys heard before act on nothing.
  int _epoch = 0;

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
          // Taken while a start is still settling: kept for when it has.
          if (_held case final held?) {
            held.addAll(events);
            return;
          }

          _events.add(events);
        // Home is always safe: at once, past the queue and its checks, and
        // whatever Next still waits there acts on nothing.
        case ('switch', final int key)
            when NativeSwitchKey.values[key] == NativeSwitchKey.home:
          _epoch++;
          _switchKeys.add(NativeSwitchKey.home);
        case ('switch', final int key):
          // Heard now, however long it waits behind the keys before it,
          // and for the switch as it stands now.
          final heardAt = DateTime.now();
          final epoch = _epoch;
          _switchQueue = _switchQueue.then(
            (_) => _switchKey(NativeSwitchKey.values[key], heardAt, epoch),
          );
        case ('ended', final int reason):
          _epoch++;
          _capturing = false;
          _lockWatch?.cancel();
          _sessionSignals?.kill();
          _sessionSignals = null;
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
    _held = null;
    for (final waiting in _waiting.values) {
      waiting.complete(null);
    }

    _waiting.clear();
    _sessionSignals?.kill();
    _sessionSignals = null;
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

  /// Switch keys, one after another in the order heard: a check that
  /// takes longer never lets an older key act after a newer one.
  Future<void> _switchQueue = Future.value();

  /// A key older than this, held up by the session check, acts on nothing:
  /// the switch it was pressed for has moved on.
  static const switchKeyFresh = Duration(seconds: 1);

  /// A switch key heard in a session in the background or locked is
  /// another person's keyboard: it starts nothing.
  Future<void> _switchKey(
    NativeSwitchKey key,
    DateTime heardAt,
    int epoch,
  ) async {
    if (await _sessionLocked()) {
      return;
    }

    // The switch moved on meanwhile, such as home with Ctrl+Alt+Esc: a key
    // pressed for where it was acts on nothing.
    if (epoch != _epoch ||
        DateTime.now().difference(heardAt) > switchKeyFresh) {
      return;
    }

    _switchKeys.add(key);
  }

  @override
  Future<Set<KeyModifier>?> start() async {
    // Only the session in front, unlocked, lends its keyboard.
    if (await _sessionLocked()) {
      return null;
    }

    // Everything taken from the start on is kept until it has settled,
    // then goes over in order after the modifiers held at the start: a
    // click while a keyboard waits, or a Shift let go of during the checks,
    // is neither lost nor out of step.
    _held = [];
    final bits = await _ask('start');
    if (bits is! int || bits < 0) {
      _held = null;
      // An answer too late would hold the devices with nobody to say so.
      unawaited(_ask('stop'));
      return null;
    }

    // The session may have changed while the reader took the devices: asked
    // again before anything goes over, it lets them go if so. A reader that
    // died meanwhile voids the start too.
    final reader = _reader;
    if (await _sessionLocked() || reader == null || reader != _reader) {
      _held = null;
      await _ask('stop');
      return null;
    }

    _capturing = true;
    _generation++;
    _epoch++;
    _watchLock(_generation);
    final held = _held ?? <NativeCapturedEvent>[];
    // After the caller has taken the start in, not before: it drops what
    // comes while it still asks. Until then, what the reader sends joins
    // the kept events, so a release never overtakes its press.
    Timer.run(() {
      if (identical(_held, held)) {
        _held = null;
      }

      if (held.isNotEmpty && _capturing) {
        _events.add(held);
      }
    });
    return {
      for (final modifier in KeyModifier.values)
        if (bits & modifier.bit != 0) modifier,
    };
  }

  /// What the reader took while a start settles; null outside one.
  List<NativeCapturedEvent>? _held;

  @override
  Future<void> stop() async {
    _epoch++;
    _capturing = false;
    _lockWatch?.cancel();
    _sessionSignals?.kill();
    _sessionSignals = null;
    await _ask('stop');
  }

  /// A lock screen takes input below the desktop, which a hold would keep
  /// from it: a locked session brings everything home, as on Windows.
  void _watchLock(int generation) {
    _lockWatch?.cancel();
    bool current() => _capturing && _generation == generation;
    unawaited(_followSession(generation, current));
    _lockWatch = Timer.periodic(lockCheckEvery, (timer) async {
      if (!current() || !await _sessionLocked()) {
        return;
      }

      // Asked before the capture stopped, it isn't this one's to end.
      if (!current()) {
        return;
      }

      timer.cancel();
      _capturing = false;
      await _ask('stop');
      // Only if no newer capture began while it stopped: its end isn't
      // this one's to tell.
      if (_generation == generation) {
        _ends.add(.locked);
      }
    });
  }

  /// logind's signals for this session, as they come: a lock or another
  /// user in front ends the capture at once, not at the next poll, which
  /// stays for when the signals can't be heard.
  Future<void> _followSession(int generation, bool Function() current) async {
    _sessionSignals?.kill();
    _sessionSignals = null;
    final path = await _run('gdbus', [
      'call',
      '--system',
      '--dest',
      'org.freedesktop.login1',
      '--object-path',
      '/org/freedesktop/login1',
      '--method',
      'org.freedesktop.login1.Manager.GetSession',
      'auto',
    ]);
    final objectPath = RegExp(r"'(/org/freedesktop/login1/session/[^']+)'")
        .firstMatch(path ?? '')
        ?.group(1);
    if (objectPath == null || !current()) {
      return;
    }

    try {
      final monitor = await Process.start('gdbus', [
        'monitor',
        '--system',
        '--dest',
        'org.freedesktop.login1',
        '--object-path',
        objectPath,
      ]);
      if (!current()) {
        monitor.kill();
        return;
      }

      _sessionSignals = monitor;
      unawaited(monitor.stderr.drain<void>());
      await for (final line
          in monitor.stdout
              .transform(utf8.decoder)
              .transform(
                const LineSplitter(),
              )) {
        if (!current()) {
          break;
        }

        if (sessionSignalRevokes(line)) {
          _capturing = false;
          _lockWatch?.cancel();
          await _ask('stop');
          if (_generation == generation) {
            _ends.add(.locked);
          }

          break;
        }
      }

      monitor.kill();
    } on Object {
      return;
    }
  }

  /// Whether a line of `gdbus monitor` on the session says it is locked
  /// now, or no longer in front.
  static bool sessionSignalRevokes(String line) =>
      line.contains('org.freedesktop.login1.Session.Lock ') ||
      line.contains("'LockedHint': <true>") ||
      line.contains("'Active': <false>");

  /// Locked, or no longer the session in front, such as when another user
  /// takes the seat: the keyboard is theirs then. logind's word, over D-Bus
  /// (the Flatpak may talk to login1), else from `loginctl` on the host.
  ///
  /// Unknown counts as locked: only a session logind says is unlocked and
  /// in front lends its keyboard.
  static Future<bool> _sessionLocked() async {
    final locked = await _sessionProperty('LockedHint');
    final active = await _sessionProperty('Active');
    return locked != false || active != true;
  }

  static Future<bool?> _sessionProperty(String name) async {
    final dbus = await _run('gdbus', [
      'call',
      '--system',
      '--dest',
      'org.freedesktop.login1',
      '--object-path',
      '/org/freedesktop/login1/session/auto',
      '--method',
      'org.freedesktop.DBus.Properties.Get',
      'org.freedesktop.login1.Session',
      name,
    ]);
    if (dbus != null) {
      return dbus.contains('true');
    }

    final session = switch (Platform.environment['XDG_SESSION_ID']) {
      final id? when id.isNotEmpty => id,
      _ => 'auto',
    };
    final loginctl = await _run('loginctl', [
      'show-session',
      session,
      '-p',
      name,
      '--value',
    ]);
    return switch (loginctl?.trim()) {
      'yes' => true,
      'no' => false,
      _ => null,
    };
  }

  /// What [command] printed, or null when it isn't there or failed.
  static Future<String?> _run(String command, List<String> arguments) async {
    try {
      final result = await Process.run(command, arguments);
      if (result.exitCode != 0) {
        return null;
      }

      return '${result.stdout}';
    } on Object {
      return null;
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

/// How long a start waits for every device to be held: the keys of the
/// switch come up well within it.
const _holdWithin = Duration(milliseconds: 1500);

/// How long it waits between looks at its commands with nothing open.
const _idle = Duration(milliseconds: 100);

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
  ({int id, int bits, DateTime until})? starting;
  DateTime? waitingSince;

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

  /// Devices stay open only while the setting is on or a capture runs.
  bool active() => state.switchKeysOn || state.capturing;

  void rest() {
    if (!active()) {
      reader.closeAll();
    }
  }

  commands.listen((message) {
    switch (message) {
      case ('access', final int id, _):
        reader.scan();
        final readable = reader.readable > 0;
        rest();
        reportFds();
        out.send(('reply', id, readable));
      case ('switchKeys', final int id, final bool on):
        state.switchKeysOn = on;
        rest();
        reportFds();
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
        // Without a keyboard to take, or with a pointer another program
        // holds, it would look away while input stays here.
        if (reader.readable == 0 || !reader.taken) {
          state.stop();
          reader.applyHolds();
          out.send(('reply', id, -1));
          return;
        }

        // The answer waits until every device is held, so nothing typed
        // lands here while the person is told it went.
        starting = (id: id, bits: bits, until: DateTime.now().add(_holdWithin));
      case ('stop', final int id, _):
        if (starting case final start?) {
          out.send(('reply', start.id, -1));
          starting = null;
        }

        state.stop();
        reader.applyHolds();
        flush();
        rest();
        reportFds();
        out.send(('reply', id, 0));
    }
  });

  try {
    while (true) {
      // One bad read or device never ends the reader: it holds the
      // keyboard and mouse.
      try {
        if (!active()) {
          // Nothing open: nothing to read.
          await Future<void>.delayed(_idle);
          continue;
        }

        reader.pump(_pumpMs);
        flush();
        if (starting case final start?) {
          final answer = switch ((
            state.capturing,
            reader.allHeld,
            DateTime.now().isAfter(start.until),
          )) {
            (false, _, _) => -1,
            // A keyboard gone meanwhile leaves "every device" empty.
            (true, true, _) when reader.taken => start.bits,
            (true, true, _) => -1,
            // Keys kept down past it: it would only take part of them.
            (true, false, true) => -1,
            (true, false, false) => null,
          };
          if (answer != null) {
            if (answer < 0) {
              state.stop();
              reader.applyHolds();
            }

            out.send(('reply', start.id, answer));
            starting = null;
          }
        }

        // A device plugged in while away with keys down would type here
        // while the switch says it went: past the start's wait, it ends.
        if (state.capturing && starting == null && !reader.allHeld) {
          waitingSince ??= DateTime.now();
        }

        if (!state.capturing || starting != null || reader.allHeld) {
          waitingSince = null;
        }

        final waitedTooLong = switch (waitingSince) {
          final since? => DateTime.now().difference(since) > _holdWithin,
          null => false,
        };

        // The last keyboard, or a pointer, went to another program.
        if (state.capturing && (!reader.taken || waitedTooLong)) {
          waitingSince = null;
          state.stop();
          reader.applyHolds();
          flush();
          out.send(('ended', NativeCaptureEnd.tapFailed.index));
        }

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
