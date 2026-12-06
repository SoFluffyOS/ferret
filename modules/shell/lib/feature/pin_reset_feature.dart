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

/// "Forgot PIN?" answered on the owner's phone or tablet: this device asks
/// ([request]), the phone asks its own user, who unlocks it, and answers
/// ([answer]). A coworker at the desk doesn't have the owner's phone, and
/// a computer never approves, since it may sit at the same desk.
///
/// Each question carries a fresh random nonce. An answer counts only for
/// that nonce, on the session the question went out on (so from that
/// paired device, which the Noise session authenticates), and before the
/// question expires. One question waits at a time; after a "no", a cancel
/// or no answer, the next waits [cooldowns], longer each time. A phone
/// drops questions from a device that asks more than [maxAsks] times in
/// [askWindow]. A device the owner turned everything off for takes no
/// part ([isBlocked]).
///
/// It also tells paired devices whether Ferret here is locked
/// ([LockState]).
class PinResetFeature extends Feature {
  PinResetFeature({
    required AppLockStatus lock,
    DateTime Function()? clock,
    Random? random,
    this.requestTimeout = const Duration(minutes: 2),
    this.cooldowns = const [
      Duration(minutes: 1),
      Duration(minutes: 2),
      Duration(minutes: 5),
      Duration(minutes: 15),
    ],
    this.maxAsks = 3,
    this.askWindow = const Duration(minutes: 10),
    this.canApprove = false,
  }) : _lock = lock,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  static const featureId = 'app_lock';
  static const nonceLength = 32;

  final Duration requestTimeout;

  /// How long asking again waits after one, two, three or more questions
  /// in a row that didn't end in an approval.
  final List<Duration> cooldowns;

  /// More questions than this from one device within [askWindow] are
  /// dropped on this side.
  final int maxAsks;
  final Duration askWindow;

  /// Whether this device may approve: a phone or a tablet.
  final bool canApprove;

  /// Whether the owner turned everything off for a device, which then
  /// neither asks nor answers. Set by the shell once the engine exists.
  bool Function(String deviceId) isBlocked = _never;

  static bool _never(String deviceId) => false;

  final AppLockStatus _lock;
  final DateTime Function() _clock;
  final Random _random;
  final StreamController<void> _changes = .broadcast();
  final StreamController<String> _unlocked = .broadcast();
  final StreamController<String> _tooOften = .broadcast();
  final Map<String, List<DateTime>> _asks = {};
  ({Session session, List<int> nonce})? _approvedHere;
  int _misses = 0;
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

  /// The devices whose questions were dropped for coming too often.
  Stream<String> get askedTooOften => _tooOften.stream;

  /// Questions from other devices waiting here, oldest first.
  List<IncomingPinReset> get incoming => [..._incoming.values];

  /// The device a question went to and waits on, or null.
  String? get waitingOn => _outgoing?.deviceId;

  /// When the question [waitingOn] waits on expires, or null.
  DateTime? get waitingUntil => _outgoing?.expiresAt;

  /// How long until another question may go after the last one went
  /// unanswered; zero when one may go now.
  Duration get coolingLeft {
    final until = _coolingUntil;
    if (until == null) {
      return Duration.zero;
    }

    final left = until.difference(_clock());
    if (left <= Duration.zero) {
      return Duration.zero;
    }

    return left;
  }

  /// Whether Ferret on [deviceId] said it is locked; null when it never
  /// said.
  bool? isLockedOn(String deviceId) => _remoteLocked[deviceId];

  /// Which of [devices] could approve now: connected phones and tablets
  /// that know the question, named by [nameOf].
  List<PinResetApprover> approversAmong(
    List<DeviceStatus> devices,
    String Function(String deviceId) nameOf,
  ) {
    return [
      for (final status in devices)
        if (status.isConnected &&
            canAsk(status.device.id) &&
            (status.device.formFactor == .FORM_FACTOR_PHONE ||
                status.device.formFactor == .FORM_FACTOR_TABLET))
          (id: status.device.id, name: nameOf(status.device.id)),
    ];
  }

  /// Whether [deviceId] is connected and knows the question.
  bool canAsk(String deviceId) =>
      !isBlocked(deviceId) &&
      (host.sessionFor(deviceId)?.supports(featureId) ?? false);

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
    if (_reaches(session)) {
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
    if (session == null || !canAsk(deviceId)) {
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
    unawaited(
      Future.sync(
        () => session.send(featureId, PinResetRequest(nonce: nonce)),
      ).then<void>(
        (_) {},
        onError: (Object error) {
          printWarning(
            'Asking $deviceId to approve a PIN reset failed',
            error,
          );
          if (identical(_outgoing, outgoing)) {
            _finish(.unreachable);
          }
        },
      ),
    );

    return outgoing.answer.future;
  }

  /// Stops waiting for an answer, and takes the question away there.
  void cancel() => _giveUp(.cancelled);

  /// Answers [incoming], only while that very question still waits and
  /// its device isn't blocked.
  /// Approving needs Ferret here unlocked: a locked one keeps the question
  /// until its owner unlocks it.
  Future<void> answer(
    IncomingPinReset incoming, {
    required bool approve,
  }) async {
    if (approve && _lock.isLocked) {
      return;
    }

    final deviceId = incoming.deviceId;
    if (!identical(_incoming[deviceId], incoming) || isBlocked(deviceId)) {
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
    final deviceId = session.remoteDeviceId;
    if (!canApprove || nonce.length != nonceLength || isBlocked(deviceId)) {
      return;
    }

    final now = _clock();
    final recent = [
      for (final at in _asks[deviceId] ?? const <DateTime>[])
        if (now.difference(at) < askWindow) at,
    ];
    if (recent.length >= maxAsks) {
      _asks[deviceId] = recent;
      _tooOften.add(deviceId);
      return;
    }

    _asks[deviceId] = [...recent, now];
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
        !isBlocked(session.remoteDeviceId) &&
        identical(outgoing.session, session) &&
        session.remoteDeviceId == outgoing.deviceId &&
        _clock().isBefore(outgoing.expiresAt) &&
        _same(outgoing.nonce, answer.nonce);
    if (!counts) {
      printWarning('A PIN reset answer that fits no question was ignored');
      return;
    }

    if (!answer.approved) {
      _finish(.declined);
      return;
    }

    _approvedHere = (session: session, nonce: outgoing.nonce);
    _finish(.approved);
  }

  /// Tells the approving device the PIN is gone, once it really is.
  Future<void> confirmUnlocked() async {
    final approved = _approvedHere;
    _approvedHere = null;
    if (approved == null) {
      return;
    }

    try {
      await approved.session.send(
        featureId,
        PinResetDone(nonce: approved.nonce),
      );
    } on Object catch (error) {
      printDebug('Telling the approving device failed: $error');
    }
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
    _coolDown(outcome);
    if (!outgoing.answer.isCompleted) {
      outgoing.answer.complete(outcome);
    }

    _changes.add(null);
  }

  /// No approval: asking again waits, longer each time in a row.
  void _coolDown(PinResetOutcome outcome) {
    switch (outcome) {
      case .approved:
        _misses = 0;
        _coolingUntil = null;
      case .declined || .cancelled || .expired:
        _misses++;
        final step = min(_misses, cooldowns.length) - 1;
        _coolingUntil = _clock().add(cooldowns[step]);
      case .unreachable || .busy || .coolingDown:
        return;
    }
  }

  bool _reaches(Session session) =>
      session.supports(featureId) && !isBlocked(session.remoteDeviceId);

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
      if (_reaches(session)) {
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
