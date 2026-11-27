import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:ferret/wiring/cli_control.dart';
import 'package:flutter/services.dart';
import 'package:scripting/scripting.dart';

/// Runs what Tasker (Android) and Shortcuts (iOS) ask for, with the same
/// commands as `ferret-cli`. Tasker can't show an answer, so a request
/// that didn't work says why in a notice; Shortcuts shows the answer
/// itself.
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
  final Duration connectWait;
  final List<StreamSubscription<Object?>> _subscriptions = [];

  /// Starts listening on a phone. Does nothing on a computer, which has
  /// `ferret-cli` instead.
  static ScriptRequests? attach(
    FerretEngine engine, {
    bool headless = false,
    Duration bootTime = Duration.zero,
  }) {
    if (!Platform.isAndroid && !Platform.isIOS) {
      return null;
    }

    final requests = ScriptRequests(
      engine,
      CliControl.forEngine(engine),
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

  /// Runs [request] and answers like `ferret-cli --json` would.
  Future<Map<String, Object?>> run(ScriptRequest request) async {
    final waited = Stopwatch()..start();
    await _awaitConnected(request.device);
    waited.stop();
    final sent = Stopwatch()..start();
    final answer = {
      ...await _control.handle(request.command, request.arguments),
      'timings': {
        'boot_ms': bootTime.inMilliseconds,
        'connect_ms': waited.elapsedMilliseconds,
        'command_ms': sent.elapsedMilliseconds,
      },
    };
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

  /// Waits until [device], a name or an id, is connected, or any device
  /// when it is empty. Gives up quietly after [connectWait]: the command
  /// then says it isn't connected.
  Future<void> _awaitConnected(String device) async {
    bool matches(DeviceStatus status) {
      if (!status.isConnected) {
        return false;
      }

      if (device.isEmpty) {
        return true;
      }

      final name = _engine.displayNameOf(status.device.id);
      return status.device.id == device ||
          name.toLowerCase() == device.toLowerCase();
    }

    if (_engine.devices.any(matches)) {
      return;
    }

    unawaited(_engine.reconnectNow());
    try {
      await _engine.deviceChanges
          .firstWhere((devices) => devices.any(matches))
          .timeout(connectWait);
    } on TimeoutException {
      return;
    } on StateError {
      return;
    }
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

  static const _computerForms = {
    'FORM_FACTOR_LAPTOP',
    'FORM_FACTOR_DESKTOP',
    'FORM_FACTOR_SERVER',
  };

  /// Tells Shortcuts which devices it can offer in its device picker, and
  /// the widgets what to show: whether each is connected, and when it last
  /// was.
  void _shareDevices() {
    final devices = [
      for (final status in _engine.devices)
        {
          'id': status.device.id,
          'name': _engine.displayNameOf(status.device.id),
          'connected': status.isConnected,
          'computer': _computerForms.contains(status.device.formFactor.name),
          'seen_at': ?switch (status.isConnected) {
            true => DateTime.now().millisecondsSinceEpoch,
            false => status.device.lastSeen?.millisecondsSinceEpoch,
          },
        },
    ];
    unawaited(
      _shortcuts.invokeMethod<void>('setDevices', devices).catchError((_) {}),
    );
  }

  Future<void> dispose() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    _subscriptions.clear();
  }
}
