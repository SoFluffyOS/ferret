import 'dart:async';
import 'dart:convert';

import 'package:core/core.dart';
import 'package:engine/trust/forgotten_device.dart';
import 'package:engine/trust/trusted_device.dart';
import 'package:protocol/protocol.dart' show WakeInfo;

/// The devices this one is paired with, and the ones the user removed, kept
/// in the [SecretStore].
class TrustStore {
  TrustStore._(this._store, this._devices, this._forgotten);

  /// An empty store kept in memory only, such as for tests and previews.
  factory TrustStore.memory() => TrustStore._(MemorySecretStore(), {}, {});

  static const _storageKey = 'ferret.trusted_devices';
  static const _forgottenKey = 'ferret.forgotten_devices';

  static Future<TrustStore> open(SecretStore store) async {
    final forgottenLoad = _readList(store, _forgottenKey)..ignore();
    final trusted = await _readList(store, _storageKey);
    final forgottenList = await forgottenLoad;
    final devices = <String, TrustedDevice>{};
    for (final json in trusted) {
      final device = TrustedDevice.fromJson(json);
      devices[device.id] = device;
    }

    final forgotten = <String, ForgottenDevice>{};
    for (final json in forgottenList) {
      final device = ForgottenDevice.fromJson(json);
      forgotten[device.id] = device;
    }

    return TrustStore._(store, devices, forgotten);
  }

  static Future<List<Map<String, dynamic>>> _readList(
    SecretStore store,
    String key,
  ) async {
    final saved = await store.read(key);
    if (saved == null) {
      return const [];
    }

    return (jsonDecode(saved) as List).cast<Map<String, dynamic>>();
  }

  final SecretStore _store;
  final Map<String, TrustedDevice> _devices;

  /// Whether the last save of [_devices] failed, so the list on disk may
  /// differ from the one here.
  bool _unsaved = false;
  int _saves = 0;
  final Map<String, ForgottenDevice> _forgotten;
  final StreamController<List<TrustedDevice>> _changes = .broadcast();

  List<TrustedDevice> get devices => List.unmodifiable([
    for (final device in _devices.values) _labelled(device),
  ]);

  /// Devices the user removed, newest decision per device.
  List<ForgottenDevice> get forgotten => List.unmodifiable(_forgotten.values);

  Stream<List<TrustedDevice>> get changes => _changes.stream;

  TrustedDevice? operator [](String deviceId) => switch (_devices[deviceId]) {
    final device? => _labelled(device),
    null => null,
  };

  /// Gives [deviceId] a name on this device only, or takes it away when
  /// [nickname] is null or blank.
  Future<void> rename(String deviceId, String? nickname) async {
    final device = _devices[deviceId];
    if (device == null) {
      return;
    }

    await save(device.withNickname(nickname));
  }

  /// Remembers how to wake [deviceId], as it just told this device. Saves
  /// only when something changed, since computers tell it on every
  /// connect.
  Future<void> saveWake(String deviceId, WakeInfo wake) async {
    final device = _devices[deviceId];
    if (device == null || device.wake == wake) {
      return;
    }

    await save(device.copyWith(wake: wake));
  }

  /// [device] with the end of its id added to its name while another
  /// device without a nickname has the same name.
  TrustedDevice _labelled(TrustedDevice device) {
    if (device.nickname != null) {
      return device;
    }

    final ownName = device.ownName.toLowerCase();
    final hasNamesake = _devices.values.any(
      (other) =>
          other.id != device.id &&
          other.nickname == null &&
          other.ownName.toLowerCase() == ownName,
    );
    if (!hasNamesake) {
      return device;
    }

    final id = device.id.toUpperCase();
    final tagLength = switch (id.length) {
      < 4 => id.length,
      _ => 4,
    };
    return device.withSameNameTag(id.substring(id.length - tagLength));
  }

  bool isTrusted(String deviceId) => _devices.containsKey(deviceId);

  /// When and how the user removed [deviceId], or null when they didn't.
  ForgottenDevice? forgottenOf(String deviceId) => _forgotten[deviceId];

  Future<void> save(TrustedDevice device) async {
    _devices[device.id] = device.withSameNameTag(null);
    await _persist();
  }

  /// Removes [deviceId]. When an earlier save failed, the list is saved
  /// again even if the device is already gone from it here: the one on
  /// disk may still have it.
  Future<void> remove(String deviceId) async {
    if (_devices.remove(deviceId) == null && !_unsaved) {
      return;
    }

    await _persist();
  }

  /// Remembers that the user removed a device. An older record of the same
  /// device is replaced, a newer one is kept.
  Future<void> forget(ForgottenDevice device) async {
    final known = _forgotten[device.id];
    if (known != null && !known.at.isBefore(device.at)) {
      return;
    }

    _forgotten[device.id] = device;
    await _persistForgotten();
  }

  /// Lets [deviceId] back in, for when the user pairs it again.
  Future<void> unforget(String deviceId) async {
    if (_forgotten.remove(deviceId) == null) {
      return;
    }

    await _persistForgotten();
  }

  /// Lifts every record of a device having dropped this one, for when the
  /// user pairs by hand again and so rejoins their devices.
  Future<void> unforgetDroppedBy() async {
    final before = _forgotten.length;
    _forgotten.removeWhere((_, device) => device.by == .them);
    if (_forgotten.length == before) {
      return;
    }

    await _persistForgotten();
  }

  /// Forgets every paired and every removed device.
  Future<void> clear() async {
    _devices.clear();
    _forgotten.clear();
    await _persist();
    await _persistForgotten();
  }

  Future<void> _persist() async {
    final json = [for (final device in _devices.values) device.toJson()];
    final save = ++_saves;
    _unsaved = true;
    await _store.write(_storageKey, jsonEncode(json));
    // An older save finishing after a newer one failed proves nothing.
    if (save == _saves) {
      _unsaved = false;
    }

    _changes.add(devices);
  }

  Future<void> _persistForgotten() async {
    final json = [for (final device in _forgotten.values) device.toJson()];
    await _store.write(_forgottenKey, jsonEncode(json));
  }
}
