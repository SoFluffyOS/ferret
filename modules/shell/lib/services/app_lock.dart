import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/services/biometric_unlock.dart';
import 'package:shell/services/pin_hasher.dart';
import 'package:shell/services/pin_record.dart';
import 'package:shell/services/unlock_result.dart';

/// The Ferret PIN, separate from the computer's own sign-in, and whether
/// Ferret is locked behind it right now.
///
/// [secrets] keeps one [PinRecord]: a hash of the PIN, never the PIN, and
/// the wrong tries with the wait they started. After [freeTries] wrong
/// PINs in a row each check waits, from [firstWait] doubling up to
/// [longestWait]; a try counts before it is checked, so quitting Ferret
/// mid-check doesn't take it back.
///
/// Settings and [markerSecrets] each keep a mark that the lock is on.
/// When a mark is there but the record is gone or unreadable, Ferret
/// stays locked, and only starting over ([reset]) opens it: removing a
/// file doesn't remove the lock.
///
/// With [biometricsKey] on, the system's prompt ([biometrics]) unlocks it
/// too, but only after the PIN was entered once since Ferret started, the
/// PIN changed, or it was reset. Failed prompts never count as wrong PINs.
class AppLock extends ChangeNotifier implements AppLockStatus {
  AppLock({
    required SecretStore secrets,
    required SettingsStore settings,
    SecretStore? markerSecrets,
    PinHasher hasher = const PinHasher(),
    BiometricUnlock? biometrics,
    DateTime Function()? clock,
    this.defaultHiddenMinutes = 0,
  }) : _secrets = secrets,
       _settings = settings,
       _markerSecrets = markerSecrets,
       _hasher = hasher,
       _biometrics = biometrics,
       _clock = clock ?? DateTime.now;

  /// Secret store key of the [PinRecord].
  static const pinKey = 'app_lock.pin';

  /// Settings and secret store key of the mark that the lock is on.
  static const onKey = 'app_lock.on';

  /// Settings: whether the system's biometric prompt may unlock Ferret.
  static const biometricsKey = 'app_lock.biometrics';

  /// Settings: minutes Ferret may stay hidden before it locks; 0 never.
  static const hiddenMinutesKey = 'app_lock.hidden_minutes';

  /// What "Lock after Ferret is hidden for" offers, in minutes; 0 is Never.
  static const hiddenChoices = [0, 1, 5, 15];

  static const freeTries = 5;
  static const firstWait = Duration(seconds: 30);
  static const longestWait = Duration(minutes: 15);
  static const shortestPin = 4;
  static const longestPin = 6;

  static final _pinPattern = RegExp(r'^\d{4,6}$');

  final SecretStore _secrets;
  final SettingsStore _settings;
  final SecretStore? _markerSecrets;
  final PinHasher _hasher;
  final BiometricUnlock? _biometrics;
  final DateTime Function() _clock;

  /// Minutes hidden before Ferret locks until the person picks.
  final int defaultHiddenMinutes;

  PinRecord? _record;
  bool _isUnreadable = false;
  bool _isLocked = false;
  bool _isChecking = false;
  bool _pinSinceStart = false;
  BiometricKind? _biometricKind;
  int _locks = 0;
  int _autoPrompted = -1;
  Future<void> _checks = Future.value();

  /// Reads the PIN, and locks when the lock is on.
  Future<void> load() async {
    final stored = await _read(_secrets, pinKey);
    final record = PinRecord.decode(stored);
    final marked =
        (_settings.get<bool>(onKey) ?? false) ||
        await _read(_secrets, onKey) != null ||
        await _readMarker() != null;
    _record = record;
    _isUnreadable = record == null && (marked || stored != null);
    _isLocked = isEnabled;
    _locks++;
    _biometricKind = await _biometrics?.available();
    if (record != null) {
      await _mark(on: true);
    }

    notifyListeners();
  }

  bool get isEnabled => _record != null || _isUnreadable;

  /// The lock is on but its PIN can't be read: no PIN opens Ferret.
  bool get isUnreadable => _isUnreadable;

  @override
  bool get isLocked => _isLocked;

  /// A PIN is being checked right now, which takes a moment on purpose.
  bool get isChecking => _isChecking;

  static bool isValidPin(String pin) => _pinPattern.hasMatch(pin);

  /// What this device's system prompt is, or null when it has none.
  BiometricKind? get biometricKind => _biometricKind;

  /// Whether the owner let the system prompt unlock Ferret.
  bool get biometricsOn =>
      isEnabled &&
      _biometricKind != null &&
      (_settings.get<bool>(biometricsKey) ?? false);

  /// Whether the system prompt may unlock Ferret right now: it's on, and
  /// the PIN was entered once since Ferret started or the PIN changed.
  bool get canUseBiometrics => biometricsOn && _pinSinceStart && !_isUnreadable;

  /// Whether the lock screen should offer the system prompt on its own:
  /// once each time Ferret locks, however many views show it.
  bool claimAutoPrompt() {
    if (!canUseBiometrics || _autoPrompted == _locks) {
      return false;
    }

    _autoPrompted = _locks;
    return true;
  }

  /// Turns the system prompt on or off. Turning it on needs the PIN
  /// checked first, which counts as entering it.
  Future<void> setBiometrics({required bool on}) async {
    await _settings.set(biometricsKey, on);
    if (on) {
      _pinSinceStart = true;
    }

    notifyListeners();
  }

  /// Shows the system prompt once with [reason], before biometrics are
  /// turned on. True once the owner passed it.
  Future<bool> confirmBiometrics(String reason) async {
    final biometrics = _biometrics;
    if (biometrics == null || _biometricKind == null) {
      return false;
    }

    return biometrics.authenticate(reason);
  }

  /// Unlocks with the system prompt, showing [reason] in it. A failed or
  /// cancelled prompt leaves Ferret locked and counts as no try.
  Future<bool> unlockWithBiometrics(String reason) async {
    final biometrics = _biometrics;
    if (!_isLocked || biometrics == null || !canUseBiometrics) {
      return false;
    }

    final passed = await biometrics.authenticate(reason);
    if (!passed || !_isLocked) {
      return false;
    }

    _isLocked = false;
    notifyListeners();
    return true;
  }

  int get failures => _record?.failures ?? 0;

  /// Until when nothing is checked, or null when a PIN may be tried now.
  /// A clock set back before the wait started starts it again from now,
  /// and no wait is ever longer than [longestWait].
  DateTime? get waitUntil {
    final record = _record;
    final until = record?.waitUntil;
    if (record == null || until == null) {
      return null;
    }

    final now = _clock();
    if (record.waitStartedAt case final started? when now.isBefore(started)) {
      return _waitAgain(record, now, until.difference(started));
    }

    if (!until.isAfter(now)) {
      return null;
    }

    final latest = now.add(longestWait);
    if (until.isAfter(latest)) {
      return latest;
    }

    return until;
  }

  /// Starts a wait of [length] again at [now], once the clock went back.
  DateTime _waitAgain(PinRecord record, DateTime now, Duration length) {
    final capped = switch (length > longestWait) {
      true => longestWait,
      false => length,
    };
    final until = now.add(capped);
    final again = record.waiting(from: now, until: until);
    _record = again;
    unawaited(_save(again));
    return until;
  }

  /// How long until a PIN may be tried; zero when it may now.
  Duration get waitLeft => switch (waitUntil) {
    final until? => until.difference(_clock()),
    null => Duration.zero,
  };

  /// How long Ferret may stay hidden before it locks; null never.
  Duration? get hiddenDelay {
    final minutes =
        _settings.get<int>(hiddenMinutesKey) ?? defaultHiddenMinutes;
    if (minutes <= 0) {
      return null;
    }

    return Duration(minutes: minutes);
  }

  int get hiddenMinutes => hiddenDelay?.inMinutes ?? 0;

  Future<void> setHiddenMinutes(int minutes) async {
    await _settings.set(hiddenMinutesKey, minutes);
    notifyListeners();
  }

  /// The wait after [failures] wrong PINs in a row.
  static Duration waitFor(int failures) {
    if (failures < freeTries) {
      return Duration.zero;
    }

    final doublings = min(failures - freeTries, 16);
    final wait = firstWait.inSeconds * pow(2, doublings).toInt();
    return Duration(seconds: min(wait, longestWait.inSeconds));
  }

  /// Locks Ferret now, when a PIN is set.
  void lock() {
    if (!isEnabled || _isLocked) {
      return;
    }

    _isLocked = true;
    _locks++;
    notifyListeners();
  }

  Future<UnlockResult> unlock(String pin) async {
    if (!_isLocked) {
      return const UnlockDone();
    }

    final result = await _check(pin);
    if (result is UnlockDone) {
      _isLocked = false;
      notifyListeners();
    }

    return result;
  }

  /// Whether [pin] is the PIN, counting a wrong one like the lock screen
  /// does.
  Future<UnlockResult> checkPin(String pin) => _check(pin);

  /// Sets the first PIN, and with it the lock. Ferret stays unlocked.
  Future<void> setPin(String pin) async {
    if (!isValidPin(pin)) {
      throw ArgumentError('A PIN has 4 to 6 digits');
    }

    await _store(pin);
  }

  Future<UnlockResult> changePin(String current, String next) async {
    if (!isValidPin(next)) {
      throw ArgumentError('A PIN has 4 to 6 digits');
    }

    final result = await _check(current);
    if (result is UnlockDone) {
      await _store(next);
    }

    return result;
  }

  /// Turns the lock off, once [pin] is the PIN.
  Future<UnlockResult> disable(String pin) async {
    final result = await _check(pin);
    if (result is! UnlockDone) {
      return result;
    }

    await _forget();
    return result;
  }

  /// Forgets the PIN and its marks, and opens Ferret, for starting over
  /// once everything private on this device was cleared.
  Future<void> reset() => _forget();

  Future<void> _forget() async {
    await _delete(_secrets, pinKey);
    await _mark(on: false);
    await _settings.set(biometricsKey, null);
    _pinSinceStart = false;
    _record = null;
    _isUnreadable = false;
    _isLocked = false;
    notifyListeners();
  }

  Future<void> _store(String pin) async {
    final hash = await _hasher.create(pin);
    final record = PinRecord(hash: hash);
    await _save(record);
    await _mark(on: true);
    _isUnreadable = false;
    _pinSinceStart = false;
    notifyListeners();
  }

  /// One check at a time, so pressing Enter twice counts as two tries in
  /// a row rather than two at once.
  Future<UnlockResult> _check(String pin) {
    final result = _checks.then((_) => _checkNow(pin));
    _checks = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Future<UnlockResult> _checkNow(String pin) async {
    if (_isUnreadable) {
      return const UnlockUnavailable();
    }

    final record = _record;
    if (record == null) {
      return const UnlockDone();
    }

    if (waitUntil case final until?) {
      return UnlockWaiting(until);
    }

    final counted = record.withFailures(record.failures + 1);
    await _save(counted);
    _isChecking = true;
    notifyListeners();
    final bool matches;
    try {
      matches = await _hasher.verify(pin, counted.hash);
    } finally {
      _isChecking = false;
    }

    if (matches) {
      _pinSinceStart = true;
      await _save(counted.cleared());
      notifyListeners();
      return const UnlockDone();
    }

    final count = counted.failures;
    if (count < freeTries) {
      notifyListeners();
      return UnlockWrongPin(freeTries - count);
    }

    final now = _clock();
    final until = now.add(waitFor(count));
    await _save(counted.waiting(from: now, until: until));
    notifyListeners();
    return UnlockWaiting(until);
  }

  Future<void> _save(PinRecord record) async {
    _record = record;
    await _secrets.write(pinKey, record.encode());
  }

  Future<void> _mark({required bool on}) async {
    await _settings.set(onKey, switch (on) {
      true => true,
      false => null,
    });
    for (final store in [_secrets, ?_markerSecrets]) {
      if (!on) {
        await _delete(store, onKey);
        continue;
      }

      try {
        await store.write(onKey, '1');
      } on Object catch (error) {
        printWarning('The lock mark could not be saved', error);
      }
    }
  }

  Future<String?> _readMarker() async {
    final store = _markerSecrets;
    if (store == null) {
      return null;
    }

    return _read(store, onKey);
  }

  static Future<String?> _read(SecretStore store, String key) async {
    try {
      return await store.read(key);
    } on Object catch (error) {
      printWarning('A lock item could not be read', error);
      return null;
    }
  }

  static Future<void> _delete(SecretStore store, String key) async {
    try {
      await store.delete(key);
    } on Object catch (error) {
      printWarning('A lock item could not be removed', error);
    }
  }
}
