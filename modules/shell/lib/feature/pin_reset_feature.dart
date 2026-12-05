import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/app_lock.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/models/models.dart';
import 'package:shell/services/pin_hasher.dart';

/// "Forgot PIN?" answered on another of the owner's devices: this device
/// asks ([request]), the other asks its own user and answers ([answer]).
/// A coworker at the desk doesn't have the owner's phone.
///
/// Each question carries a fresh random nonce. An answer counts only for
/// that nonce, on the session the question went out on (so from that
/// paired device, which the Noise session authenticates), and before the
/// question expires. One question waits at a time, and after a "no" the
/// next waits [declineCooldown].
///
/// It also tells paired devices whether Ferret here is locked
/// ([LockState]), so a device that forgot its PIN only asks computers
/// where someone could answer now.
class PinResetFeature extends Feature {
  PinResetFeature({
    required AppLockStatus lock,
    DateTime Function()? clock,
    Random? random,
    this.requestTimeout = const Duration(minutes: 2),
    this.declineCooldown = const Duration(minutes: 1),
  }) : _lock = lock,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  static const featureId = 'app_lock';
  static const nonceLength = 32;

  final Duration requestTimeout;
  final Duration declineCooldown;

  final AppLockStatus _lock;
  final DateTime Function() _clock;
  final Random _random;
  final StreamController<void> _changes = .broadcast();
  final StreamController<String> _unlocked = .broadcast();
  final Map<String, IncomingPinReset> _incoming = {};
  final Map<String, Timer> _incomingTimers = {};
  final Map<String, bool> _remoteLocked = {};
  final Map<String, List<int>> _approved = {};
  _Outgoing? _outgoing;
  DateTime? _coolingUntil;
  bool? _sentLocked;

  @override
  String get id => featureId;

  /// Fires when a question comes or goes, or a device locks or unlocks.
  Stream<void> get changes => _changes.stream;

  /// The devices that took this device's approval and unlocked, by id.
  Stream<String> get unlockedElsewhere => _unlocked.stream;

  /// Questions from other devices waiting here, oldest first.
  List<IncomingPinReset> get incoming => [..._incoming.values];

  /// The device a question went to and waits on, or null.
  String? get waitingOn => _outgoing?.deviceId;

  /// Whether Ferret on [deviceId] said it is locked; null when it never
  /// said.
  bool? isLockedOn(String deviceId) => _remoteLocked[deviceId];

  /// Which of [devices] could approve now, phones and tablets first, then
  /// computers whose Ferret said it is unlocked, named by [nameOf].
  List<PinResetApprover> approversAmong(
    List<DeviceStatus> devices,
    String Function(String deviceId) nameOf,
  ) {
    final handheld = <PinResetApprover>[];
    final computers = <PinResetApprover>[];
    for (final status in devices) {
      final id = status.device.id;
      if (!status.isConnected || !canAsk(id)) {
        continue;
      }

      final approver = (id: id, name: nameOf(id));
      final isHandheld =
          status.device.formFactor == .FORM_FACTOR_PHONE ||
          status.device.formFactor == .FORM_FACTOR_TABLET;
      if (isHandheld) {
        handheld.add(approver);
        continue;
      }

      if (isLockedOn(id) == false) {
        computers.add(approver);
      }
    }

    return [...handheld, ...computers];
  }

  /// Whether [deviceId] is connected and knows the question.
  bool canAsk(String deviceId) =>
      host.sessionFor(deviceId)?.supports(featureId) ?? false;

  @override
  Future<void> onStart() async {
    _lock.addListener(_onLockChanged);
  }

  @override
  Future<void> stop() async {
    _lock.removeListener(_onLockChanged);
    for (final timer in _incomingTimers.values) {
      timer.cancel();
    }
    _incomingTimers.clear();
    _finish(.cancelled);
  }

  @override
  void onSessionOpened(Session session) {
    if (session.supports(featureId)) {
      unawaited(_sendState(session, locked: _lock.isLocked));
    }
  }

  @override
  void onSessionClosed(Session session) {
    final deviceId = session.remoteDeviceId;
    _remoteLocked.remove(deviceId);
    if (_incoming[deviceId]?.session == session) {
      _dropIncoming(deviceId);
    }

    if (_outgoing?.session == session) {
      _finish(.unreachable);
    }

    _changes.add(null);
  }

  @override
  Future<GeneratedMessage?> onEnvelope(
    Session session,
    Envelope envelope,
  ) async {
    if (payloadOf(envelope, LockState.new) case final state?) {
      _remoteLocked[session.remoteDeviceId] = state.locked;
      _changes.add(null);
      return null;
    }

    if (payloadOf(envelope, PinResetRequest.new) case final request?) {
      _onRequest(session, request.nonce);
      return null;
    }

    if (payloadOf(envelope, PinResetAnswer.new) case final answer?) {
      _onAnswer(session, answer);
      return null;
    }

    if (payloadOf(envelope, PinResetCancel.new) case final cancel?) {
      final incoming = _incoming[session.remoteDeviceId];
      if (incoming != null && _same(incoming.nonce, cancel.nonce)) {
        _dropIncoming(session.remoteDeviceId);
        _changes.add(null);
      }

      return null;
    }

    if (payloadOf(envelope, PinResetDone.new) case final done?) {
      final approved = _approved.remove(session.remoteDeviceId);
      if (approved != null && _same(approved, done.nonce)) {
        _unlocked.add(session.remoteDeviceId);
      }
    }

    return null;
  }

  /// Asks [deviceId]'s owner to approve removing this device's PIN, and
  /// waits for the answer, at most [requestTimeout].
  Future<PinResetOutcome> request(String deviceId) async {
    if (_outgoing != null) {
      return .busy;
    }

    if (_coolingUntil case final until? when _clock().isBefore(until)) {
      return .coolingDown;
    }

    final session = host.sessionFor(deviceId);
    if (session == null || !session.supports(featureId)) {
      return .unreachable;
    }

    final nonce = [
      for (var index = 0; index < nonceLength; index++) _random.nextInt(256),
    ];
    final outgoing = _Outgoing(
      deviceId: deviceId,
      session: session,
      nonce: nonce,
      expiresAt: _clock().add(requestTimeout),
    );
    _outgoing = outgoing;
    outgoing.timer = Timer(requestTimeout, () => _giveUp(.expired));
    _changes.add(null);
    try {
      await session.send(featureId, PinResetRequest(nonce: nonce));
    } on Object catch (error) {
      printWarning('Asking $deviceId to approve a PIN reset failed', error);
      _finish(.unreachable);
    }

    return outgoing.answer.future;
  }

  /// Stops waiting for an answer, and takes the question away there.
  void cancel() => _giveUp(.cancelled);

  /// Answers [deviceId]'s question. Approving needs Ferret here unlocked:
  /// a locked one keeps the question until its owner unlocks it.
  Future<void> answer(String deviceId, {required bool approve}) async {
    if (approve && _lock.isLocked) {
      return;
    }

    final incoming = _incoming[deviceId];
    if (incoming == null) {
      return;
    }

    _dropIncoming(deviceId);
    _changes.add(null);
    if (approve) {
      _approved[deviceId] = incoming.nonce;
    }

    try {
      await incoming.session.send(
        featureId,
        PinResetAnswer(nonce: incoming.nonce, approved: approve),
      );
    } on Object catch (error) {
      printWarning('Answering $deviceId\'s PIN reset failed', error);
    }
  }

  void _onRequest(Session session, List<int> nonce) {
    if (nonce.length != nonceLength) {
      return;
    }

    final deviceId = session.remoteDeviceId;
    _dropIncoming(deviceId);
    _incoming[deviceId] = IncomingPinReset(
      deviceId: deviceId,
      deviceName: host.displayNameOf(deviceId),
      nonce: nonce,
      session: session,
      receivedAt: _clock(),
    );
    _incomingTimers[deviceId] = Timer(requestTimeout, () {
      _dropIncoming(deviceId);
      _changes.add(null);
    });
    _changes.add(null);
  }

  void _onAnswer(Session session, PinResetAnswer answer) {
    final outgoing = _outgoing;
    final counts =
        outgoing != null &&
        identical(outgoing.session, session) &&
        session.remoteDeviceId == outgoing.deviceId &&
        _clock().isBefore(outgoing.expiresAt) &&
        _same(outgoing.nonce, answer.nonce);
    if (!counts) {
      printWarning('A PIN reset answer that fits no question was ignored');
      return;
    }

    if (!answer.approved) {
      _coolingUntil = _clock().add(declineCooldown);
      _finish(.declined);
      return;
    }

    unawaited(
      session
          .send(featureId, PinResetDone(nonce: outgoing.nonce))
          .then<void>((_) {}, onError: (Object _) {}),
    );
    _finish(.approved);
  }

  /// Ends the question here and takes it away on the other device.
  void _giveUp(PinResetOutcome outcome) {
    final outgoing = _outgoing;
    if (outgoing == null) {
      return;
    }

    unawaited(
      outgoing.session
          .send(featureId, PinResetCancel(nonce: outgoing.nonce))
          .then<void>((_) {}, onError: (Object _) {}),
    );
    _finish(outcome);
  }

  void _finish(PinResetOutcome outcome) {
    final outgoing = _outgoing;
    if (outgoing == null) {
      return;
    }

    _outgoing = null;
    outgoing.timer?.cancel();
    if (!outgoing.answer.isCompleted) {
      outgoing.answer.complete(outcome);
    }

    _changes.add(null);
  }

  void _dropIncoming(String deviceId) {
    _incoming.remove(deviceId);
    _incomingTimers.remove(deviceId)?.cancel();
  }

  void _onLockChanged() {
    final locked = _lock.isLocked;
    if (locked == _sentLocked) {
      return;
    }

    for (final session in host.sessions) {
      if (session.supports(featureId)) {
        unawaited(_sendState(session, locked: locked));
      }
    }
    _changes.add(null);
  }

  Future<void> _sendState(Session session, {required bool locked}) async {
    _sentLocked = locked;
    try {
      await session.send(featureId, LockState(locked: locked));
    } on Object catch (error) {
      printDebug('Lock state to ${session.remoteDeviceId} failed: $error');
    }
  }

  static bool _same(List<int> left, List<int> right) =>
      PinHasher.sameBytes(left, right);
}

class _Outgoing {
  _Outgoing({
    required this.deviceId,
    required this.session,
    required this.nonce,
    required this.expiresAt,
  });

  final String deviceId;
  final Session session;
  final List<int> nonce;
  final DateTime expiresAt;
  final Completer<PinResetOutcome> answer = Completer();
  Timer? timer;
}
