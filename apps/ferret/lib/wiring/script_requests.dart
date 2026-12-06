import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret/wiring/android_widgets.dart';
import 'package:ferret/wiring/cli_control.dart';
import 'package:flutter/services.dart';
import 'package:scripting/scripting.dart';

/// Runs what Tasker (Android) and Shortcuts (iOS) ask for, with the same
/// commands as `ferret-cli`. Tasker can't show an answer, so a request
/// that didn't work says why in a notice; Shortcuts shows the answer
/// itself.
///
/// While Ferret is locked behind its PIN, only
/// [CliControl.phoneCommandsWhileLocked] run; everything else answers
/// `locked`.
class ScriptRequests {
  ScriptRequests(
    this._engine,
    this._control, {
    this.headless = false,
    this.bootTime = Duration.zero,
    this.connectWait = defaultConnectWait,
  });

  /// How long a request waits for its device to connect, which it does
  /// right after Ferret started for it.
  static const Duration defaultConnectWait = Duration(seconds: 8);

  static const MethodChannel _shortcuts = MethodChannel(
    'io.sofluffy.ferret/shortcuts',
  );

  final FerretEngine _engine;
  final CliControl _control;

  /// Running in an engine without a window, started only for Shortcuts:
  /// it stops when iOS's side asks.
  final bool headless;

  /// How long that engine took to start, for the timings iOS's side
  /// writes down.
  final Duration bootTime;

  /// How long a request waits for its device to connect.
  final Duration connectWait;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  String? _lastShared;
  final Set<String> _connected = {};
  final Map<String, DateTime> _leftAt = {};

  /// Starts listening on a phone. Does nothing on a computer, which has
  /// `ferret-cli` instead.
  static ScriptRequests? attach(
    FerretEngine engine, {
    required AppLockStatus? lock,
    bool headless = false,
    Duration bootTime = Duration.zero,
  }) {
    if (!Platform.isAndroid && !Platform.isIOS) {
      return null;
    }

    final requests = ScriptRequests(
      engine,
      controlFor(engine, lock: lock),
      headless: headless,
      bootTime: bootTime,
    );
    if (Platform.isAndroid) {
      requests._listenToTasker();
    }

    if (Platform.isIOS) {
      unawaited(requests._listenToShortcuts());
    }

    return requests;
  }

  /// The commands a phone's scripts run, held by [lock] like the app.
  static CliControl controlFor(
    FerretEngine engine, {
    required AppLockStatus? lock,
  }) => CliControl.forEngine(
    engine,
    isLocked: () => lock?.isLocked ?? false,
    allowedWhileLocked: CliControl.phoneCommandsWhileLocked,
  );

  /// Runs [request] and answers like `ferret-cli --json` would. While
  /// Ferret is paused it answers `paused` at once: nothing would connect.
  Future<Map<String, Object?>> run(ScriptRequest request) async {
    final answer = await _answer(request);
    if (answer['ok'] == true) {
      return answer;
    }

    printWarning(
      '${request.source.name} ${request.command} failed: '
      '${answer['error'] ?? answer['result']}',
    );
    if (request.source == .tasker) {
      _engine.feature<ScriptingFeature>()?.reportFailure(
        ScriptRequestFailure(
          request: request,
          error: '${answer['error'] ?? answer['result']}',
          deviceName: switch (answer['device']) {
            final String name => name,
            _ => request.device,
          },
        ),
      );
    }

    return answer;
  }

  Future<Map<String, Object?>> _answer(ScriptRequest request) async {
    if (!_engine.isRunning) {
      return {'ok': false, 'error': 'paused'};
    }

    final waited = Stopwatch()..start();
    await _awaitConnected(request.device);
    waited.stop();
    final sent = Stopwatch()..start();
    return {
      ...await _control.handle(request.command, request.arguments),
      'timings': {
        'boot_ms': bootTime.inMilliseconds,
        'connect_ms': waited.elapsedMilliseconds,
        'command_ms': sent.elapsedMilliseconds,
      },
    };
  }

  /// The scripting feature listens to Tasker from the first moment, so
  /// the request that started Ferret isn't lost; it runs them from here.
  void _listenToTasker() {
    _engine.feature<ScriptingFeature>()?.runRequestsWith(run);
  }

  Future<void> _listenToShortcuts() async {
    _shortcuts.setMethodCallHandler(_onShortcut);
    _subscriptions.add(_engine.deviceChanges.listen((_) => _shareDevices()));
    _shareDevices();
    try {
      await _shortcuts.invokeMethod<void>('ready');
    } on PlatformException catch (error) {
      printWarning('Shortcuts bridge is off', error);
    } on MissingPluginException {
      return;
    }
  }

  /// Waits until [device] is connected, or any device when it is empty,
  /// found the way every command finds it. A device that isn't paired, or
  /// a name that fits several, answers at once: the command says why.
  /// Gives up quietly after [connectWait], and the command then says it
  /// isn't connected.
  Future<void> _awaitConnected(String device) async {
    String? targetId;
    if (device.trim().isNotEmpty) {
      final found = _control.resolveDevice(device).device;
      if (found == null || found.isConnected) {
        return;
      }

      targetId = found.id;
    }

    bool ready(List<DeviceStatus> devices) => devices.any(
      (status) =>
          status.isConnected &&
          (targetId == null || status.device.id == targetId),
    );
    if (ready(_engine.devices)) {
      return;
    }

    _dial(targetId);
    try {
      await _engine.deviceChanges.firstWhere(ready).timeout(connectWait);
    } on TimeoutException {
      return;
    } on StateError {
      return;
    }
  }

  /// Dials [deviceId] at its last address, or every paired device when
  /// there is no one device to reach or no address for it.
  void _dial(String? deviceId) {
    final trusted = switch (deviceId) {
      final id? => _engine.trustStore[id],
      null => null,
    };
    if (trusted case TrustedDevice(
      lastHost: final host?,
      lastPort: final port?,
    )) {
      unawaited(_dialThenFallBack(trusted.id, host, port));
      return;
    }

    unawaited(_engine.reconnectNow());
  }

  /// Its last address first, joining the dial the engine may already
  /// have on its way there; when that didn't connect it, every way the
  /// engine knows, such as the VPN or an address it moved to.
  Future<void> _dialThenFallBack(String deviceId, String host, int port) async {
    try {
      await _engine.connect(host, port, expectedDeviceId: deviceId);
    } on Object catch (error) {
      printDebug('Last address of $deviceId failed: ${error.runtimeType}');
    }

    final connected = _engine.devices.any(
      (status) => status.device.id == deviceId && status.isConnected,
    );
    if (connected) {
      return;
    }

    await _engine.reconnectNow();
  }

  Future<Object?> _onShortcut(MethodCall call) async {
    if (call.method == 'shutdown' && headless) {
      await dispose();
      await _engine.shutdown();
      _shareDevices();
      return null;
    }

    if (call.method != 'run') {
      return null;
    }

    final request = switch (call.arguments) {
      final Map<Object?, Object?> map => ScriptRequest.fromMap(
        .shortcuts,
        map,
      ),
      _ => null,
    };
    if (request == null) {
      return {'ok': false, 'error': 'unknown_command'};
    }

    return run(request);
  }

  /// Tells Shortcuts which devices it can offer in its device picker, and
  /// the widgets what to show: whether each is connected, and when it last
  /// was. Only a list that changed goes out, since each one reloads the
  /// widgets and iOS limits how often that may happen.
  void _shareDevices() {
    final devices = devicesToShare();
    final shared = jsonEncode(devices);
    if (shared == _lastShared) {
      return;
    }

    _lastShared = shared;
    unawaited(
      _shortcuts.invokeMethod<void>('setDevices', devices).catchError((_) {}),
    );
  }

  /// The paired devices as Shortcuts and the widgets get them. `seen_at`
  /// is when a device that was connected left, or when it last connected.
  List<Map<String, Object?>> devicesToShare() {
    final statuses = _engine.devices;
    _noteDepartures(statuses);
    return [
      for (final status in statuses)
        {
          'id': status.device.id,
          'name': _engine.displayNameOf(status.device.id),
          'connected': status.isConnected,
          'computer': status.device.isComputer,
          'seen_at': ?AndroidWidgets.seenAt(
            lastSeen: status.device.lastSeen,
            leftAt: _leftAt[status.device.id],
          )?.millisecondsSinceEpoch,
        },
    ];
  }

  /// Notes when a device that was connected left: its last seen time is
  /// when it connected, and "Seen 5 min ago" counts from when it left.
  void _noteDepartures(List<DeviceStatus> statuses) {
    final now = DateTime.now();
    for (final status in statuses) {
      final id = status.device.id;
      if (status.isConnected) {
        _connected.add(id);
        continue;
      }

      if (_connected.remove(id)) {
        _leftAt[id] = now;
      }
    }
  }

  Future<void> dispose() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    _subscriptions.clear();
  }
}
