import 'dart:async';
import 'dart:math';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:shell/services/biometric_unlock.dart';
import 'package:shell/services/hidden_lock.dart';
import 'package:shell/services/pin_hash.dart';
import 'package:shell/services/pin_hasher.dart';
import 'package:shell/services/pin_record.dart';
import 'package:shell/services/unlock_result.dart';
import 'package:shell/services/uptime.dart';

/// The Ferret PIN, separate from the computer's own sign-in, and whether
/// Ferret is locked behind it right now.
///
/// [secrets] keeps one [PinRecord]: a hash of the PIN, never the PIN, and
/// the wrong tries with the wait they started. After [freeTries] wrong
/// PINs in a row each check waits, from [firstWait] doubling up to
/// [longestWait]; a try counts before it is checked, so quitting Ferret
/// mid-check doesn't take it back, and a try that can't be counted isn't
/// checked. A wait ends once both the clock and the time since Ferret
/// started ([uptime]) say it has passed, so moving the clock forward
/// doesn't end it early.
///
/// Settings and [markerSecrets] each keep a mark that the lock is on.
/// When a mark is there but the record is gone or unreadable, Ferret
/// stays locked, and only starting over ([reset]) opens it: removing a
/// file doesn't remove the lock. When the secret store fails to answer,
/// Ferret stays locked too ([isStoreUnavailable]) and asks it again.
///
/// Checks, setting, changing and forgetting the PIN run one at a time, so
/// one never writes back what another just replaced.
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
    Duration Function()? uptime,
    this.defaultHiddenLock = HiddenLock.never,
  }) : _secrets = secrets,
       _settings = settings,
       _markerSecrets = markerSecrets,
       _hasher = hasher,
       _biometrics = biometrics,
       _clock = clock ?? DateTime.now,
       _uptime = uptime ?? Uptime.following(clock);

  /// Secret store key of the [PinRecord].
  static const pinKey = 'app_lock.pin';

  /// Settings and secret store key of the mark that the lock is on.
  static const onKey = 'app_lock.on';

  /// Settings: whether the system's biometric prompt may unlock Ferret.
  static const biometricsKey = 'app_lock.biometrics';

  /// Settings: the [HiddenLock] picked, by name.
  static const hiddenLockKey = 'app_lock.hidden_lock';

  /// Settings: minutes hidden before locking, as an older Ferret kept
  /// them (0 was Never). Moved to [hiddenLockKey] on [load].
  static const oldHiddenMinutesKey = 'app_lock.hidden_minutes';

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
  final Duration Function() _uptime;

  /// When Ferret locks once hidden, until the person picks.
  final HiddenLock defaultHiddenLock;

  PinRecord? _record;
  bool _isUnreadable = false;
  bool _isStoreUnavailable = false;
  bool _isLocked = false;
  bool _isChecking = false;
  int _prompts = 0;
  bool _pinSinceStart = false;
  BiometricKind? _biometricKind;
  int _locks = 0;
  int _lockRequests = 0;
  int _autoPrompted = -1;
  ({Duration startedAt, Duration length})? _waitUptime;
  Future<void> _queue = Future.value();
  int _queued = 0;

  /// Reads the PIN, and locks when the lock is on.
  Future<void> load() async {
    await _moveOldHiddenLock();
    await _readRecord();
    _isLocked = isEnabled;
    _locks++;
    _biometricKind = await _biometrics?.available();
    notifyListeners();
  }

  /// Asks the secret store for the PIN again, after it failed to answer
  /// ([isStoreUnavailable]). Ferret stays locked unless the store now says
  /// there is no lock at all. Checking a PIN asks again too.
  Future<void> retryLoad() => _serial(() async {
    if (!_isStoreUnavailable) {
      return;
    }

    await _readRecord();
    _isLocked = _isLocked && isEnabled;
    notifyListeners();
  });

  bool get isEnabled => _record != null || _isUnreadable || _isStoreUnavailable;

  /// The lock is on but its PIN can't be read: no PIN opens Ferret.
  bool get isUnreadable => _isUnreadable;

  /// The lock is on, but the system's secret store didn't answer when its
  /// PIN was read, so no PIN can be checked yet. Unlike [isUnreadable] this
  /// may pass: [retryLoad] or the next try asks again.
  bool get isStoreUnavailable => _isStoreUnavailable;

  @override
  bool get isLocked => _isLocked;

  /// A PIN is being checked right now, which takes a moment on purpose.
  bool get isChecking => _isChecking;

  /// The system's prompt shows right now. It takes the focus, so a Mac
  /// keeps the menubar popover open meanwhile.
  bool get isPrompting => _prompts > 0;

  /// Every view of Ferret is hidden, such as a Mac's closed popover. The
  /// lock screen keeps its system prompt until one shows: nobody is there
  /// to see why it asks.
  bool get isHidden => _isHidden;
  bool _isHidden = false;

  void setHidden(bool hidden) {
    if (_isHidden == hidden) {
      return;
    }

    _isHidden = hidden;
    notifyListeners();
  }

  static bool isValidPin(String pin) => _pinPattern.hasMatch(pin);

  /// What this device's system prompt is, or null when it has none. Read
  /// on [load] and again by [refreshBiometrics].
  BiometricKind? get biometricKind => _biometricKind;

  /// Whether the owner let the system prompt unlock Ferret.
  bool get biometricsOn =>
      isEnabled &&
      _biometricKind != null &&
      (_settings.get<bool>(biometricsKey) ?? false);

  /// Whether the system prompt may unlock Ferret right now: it's on, and
  /// the PIN was entered once since Ferret started or the PIN changed.
  bool get canUseBiometrics =>
      biometricsOn && _pinSinceStart && !_isUnreadable && !_isStoreUnavailable;

  /// Asks the system again what prompt it has, as one may have been set up
  /// or removed since: when Ferret comes back, and before a prompt shows.
  Future<void> refreshBiometrics() async {
    final kind = await _biometrics?.available();
    if (kind == _biometricKind) {
      return;
    }

    _biometricKind = kind;
    notifyListeners();
  }

  /// Whether the lock screen should offer the system prompt on its own:
  /// once each time Ferret locks, however many views show it.
  bool claimAutoPrompt() {
    if (!canUseBiometrics || _isHidden || _autoPrompted == _locks) {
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
    if (biometrics == null) {
      return false;
    }

    await refreshBiometrics();
    if (_biometricKind == null) {
      return false;
    }

    return _prompt(biometrics, reason);
  }

  /// Unlocks with the system prompt, showing [reason] in it. A failed or
  /// cancelled prompt leaves Ferret locked and counts as no try, and so
  /// does Ferret locking again or biometrics turned off while the prompt
  /// shows.
  Future<bool> unlockWithBiometrics(String reason) async {
    final biometrics = _biometrics;
    if (!_isLocked || biometrics == null || !canUseBiometrics) {
      return false;
    }

    final requests = _lockRequests;
    await refreshBiometrics();
    if (!canUseBiometrics) {
      return false;
    }

    final passed = await _prompt(biometrics, reason);
    if (!passed ||
        !_isLocked ||
        requests != _lockRequests ||
        !canUseBiometrics) {
      return false;
    }

    _isLocked = false;
    notifyListeners();
    return true;
  }

  Future<bool> _prompt(BiometricUnlock biometrics, String reason) async {
    _prompts++;
    notifyListeners();
    try {
      return await biometrics.authenticate(reason);
    } finally {
      _prompts--;
      notifyListeners();
    }
  }

  int get failures => _record?.failures ?? 0;

  /// Until when nothing is checked, or null when a PIN may be tried now.
  /// A clock set back before the wait started starts what is left of it
  /// again from now, and no wait is ever longer than [longestWait].
  DateTime? get waitUntil {
    final record = _record;
    final until = record?.waitUntil;
    if (record == null || until == null) {
      return null;
    }

    final now = _clock();
    if (record.waitStartedAt case final started? when now.isBefore(started)) {
      return _waitAgain(record, now, _uptimeLeft ?? until.difference(started));
    }

    final byUptime = now.add(_uptimeLeft ?? Duration.zero);
    final latest = switch (byUptime.isAfter(until)) {
      true => byUptime,
      false => until,
    };
    if (!latest.isAfter(now)) {
      return null;
    }

    final cap = now.add(longestWait);
    if (latest.isAfter(cap)) {
      return cap;
    }

    return latest;
  }

  /// What is left of the wait by the time since Ferret started, or null
  /// when no wait started since.
  Duration? get _uptimeLeft {
    final wait = _waitUptime;
    if (wait == null) {
      return null;
    }

    final passed = _uptime() - wait.startedAt;
    if (passed.isNegative) {
      return wait.length;
    }

    return wait.length - passed;
  }

  /// Starts what is left of a wait, [left], again at [now], once the clock
  /// went back.
  DateTime? _waitAgain(PinRecord record, DateTime now, Duration left) {
    final capped = _clamp(left);
    final until = now.add(capped);
    _keepWaiting(record.waiting(from: now, until: until), capped);
    unawaited(_serial(_saveCurrent));
    if (capped <= Duration.zero) {
      return null;
    }

    return until;
  }

  /// How long until a PIN may be tried; zero when it may now.
  Duration get waitLeft => switch (waitUntil) {
    final until? => until.difference(_clock()),
    null => Duration.zero,
  };

  /// When Ferret locks once it's hidden.
  HiddenLock get hiddenLock =>
      HiddenLock.byName(_settings.get<String>(hiddenLockKey)) ??
      switch (_settings.get<int>(oldHiddenMinutesKey)) {
        final minutes? => HiddenLock.fromMinutes(minutes),
        null => defaultHiddenLock,
      };

  /// How long Ferret may stay hidden before it locks: zero right away,
  /// null never.
  Duration? get hiddenDelay => hiddenLock.delay;

  Future<void> setHiddenLock(HiddenLock choice) async {
    await _settings.set(hiddenLockKey, choice.name);
    await _settings.set(oldHiddenMinutesKey, null);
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

  /// Locks Ferret now, when a PIN is set. Asked while already locked, it
  /// still stops a PIN check or prompt under way from unlocking it.
  void lock() {
    if (!isEnabled) {
      return;
    }

    _lockRequests++;
    if (_isLocked) {
      return;
    }

    _isLocked = true;
    _locks++;
    notifyListeners();
  }

  /// Unlocks with [pin]. When it's right but Ferret was locked again
  /// meanwhile (the screen slept mid-check), it says [UnlockDone] and
  /// stays locked.
  Future<UnlockResult> unlock(String pin) async {
    if (!_isLocked) {
      return const UnlockDone();
    }

    final requests = _lockRequests;
    final result = await _serial(() => _checkNow(pin));
    if (result is! UnlockDone || !_isLocked) {
      return result;
    }

    if (requests == _lockRequests) {
      _isLocked = false;
    }

    notifyListeners();
    return result;
  }

  /// Whether [pin] is the PIN, counting a wrong one like the lock screen
  /// does.
  Future<UnlockResult> checkPin(String pin) => _serial(() => _checkNow(pin));

  /// Sets the first PIN, and with it the lock. Ferret stays unlocked.
  /// False when the secret store couldn't save it, or a PIN is set
  /// already (one set up elsewhere meanwhile): nothing changed then.
  Future<bool> setPin(String pin) async {
    if (!isValidPin(pin)) {
      throw ArgumentError('A PIN has 4 to 6 digits');
    }

    final hash = await _hasher.create(pin);
    return _serial(() async {
      if (isEnabled) {
        return false;
      }

      final stored = await _read(_secrets, pinKey);
      if (stored.failed || stored.value != null) {
        return false;
      }

      return _storeNow(hash);
    });
  }

  /// Replaces the PIN with [next] once [current] is the PIN.
  /// [UnlockStoreError] when the new one couldn't be saved.
  Future<UnlockResult> changePin(String current, String next) {
    if (!isValidPin(next)) {
      throw ArgumentError('A PIN has 4 to 6 digits');
    }

    // Made beside the check rather than after it, so changing the PIN
    // takes about as long as one check.
    final nextHash = _hasher.create(next);

    return _serial(() async {
      final result = await _checkNow(current);
      if (result is! UnlockDone) {
        nextHash.ignore();
        return result;
      }

      if (!await _storeNow(await nextHash)) {
        return const UnlockStoreError();
      }

      return result;
    });
  }

  /// Turns the lock off, once [pin] is the PIN. [UnlockStoreError] when
  /// the PIN couldn't be removed: it still holds then.
  Future<UnlockResult> disable(String pin) => _serial(() async {
    final result = await _checkNow(pin);
    if (result is! UnlockDone) {
      return result;
    }

    if (!await _forgetNow()) {
      return const UnlockStoreError();
    }

    return result;
  });

  /// Forgets the PIN and its marks, and opens Ferret, for starting over
  /// once everything private on this device was cleared.
  ///
  /// Throws a [StateError] when the PIN or a mark couldn't be removed:
  /// Ferret stays locked then, and calling it again may work.
  Future<void> reset() => _serial(() async {
    if (!await _forgetNow()) {
      throw StateError('The Ferret PIN could not be removed');
    }
  });

  /// False when something couldn't be removed. The marks go first and the
  /// record last, so whatever stays still holds the lock on its own, and
  /// trying again picks up where this stopped.
  Future<bool> _forgetNow() async {
    if (!await _unmark() || !await _delete(_secrets, pinKey)) {
      return false;
    }

    await _saveSetting(biometricsKey, null);
    _pinSinceStart = false;
    _record = null;
    _waitUptime = null;
    _isUnreadable = false;
    _isStoreUnavailable = false;
    _isLocked = false;
    notifyListeners();
    return true;
  }

  Future<bool> _storeNow(PinHash hash) async {
    final record = PinRecord(hash: hash);
    if (!await _write(record)) {
      return false;
    }

    _record = record;
    _waitUptime = null;
    await _markOn();
    _isUnreadable = false;
    _isStoreUnavailable = false;
    _pinSinceStart = false;
    notifyListeners();
    return true;
  }

  /// One task at a time, so pressing Enter twice counts as two tries in a
  /// row rather than two at once, and starting over waits for a check.
  ///
  /// With nothing queued the task starts at once rather than after a
  /// future made earlier, which may belong to another zone.
  ///
  /// The task takes its place in the queue before it starts, so one it
  /// queues while starting (saving a wait the clock moved) runs after it,
  /// and whatever comes next waits for both.
  Future<T> _serial<T>(Future<T> Function() task) {
    final previous = _queue;
    final isIdle = _queued == 0;
    final done = Completer<void>();
    _queued++;
    _queue = done.future;

    final result = switch (isIdle) {
      true => task(),
      false => previous.then((_) => task()),
    };
    unawaited(
      result.then<void>((_) {}, onError: (Object _) {}).whenComplete(() {
        _queued--;
        done.complete();
      }),
    );
    return result;
  }

  Future<UnlockResult> _checkNow(String pin) async {
    if (_isStoreUnavailable) {
      await _readRecord();
      notifyListeners();
    }

    if (_isStoreUnavailable) {
      return const UnlockStoreError();
    }

    if (_isUnreadable) {
      return const UnlockUnavailable();
    }

    if (waitUntil case final until?) {
      return UnlockWaiting(until);
    }

    final record = _record;
    if (record == null) {
      return const UnlockDone();
    }

    final counted = record.withFailures(record.failures + 1);
    if (!await _write(_provisional(counted))) {
      return const UnlockStoreError();
    }

    _record = counted;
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
      _waitUptime = null;
      _record = counted.cleared();
      await _saveCurrent();
      notifyListeners();
      return const UnlockDone();
    }

    final count = counted.failures;
    if (count < freeTries) {
      notifyListeners();
      return UnlockWrongPin(freeTries - count);
    }

    final now = _clock();
    final wait = waitFor(count);
    final until = now.add(wait);
    _keepWaiting(counted.waiting(from: now, until: until), wait);
    await _saveCurrent();
    notifyListeners();
    return UnlockWaiting(until);
  }

  /// What [counted] is saved as while its PIN is checked: with the wait a
  /// wrong one would start already in it, so quitting Ferret mid-check
  /// doesn't skip the wait. A right PIN clears it again.
  PinRecord _provisional(PinRecord counted) {
    final wait = waitFor(counted.failures);
    if (wait <= Duration.zero) {
      return counted;
    }

    final now = _clock();
    return counted.waiting(from: now, until: now.add(wait));
  }

  /// Reads the record and the marks. A store that fails to answer leaves
  /// the lock on when anything says it is, rather than calling the PIN
  /// gone; one that answers with nothing there and no mark leaves it off.
  Future<void> _readRecord() async {
    final stored = await _read(_secrets, pinKey);
    final ownMark = await _read(_secrets, onKey);
    final otherMark = await _readMarker();
    final marked =
        (_settings.get<bool>(onKey) ?? false) ||
        ownMark.value != null ||
        otherMark.value != null;
    if (stored.failed) {
      // A mark kept apart from the record can be removed with the files;
      // then the record's own mark, unread, may be all that says the lock
      // is on.
      final ownMarkUnknown = ownMark.failed && _markerSecrets != null;
      _isStoreUnavailable = marked || otherMark.failed || ownMarkUnknown;
      _isUnreadable = false;
      return;
    }

    final record = PinRecord.decode(stored.value);
    _isStoreUnavailable = false;
    _record = record;
    _isUnreadable = record == null && (marked || stored.value != null);
    if (record == null) {
      return;
    }

    await _resumeWait(record);
    await _markOn(
      inSettings: _settings.get<bool>(onKey) ?? false,
      inSecrets: ownMark.value != null,
      inMarker: otherMark.value != null,
    );
  }

  /// After a start, a wait the clock says is still on goes on for what is
  /// left of it. One the clock says is over, or further off than it can
  /// be, starts again from now: moving the clock and restarting Ferret
  /// doesn't skip it.
  Future<void> _resumeWait(PinRecord record) async {
    _waitUptime = null;
    final until = record.waitUntil;
    if (until == null || record.failures < freeTries) {
      return;
    }

    final now = _clock();
    final length = _clamp(waitFor(record.failures));
    final left = until.difference(now);
    if (left > Duration.zero && left <= length) {
      _waitUptime = (startedAt: _uptime(), length: left);
      return;
    }

    _keepWaiting(record.waiting(from: now, until: now.add(length)), length);
    await _saveCurrent();
  }

  void _keepWaiting(PinRecord record, Duration length) {
    _record = record;
    _waitUptime = (startedAt: _uptime(), length: length);
  }

  static Duration _clamp(Duration wait) {
    if (wait > longestWait) {
      return longestWait;
    }

    if (wait.isNegative) {
      return Duration.zero;
    }

    return wait;
  }

  /// Saves the record kept here. When the store can't, it stays here
  /// anyway, so a wait still holds until Ferret quits.
  Future<void> _saveCurrent() async {
    if (_record case final record?) {
      await _write(record);
    }
  }

  Future<bool> _write(PinRecord record) async {
    try {
      await _secrets.write(pinKey, record.encode());
      return true;
    } on Object catch (error) {
      printWarning('The PIN record could not be saved', error);
      return false;
    }
  }

  Future<void> _moveOldHiddenLock() async {
    final minutes = _settings.get<int>(oldHiddenMinutesKey);
    if (minutes == null) {
      return;
    }

    if (_settings.get<String>(hiddenLockKey) == null) {
      await _settings.set(hiddenLockKey, HiddenLock.fromMinutes(minutes).name);
    }

    await _settings.set(oldHiddenMinutesKey, null);
  }

  /// Writes the marks that the lock is on, leaving out the ones there
  /// already. One that can't be written is only logged: the record keeps
  /// the lock on by itself.
  Future<void> _markOn({
    bool inSettings = false,
    bool inSecrets = false,
    bool inMarker = false,
  }) async {
    if (!inSettings) {
      await _saveSetting(onKey, true);
    }

    if (!inSecrets) {
      await _writeMark(_secrets);
    }

    if (_markerSecrets case final store? when !inMarker) {
      await _writeMark(store);
    }
  }

  /// Removes every mark; false when one stays.
  Future<bool> _unmark() async {
    var removed = await _saveSetting(onKey, null);
    for (final store in [_secrets, ?_markerSecrets]) {
      removed = await _delete(store, onKey) && removed;
    }

    return removed;
  }

  static Future<void> _writeMark(SecretStore store) async {
    try {
      await store.write(onKey, '1');
    } on Object catch (error) {
      printWarning('The lock mark could not be saved', error);
    }
  }

  Future<bool> _saveSetting(String key, Object? value) async {
    try {
      await _settings.set(key, value);
      return true;
    } on Object catch (error) {
      printWarning('A lock setting could not be saved', error);
      return false;
    }
  }

  Future<({String? value, bool failed})> _readMarker() async {
    final store = _markerSecrets;
    if (store == null) {
      return (value: null, failed: false);
    }

    return _read(store, onKey);
  }

  static Future<({String? value, bool failed})> _read(
    SecretStore store,
    String key,
  ) async {
    try {
      return (value: await store.read(key), failed: false);
    } on Object catch (error) {
      printWarning('A lock item could not be read', error);
      return (value: null, failed: true);
    }
  }

  static Future<bool> _delete(SecretStore store, String key) async {
    try {
      await store.delete(key);
      return true;
    } on Object catch (error) {
      printWarning('A lock item could not be removed', error);
      return false;
    }
  }
}
