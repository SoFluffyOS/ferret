import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/services/pin_hash.dart';
import 'package:shell/services/pin_hasher.dart';
import 'package:shell/services/unlock_result.dart';

/// The Ferret PIN, separate from the computer's own sign-in, and whether
/// Ferret is locked behind it right now.
///
/// The secret store keeps only a [PinHash] of the PIN. Ferret starts
/// locked whenever a PIN is set. After [freeTries] wrong PINs in a row
/// each check waits, from [firstWait] doubling up to [longestWait]; the
/// count and the wait are in settings, so quitting Ferret doesn't reset
/// them.
class AppLock extends ChangeNotifier implements AppLockStatus {
  AppLock({
    required SecretStore secrets,
    required SettingsStore settings,
    PinHasher hasher = const PinHasher(),
    DateTime Function()? clock,
    this.defaultHiddenMinutes = 0,
  }) : _secrets = secrets,
       _settings = settings,
       _hasher = hasher,
       _clock = clock ?? DateTime.now;

  /// Secret store key of the [PinHash].
  static const pinKey = 'app_lock.pin';

  /// Settings: wrong PINs in a row, and until when (milliseconds since the
  /// epoch) nothing is checked.
  static const failuresKey = 'app_lock.failures';
  static const waitUntilKey = 'app_lock.wait_until';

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
  final PinHasher _hasher;
  final DateTime Function() _clock;

  /// Minutes hidden before Ferret locks until the person picks.
  final int defaultHiddenMinutes;

  PinHash? _pin;
  bool _isLocked = false;
  bool _isChecking = false;
  Future<void> _checks = Future.value();

  /// Reads the PIN, and locks when there is one.
  Future<void> load() async {
    _pin = PinHash.decode(await _secrets.read(pinKey));
    _isLocked = _pin != null;
    notifyListeners();
  }

  bool get isEnabled => _pin != null;

  @override
  bool get isLocked => _isLocked;

  /// A PIN is being checked right now, which takes a moment on purpose.
  bool get isChecking => _isChecking;

  static bool isValidPin(String pin) => _pinPattern.hasMatch(pin);

  int get failures => _settings.get<int>(failuresKey) ?? 0;

  /// Until when nothing is checked, or null when a PIN may be tried now.
  /// A clock set back never makes it longer than [longestWait].
  DateTime? get waitUntil {
    final stored = _settings.get<int>(waitUntilKey);
    if (stored == null) {
      return null;
    }

    final now = _clock();
    final until = DateTime.fromMillisecondsSinceEpoch(stored);
    if (!until.isAfter(now)) {
      return null;
    }

    final latest = now.add(longestWait);
    if (until.isAfter(latest)) {
      return latest;
    }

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

    await _secrets.delete(pinKey);
    _pin = null;
    _isLocked = false;
    notifyListeners();
    return result;
  }

  Future<void> _store(String pin) async {
    final hash = await _hasher.create(pin);
    await _secrets.write(pinKey, hash.encode());
    _pin = hash;
    await _clearFailures();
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
    final stored = _pin;
    if (stored == null) {
      return const UnlockDone();
    }

    if (waitUntil case final until?) {
      return UnlockWaiting(until);
    }

    _isChecking = true;
    notifyListeners();
    final bool matches;
    try {
      matches = await _hasher.verify(pin, stored);
    } finally {
      _isChecking = false;
    }

    if (matches) {
      await _clearFailures();
      notifyListeners();
      return const UnlockDone();
    }

    return _fail();
  }

  Future<UnlockResult> _fail() async {
    final count = failures + 1;
    await _settings.set(failuresKey, count);
    if (count < freeTries) {
      notifyListeners();
      return UnlockWrongPin(freeTries - count);
    }

    final until = _clock().add(waitFor(count));
    await _settings.set(waitUntilKey, until.millisecondsSinceEpoch);
    notifyListeners();
    return UnlockWaiting(until);
  }

  Future<void> _clearFailures() async {
    await _settings.set(failuresKey, null);
    await _settings.set(waitUntilKey, null);
  }
}
