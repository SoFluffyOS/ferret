import 'dart:async';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/protocol.dart';
import 'package:shell/feature/feature.dart';

/// Ferret's lock, flipped by a test.
class TestLock extends ChangeNotifier implements AppLockStatus {
  bool _locked = false;

  @override
  bool get isLocked => _locked;

  void setLocked({required bool locked}) {
    _locked = locked;
    notifyListeners();
  }
}

/// Two [PinResetFeature]s back to back through in-memory sessions: a
/// computer that forgot its PIN and a phone that approves.
class LinkedPinReset {
  LinkedPinReset._(this.computer, this.phone);

  final PinResetDevice computer;
  final PinResetDevice phone;

  static Future<LinkedPinReset> start({
    required PinResetFeature computerFeature,
    required PinResetFeature phoneFeature,
  }) async {
    final computer = PinResetDevice('computer-id', 'Work PC', computerFeature);
    final phone = PinResetDevice('phone-id', 'Pixel 9', phoneFeature);
    computer.trustStore = await TrustStore.open(MemorySecretStore());
    phone.trustStore = await TrustStore.open(MemorySecretStore());
    await computerFeature.start(computer);
    await phoneFeature.start(phone);
    final link = LinkedPinReset._(computer, phone)..connect();
    return link;
  }

  /// Stops both features, which cancels their timers and lock listeners.
  Future<void> stop() async {
    await computer.feature.stop();
    await phone.feature.stop();
  }

  /// Opens a fresh pair of sessions, like a reconnect.
  void connect() {
    final toPhone = PinResetSession(from: computer, to: phone);
    final toComputer = PinResetSession(from: phone, to: computer);
    toPhone.peer = toComputer;
    toComputer.peer = toPhone;
    computer.session = toPhone;
    phone.session = toComputer;
    computer.feature.onSessionOpened(toPhone);
    phone.feature.onSessionOpened(toComputer);
  }
}

class PinResetDevice implements FeatureHost {
  PinResetDevice(this.id, this.name, this.feature);

  final String id;
  final String name;
  final PinResetFeature feature;

  @override
  late final TrustStore trustStore;

  PinResetSession? session;

  @override
  List<Session> get sessions => [?session];

  @override
  Session? sessionFor(String deviceId) => switch (session) {
    final current? when current.remoteDeviceId == deviceId => current,
    _ => null,
  };

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class PinResetSession implements Session {
  PinResetSession({required this.from, required this.to});

  final PinResetDevice from;
  final PinResetDevice to;
  late PinResetSession peer;
  final List<GeneratedMessage> sent = [];

  /// When set, every send waits for it, and fails if it fails.
  Completer<void>? gate;

  @override
  String get remoteDeviceId => to.id;

  @override
  DeviceInfo? get remoteDevice => DeviceInfo(id: to.id, name: to.name);

  @override
  bool supports(String featureId) => featureId == PinResetFeature.featureId;

  @override
  Future<void> send(String feature, GeneratedMessage message) async {
    sent.add(message);
    if (gate case final held?) {
      await held.future;
    }

    await Future<void>.delayed(Duration.zero);
    await to.feature.onEnvelope(
      peer,
      Envelope(
        feature: feature,
        type: message.payloadType,
        payload: message.toPayload(),
      ),
    );
  }

  /// Delivers [message] to the other side as if it came on [over].
  Future<void> inject(GeneratedMessage message, {PinResetSession? over}) =>
      to.feature.onEnvelope(
        over ?? peer,
        Envelope(type: message.payloadType, payload: message.toPayload()),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
