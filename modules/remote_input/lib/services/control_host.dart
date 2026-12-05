import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/remote_input.dart';
import 'package:remote_input/models/models.dart';
import 'package:remote_input/services/input_codec.dart';

/// This computer's side of remote input: asks its owner the first time a
/// device wants control, lets one device control it at a time, injects its
/// input, and writes an audit line when it ends. Stop cuts it off at once.
class ControlHost {
  ControlHost({
    required FeatureHost host,
    required String featureId,
    required InputInjector injector,
    required RemoteInputSettings settings,
    ScreenLocker? locker,
    DateTime Function()? clock,
    this.consentTimeout = const Duration(seconds: 60),
    this.idleTimeout = const Duration(minutes: 10),
    this.denyCooldown = const Duration(seconds: 30),
    this.lockInterval = const Duration(seconds: 10),
    this.lockAskGap = const Duration(seconds: 30),
    this.injectTimeout = const Duration(milliseconds: 1500),
    this.controllerSilence = const Duration(seconds: 3),
  }) : _host = host,
       _featureId = featureId,
       _injector = injector,
       _locker = locker ?? const UnsupportedScreenLocker(),
       _settings = settings,
       _clock = clock ?? DateTime.now;

  /// How long the owner has to answer before the request is denied.
  final Duration consentTimeout;

  /// Control ends on its own after this long without any input.
  final Duration idleTimeout;

  /// After "Don't allow", the same device is turned away this long, so it
  /// can't flood the owner with prompts.
  final Duration denyCooldown;

  /// One device locks this computer at most once in this long, the same
  /// limit as Actions' Lock.
  final Duration lockInterval;

  /// A device not allowed to lock brings the owner's question up at most
  /// once in this long, so it can't fill the screen with prompts.
  final Duration lockAskGap;

  /// How long one injection may take. A call past it is stuck: input after
  /// it is dropped rather than queued, except releases, and control ends
  /// when it stays stuck as long again. A Windows modal loop that blocks
  /// Dart itself stops these timers too; the controller's own ping is what
  /// ends control then.
  final Duration injectTimeout;

  /// Keys and buttons held down are let go after this long without hearing
  /// from a controller that says it is there while it holds something
  /// ([InputCodec.heartbeatVersion]). Older controllers don't, so what
  /// they hold stays held.
  final Duration controllerSilence;

  /// "Not controlling" answers to stray input, at most this often.
  static const _strayNoticeGap = Duration(seconds: 1);

  /// Moves and scrolls that waited longer than this to be injected are
  /// dropped: replaying them would fling the pointer.
  static const _staleMotion = Duration(milliseconds: 500);

  /// Injections in a row that fail or run late before control ends.
  static const _maxTroubles = 3;

  final FeatureHost _host;
  final String _featureId;
  final InputInjector _injector;
  final ScreenLocker _locker;
  final RemoteInputSettings _settings;
  final DateTime Function() _clock;
  final StreamController<void> _changes = .broadcast();
  final Map<String, DateTime> _deniedUntil = {};
  final Map<String, DateTime> _strayNoticeAt = {};
  final Map<String, DateTime> _lockedAt = {};

  /// Devices whose lock is running right now: a second request meanwhile
  /// is busy, so two at once can't both pass [lockInterval].
  final Set<String> _locking = {};
  final Map<String, DateTime> _lockAskedAt = {};

  InjectorStatus _status = const .unavailable(.failed);
  ConsentRequest? _pending;
  Completer<LockResult>? _lockAnswer;
  ActiveControl? _active;
  PermissionAsk? _permissionAsk;
  ControlRecord? _lastRecord;
  Timer? _consentTimer;
  Timer? _idleTimer;
  DateTime _lastInputAt = DateTime.fromMillisecondsSinceEpoch(0);
  Future<void> _injecting = Future.value();

  /// Advances when history is cleared, so a control still ending then
  /// doesn't write its record back.
  int _historyGeneration = 0;

  /// What this side sent down and hasn't let go yet.
  final HeldInput _held = HeldInput();

  /// An injection past [injectTimeout] that hasn't returned yet.
  Future<void>? _stuck;
  Timer? _stallTimer;
  final List<InputAction> _waitingReleases = [];
  int _troubles = 0;
  Timer? _silenceTimer;
  DateTime _heardAt = DateTime.fromMillisecondsSinceEpoch(0);

  /// The version each device asked in, until its control starts.
  final Map<String, int> _askedVersions = {};
  bool _controllerBeats = false;

  /// Whether this computer can lock its screen for another device.
  bool get canLock => _locker.isSupported;

  /// Whether input can be injected, as last checked.
  InjectorStatus get status => _status;

  /// Being controlled is on and worked before, and input can't be injected
  /// now, such as after the system access was taken away. False when it
  /// was simply never set up.
  bool get lostAccess =>
      _settings.enabled && _settings.hadAccess && !_status.isReady;

  /// A device waiting for the owner's answer.
  ConsentRequest? get pending => _pending;

  /// The device controlling this computer right now.
  ActiveControl? get active => _active;

  /// A device asked while the system permission was missing.
  PermissionAsk? get permissionAsk => _permissionAsk;

  /// The most recent time of being controlled since the app started, until
  /// dismissed.
  ControlRecord? get lastRecord => _lastRecord;

  Stream<void> get changes => _changes.stream;

  Future<void> start() async {
    await refreshStatus();
  }

  Future<InjectorStatus> refreshStatus() async {
    final previous = _status;
    final asked = _permissionAsk != null;
    try {
      _status = await _injector.status();
    } on Object catch (error) {
      printWarning('Could not check remote input access', error);
      _status = const .unavailable(.failed);
    }

    if (_status.isReady) {
      _permissionAsk = null;
    }

    _rememberAccess();
    if (_status != previous || (asked && _permissionAsk == null)) {
      _emit();
    }

    return _status;
  }

  /// Shows the system prompt where there is one. macOS shows it only the
  /// first time, so when access is still off, opens the settings page.
  Future<InjectorStatus> requestAccess() async {
    try {
      _status = await _injector.requestAccess();
      if (_status.state == .needsPermission) {
        await _injector.openAccessSettings();
      }
    } on Object catch (error) {
      printWarning('Could not ask for remote input access', error);
    }

    _rememberAccess();
    _emit();
    return _status;
  }

  Future<void> openAccessSettings() => _injector.openAccessSettings();

  /// Answers a device asking for control: grant, deny, or "asking the
  /// owner" with the answer sent later.
  Future<GeneratedMessage> onRequest(
    Session session,
    ControlRequest request,
  ) async {
    final deviceId = session.remoteDeviceId;
    final deviceName = _host.displayNameOf(deviceId);

    if (request.version > InputCodec.protocolVersion) {
      return ControlDeny(reason: .DENY_REASON_VERSION);
    }

    _askedVersions[deviceId] = request.version;

    if (!_settings.enabled) {
      return ControlDeny(reason: .DENY_REASON_TURNED_OFF);
    }

    final status = await refreshStatus();
    if (status.state == .unavailable) {
      return ControlDeny(reason: .DENY_REASON_UNSUPPORTED);
    }

    if (status.state == .needsPermission) {
      _permissionAsk = PermissionAsk(
        deviceId: deviceId,
        deviceName: deviceName,
        askedAt: _clock(),
      );
      _emit();
      return ControlDeny(reason: .DENY_REASON_NEEDS_PERMISSION);
    }

    if (_active case final active?) {
      if (active.deviceId == deviceId) {
        return ControlGrant(
          version: InputCodec.protocolVersion,
          always: active.always,
        );
      }

      return ControlDeny(reason: .DENY_REASON_BUSY);
    }

    if (_pending case final pending?) {
      if (pending.deviceId == deviceId && pending.isControl) {
        return ControlPending(timeoutSeconds: _secondsLeft(pending));
      }

      return ControlDeny(reason: .DENY_REASON_BUSY);
    }

    if (_settings.isAlwaysAllowed(deviceId)) {
      _activate(deviceId, deviceName, always: true);
      return ControlGrant(version: InputCodec.protocolVersion, always: true);
    }

    final deniedUntil = _deniedUntil[deviceId];
    if (deniedUntil != null && _clock().isBefore(deniedUntil)) {
      return ControlDeny(reason: .DENY_REASON_DENIED);
    }

    final pending = ConsentRequest(
      deviceId: deviceId,
      deviceName: deviceName,
      askedAt: _clock(),
      kind: switch (request.mode) {
        .CONTROL_MODE_SCREEN => .screen,
        _ => .control,
      },
    );
    _pending = pending;
    _consentTimer = Timer(consentTimeout, () => _onConsentTimeout(pending));
    _emit();
    return ControlPending(timeoutSeconds: consentTimeout.inSeconds);
  }

  /// The owner's answer to [pending].
  Future<void> answer(ConsentChoice choice) async {
    final pending = _pending;
    if (pending == null) {
      return;
    }

    if (pending.kind == .lock) {
      await _answerLock(pending, choice);
      return;
    }

    _clearPending();
    final deviceId = pending.deviceId;
    switch (choice) {
      case .deny:
        _deniedUntil[deviceId] = _clock().add(denyCooldown);
        _emit();
        await _send(deviceId, ControlDeny(reason: .DENY_REASON_DENIED));
      case .allowOnce:
        _activate(deviceId, pending.deviceName, always: false);
        await _send(
          deviceId,
          ControlGrant(version: InputCodec.protocolVersion),
        );
      case .always:
        await _settings.allow(deviceId);
        _activate(deviceId, pending.deviceName, always: true);
        await _send(
          deviceId,
          ControlGrant(version: InputCodec.protocolVersion, always: true),
        );
    }
  }

  /// Locks this computer for [session]'s device: right away when its owner
  /// allowed that device before, otherwise after asking. A device turned
  /// off for Lock in Actions is turned away, and one that just locked
  /// waits [lockInterval].
  Future<LockReply> onLockRequest(Session session) async {
    final deviceId = session.remoteDeviceId;

    if (!_settings.enabled) {
      return LockReply(result: .LOCK_RESULT_TURNED_OFF);
    }

    if (!_locker.isSupported) {
      return LockReply(result: .LOCK_RESULT_FAILED);
    }

    if (_settings.lockTurnedOff(deviceId)) {
      return LockReply(result: .LOCK_RESULT_DENIED);
    }

    if (_isRecent(_lockedAt[deviceId], lockInterval) ||
        _locking.contains(deviceId)) {
      return LockReply(result: .LOCK_RESULT_BUSY);
    }

    if (_settings.mayLock(deviceId)) {
      return LockReply(result: await _lockNow(deviceId));
    }

    if (_pending != null) {
      return LockReply(result: .LOCK_RESULT_BUSY);
    }

    final deniedUntil = _deniedUntil[deviceId];
    if (deniedUntil != null && _clock().isBefore(deniedUntil)) {
      return LockReply(result: .LOCK_RESULT_DENIED);
    }

    if (_isRecent(_lockAskedAt[deviceId], lockAskGap)) {
      return LockReply(result: .LOCK_RESULT_BUSY);
    }

    _lockAskedAt[deviceId] = _clock();
    final pending = ConsentRequest(
      deviceId: deviceId,
      deviceName: _host.displayNameOf(deviceId),
      askedAt: _clock(),
      kind: .lock,
    );
    final answer = Completer<LockResult>();
    _pending = pending;
    _lockAnswer = answer;
    _consentTimer = Timer(consentTimeout, () => _onConsentTimeout(pending));
    _emit();
    return LockReply(result: await answer.future);
  }

  Future<void> _answerLock(ConsentRequest pending, ConsentChoice choice) async {
    final answer = _takeLockAnswer();
    _clearPending();
    _emit();
    final result = switch (choice) {
      .deny => LockResult.LOCK_RESULT_DENIED,
      .allowOnce || .always => null,
    };
    if (result != null) {
      _deniedUntil[pending.deviceId] = _clock().add(denyCooldown);
      answer?.complete(result);
      return;
    }

    if (choice == .always) {
      await _settings.allowLock(pending.deviceId);
    }

    answer?.complete(await _lockNow(pending.deviceId));
  }

  bool _isRecent(DateTime? at, Duration within) =>
      at != null && _clock().difference(at) < within;

  /// Only a lock that worked starts [deviceId]'s [lockInterval].
  Future<LockResult> _lockNow(String deviceId) async {
    _locking.add(deviceId);
    try {
      if (await _locker.lock()) {
        _lockedAt[deviceId] = _clock();
        return .LOCK_RESULT_LOCKED;
      }
    } on Object catch (error) {
      printWarning('Locking the screen failed', error);
    } finally {
      _locking.remove(deviceId);
    }

    return .LOCK_RESULT_FAILED;
  }

  /// Input from [session]: injected when it is the controlling device. An
  /// empty batch only says the controller is still there.
  Future<void> onBatch(Session session, InputBatch batch) {
    final deviceId = session.remoteDeviceId;
    if (_active?.deviceId != deviceId) {
      _answerStray(session);
      return Future.value();
    }

    final receivedAt = _clock();
    _heardAt = receivedAt;
    if (batch.events.isNotEmpty) {
      _lastInputAt = receivedAt;
    }

    if (_controllerBeats) {
      _scheduleSilenceCheck(controllerSilence);
    }

    final injecting = _injecting.then(
      (_) => _play(deviceId, batch, receivedAt),
    );
    _injecting = injecting;
    return injecting;
  }

  /// Injects [batch] in order. At each `LeaveScreen` the other computer's
  /// person switched away, so everything still held is let go.
  Future<void> _play(
    String deviceId,
    InputBatch batch,
    DateTime receivedAt,
  ) async {
    var actions = <InputAction>[];
    for (final event in batch.events.take(InputCodec.maxEventsPerBatch)) {
      if (InputCodec.actionOf(event) case final action?) {
        actions.add(action);
      }

      if (!event.hasLeave()) {
        continue;
      }

      await _inject(deviceId, actions, receivedAt);
      actions = [];
      await _letGo(deviceId);
    }

    await _inject(deviceId, actions, receivedAt);
  }

  Future<void> _letGo(String deviceId) async {
    if (_active?.deviceId != deviceId) {
      return;
    }

    await _releaseAll();
  }

  /// The other device ended control, or gave up asking.
  Future<void> onStop(Session session) async {
    final deviceId = session.remoteDeviceId;
    if (_pending?.deviceId == deviceId) {
      _clearPending();
      _emit();
      return;
    }

    if (_active?.deviceId == deviceId) {
      await _end(.controllerDone);
    }
  }

  Future<void> onSessionClosed(String deviceId) async {
    if (_pending?.deviceId == deviceId) {
      _clearPending();
      _emit();
    }

    if (_active?.deviceId == deviceId) {
      await _end(.lostConnection);
    }
  }

  /// Stop on this computer: cuts the controller off right away.
  Future<void> stop() async {
    if (_active == null) {
      return;
    }

    await _end(.stoppedHere, notify: .STOP_REASON_STOPPED_ON_HOST);
  }

  /// Forgets "Always" for [deviceId], and ends its control if it has it.
  Future<void> revoke(String deviceId) async {
    await _settings.revoke(deviceId);
    if (_active?.deviceId == deviceId) {
      await _end(.revoked, notify: .STOP_REASON_REVOKED);
    }

    _emit();
  }

  /// Turns remote input on or off; off ends any control and request.
  Future<void> setEnabled(bool enabled) async {
    await _settings.setEnabled(enabled);
    if (enabled) {
      _emit();
      return;
    }

    if (_pending case final pending?) {
      final lockAnswer = _takeLockAnswer();
      _clearPending();
      lockAnswer?.complete(.LOCK_RESULT_TURNED_OFF);
      if (pending.isControl) {
        await _send(
          pending.deviceId,
          ControlDeny(reason: .DENY_REASON_TURNED_OFF),
        );
      }
    }

    if (_active != null) {
      await _end(.revoked, notify: .STOP_REASON_REVOKED);
    }

    _emit();
  }

  void _rememberAccess() {
    if (!_status.isReady || _settings.hadAccess) {
      return;
    }

    unawaited(_settings.setHadAccess(true));
  }

  void dismissRecord() {
    _lastRecord = null;
    _emit();
  }

  void dismissPermissionAsk() {
    _permissionAsk = null;
    _emit();
  }

  Future<void> clearHistory() async {
    _historyGeneration++;
    await _settings.clearHistory();
    _lastRecord = null;
    _emit();
  }

  Future<void> dispose() async {
    _clearPending();
    if (_active != null) {
      await _end(.lostConnection, notify: .STOP_REASON_STOPPED_ON_HOST);
    }

    _idleTimer?.cancel();
    _silenceTimer?.cancel();
    _stallTimer?.cancel();
    await _injector.dispose();
    await _changes.close();
  }

  void _activate(String deviceId, String deviceName, {required bool always}) {
    final now = _clock();
    _active = ActiveControl(
      deviceId: deviceId,
      deviceName: deviceName,
      startedAt: now,
      always: always,
    );
    _lastInputAt = now;
    _controllerBeats =
        (_askedVersions.remove(deviceId) ?? 1) >= InputCodec.heartbeatVersion;
    _deniedUntil.remove(deviceId);
    if (_permissionAsk?.deviceId == deviceId) {
      _permissionAsk = null;
    }

    _scheduleIdleCheck(idleTimeout);
    _emit();
  }

  Future<void> _inject(
    String deviceId,
    List<InputAction> actions,
    DateTime receivedAt,
  ) async {
    if (actions.isEmpty || _active?.deviceId != deviceId) {
      return;
    }

    final isLate = _clock().difference(receivedAt) > _staleMotion;
    final wanted = [
      for (final action in actions)
        if (!isLate || !_isMotion(action)) action,
    ];
    if (_stuck != null) {
      for (final action in wanted) {
        if (_releaseOf(action) case final release?) {
          _waitingReleases.add(release);
        }
      }
      _stallTimer ??= Timer(injectTimeout, () => _onStall(deviceId));
      return;
    }

    if (wanted.isEmpty) {
      return;
    }

    wanted.forEach(_held.track);
    final call = _injector.inject(wanted);
    try {
      await call.timeout(injectTimeout);
      _troubles = 0;
    } on TimeoutException {
      printWarning('Injecting remote input is stuck');
      await _onStuck(deviceId, call);
    } on Object catch (error) {
      printWarning('Injecting remote input failed', error);
      _troubles++;
      final status = await refreshStatus();
      final givesUp = !status.isReady || _troubles >= _maxTroubles;
      if (givesUp && _active?.deviceId == deviceId) {
        await _end(.failed, notify: .STOP_REASON_FAILED);
      }
    }
  }

  Future<void> _onStuck(String deviceId, Future<void> call) async {
    _troubles++;
    _stuck = call;
    _stallTimer?.cancel();
    _stallTimer = Timer(injectTimeout, () => _onStall(deviceId));
    _waitingReleases.clear();
    unawaited(
      call
          .then<void>((_) {}, onError: (Object _) {})
          .whenComplete(() => _onUnstuck(deviceId, call)),
    );
    if (_troubles >= _maxTroubles && _active?.deviceId == deviceId) {
      await _end(.failed, notify: .STOP_REASON_FAILED);
    }
  }

  void _onStall(String deviceId) {
    _stallTimer = null;
    if (_stuck == null || _active?.deviceId != deviceId) {
      return;
    }

    printWarning('Injecting remote input stayed stuck; control ends');
    unawaited(_end(.failed, notify: .STOP_REASON_FAILED));
  }

  /// The stuck call returned: the releases that came meanwhile go out, so
  /// nothing stays held; the rest of that input is gone.
  void _onUnstuck(String deviceId, Future<void> call) {
    if (!identical(_stuck, call)) {
      return;
    }

    _stuck = null;
    _stallTimer?.cancel();
    _stallTimer = null;
    final releases = [..._waitingReleases];
    _waitingReleases.clear();
    if (releases.isEmpty) {
      return;
    }

    final now = _clock();
    _injecting = _injecting.then((_) => _inject(deviceId, releases, now));
  }

  static bool _isMotion(InputAction action) =>
      action is MoveAction || action is ScrollAction;

  /// What of [action] still goes out once a stuck call returns: releases
  /// only. A modifier snapshot keeps just the modifiers it lets go of, so
  /// Control stays held neither when Control+Shift becomes Shift, nor when
  /// a new modifier came in the same snapshot.
  InputAction? _releaseOf(InputAction action) {
    if (action is! ModifiersAction) {
      return switch (_isRelease(action)) {
        true => action,
        false => null,
      };
    }

    var before = _held.modifiers;
    for (final waiting in _waitingReleases) {
      if (waiting case ModifiersAction(:final held)) {
        before = held;
      }
    }
    final kept = before.intersection(action.held);
    if (kept.length == before.length) {
      return null;
    }

    return ModifiersAction(kept);
  }

  static bool _isRelease(InputAction action) => switch (action) {
    ButtonAction(pressed: false) || KeyAction(pressed: false) => true,
    ModifiersAction(:final held) => held.isEmpty,
    _ => false,
  };

  /// Never waits on a stuck injector for longer than [injectTimeout]; the
  /// release still goes out once the injector is free again.
  Future<void> _releaseAll() async {
    _held.releaseAll();
    _waitingReleases.clear();
    try {
      await _injector.releaseAll().timeout(injectTimeout);
    } on Object catch (error) {
      printWarning('Releasing held keys failed', error);
    }
  }

  /// Ends control: lets go of every key and button first, then records it.
  Future<void> _end(ControlEnd end, {StopReason? notify}) async {
    final active = _active;
    if (active == null) {
      return;
    }

    final generation = _historyGeneration;
    _active = null;
    _idleTimer?.cancel();
    _idleTimer = null;
    _silenceTimer?.cancel();
    _silenceTimer = null;
    _stallTimer?.cancel();
    _stallTimer = null;
    _stuck = null;
    _waitingReleases.clear();
    _troubles = 0;
    final record = ControlRecord(
      deviceId: active.deviceId,
      deviceName: active.deviceName,
      startedAt: active.startedAt,
      endedAt: _clock(),
      end: end,
    );
    _lastRecord = record;
    _emit();

    await _releaseAll();
    if (generation == _historyGeneration) {
      await _settings.addRecord(record);
    }

    if (notify != null) {
      await _send(active.deviceId, ControlStop(reason: notify));
    }

    _emit();
  }

  void _onConsentTimeout(ConsentRequest pending) {
    if (!identical(_pending, pending)) {
      return;
    }

    final lockAnswer = _takeLockAnswer();
    _clearPending();
    _emit();
    if (pending.kind == .lock) {
      lockAnswer?.complete(.LOCK_RESULT_TIMEOUT);
      return;
    }

    unawaited(
      _send(pending.deviceId, ControlDeny(reason: .DENY_REASON_TIMEOUT)),
    );
  }

  void _scheduleIdleCheck(Duration after) {
    _idleTimer?.cancel();
    _idleTimer = Timer(after, _onIdleCheck);
  }

  void _onIdleCheck() {
    _idleTimer = null;
    if (_active == null) {
      return;
    }

    final idleFor = _clock().difference(_lastInputAt);
    if (idleFor < idleTimeout) {
      _scheduleIdleCheck(idleTimeout - idleFor);
      return;
    }

    unawaited(_end(.idle, notify: .STOP_REASON_IDLE));
  }

  void _scheduleSilenceCheck(Duration after) {
    if (_silenceTimer != null) {
      return;
    }

    _silenceTimer = Timer(after, _onSilenceCheck);
  }

  void _onSilenceCheck() {
    _silenceTimer = null;
    if (_active == null || _held.isEmpty) {
      return;
    }

    final silentFor = _clock().difference(_heardAt);
    if (silentFor < controllerSilence) {
      _scheduleSilenceCheck(controllerSilence - silentFor);
      return;
    }

    printDebug('The controller went quiet; letting go of held keys');
    // In the input queue, so input arriving meanwhile can't be let go by
    // this sweep while it still counts as held.
    _injecting = _injecting.then((_) => _releaseAll());
  }

  void _answerStray(Session session) {
    final deviceId = session.remoteDeviceId;
    final now = _clock();
    final last = _strayNoticeAt[deviceId];
    if (last != null && now.difference(last) < _strayNoticeGap) {
      return;
    }

    _strayNoticeAt[deviceId] = now;
    unawaited(
      _send(deviceId, ControlStop(reason: .STOP_REASON_NOT_CONTROLLING)),
    );
  }

  Completer<LockResult>? _takeLockAnswer() {
    final answer = _lockAnswer;
    _lockAnswer = null;
    return answer;
  }

  /// A lock still waiting for an answer reads as timed out, so its device
  /// never waits for nothing.
  void _clearPending() {
    _consentTimer?.cancel();
    _consentTimer = null;
    _pending = null;
    final lockAnswer = _lockAnswer;
    _lockAnswer = null;
    if (lockAnswer != null && !lockAnswer.isCompleted) {
      lockAnswer.complete(.LOCK_RESULT_TIMEOUT);
    }
  }

  int _secondsLeft(ConsentRequest pending) {
    final left = consentTimeout - _clock().difference(pending.askedAt);
    if (left.isNegative) {
      return 0;
    }

    return left.inSeconds;
  }

  Future<void> _send(String deviceId, GeneratedMessage message) async {
    final session = _host.sessionFor(deviceId);
    if (session == null) {
      return;
    }

    try {
      await session.send(_featureId, message);
    } on Object catch (error) {
      printWarning('Remote input message to $deviceId failed', error);
    }
  }

  void _emit() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }
}
