import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:shell/services/private_previews.dart';

/// What a notice says while Ferret is locked behind its PIN: the same
/// words for every notice, so nothing about it shows.
typedef LockedCover = ({String title, String body});

/// Shows notices for every feature, covering private ones (see
/// [PrivateContent]) when their device's previews are off here, or while
/// the screen is locked or another account is in front ([isAtScreen]).
///
/// While Ferret is locked behind its PIN ([lock]) every notice is covered
/// by [lockedCover], with no buttons, and taps or answers that still come
/// in are dropped. Locking, or starting locked, takes away every notice
/// Ferret has in the system's list ([cancelAll]), from this run or an
/// earlier one, so nobody reads or answers them there. Ongoing notices
/// come back covered, and as they were once Ferret unlocks.
class PrivateNotifier implements LocalNotifier {
  PrivateNotifier(
    this._notifier, {
    required PrivatePreviews previews,
    required bool Function() isAtScreen,
    required String Function() coverBody,
    required Future<void> Function() cancelAll,
    AppLockStatus? lock,
    LockedCover Function()? lockedCover,
  }) : _previews = previews,
       _isAtScreen = isAtScreen,
       _coverBody = coverBody,
       _cancelAll = cancelAll,
       _lock = lock,
       _lockedCover = lockedCover {
    lock?.addListener(_onLockChanged);
    _onLockChanged();
  }

  final LocalNotifier _notifier;
  final PrivatePreviews _previews;
  final bool Function() _isAtScreen;
  final String Function() _coverBody;
  final Future<void> Function() _cancelAll;
  final AppLockStatus? _lock;
  final LockedCover Function()? _lockedCover;

  /// Ongoing notices showing now, as features asked for them, such as
  /// "Controlled by Pixel · Stop".
  final Map<String, LocalNotice> _ongoing = {};

  /// The latest [show] of each id still waiting for [_clearing]: a
  /// [cancel] or a newer [show] meanwhile stops it.
  final Map<String, Object> _waiting = {};
  bool _wasLocked = false;
  Future<void> _clearing = Future.value();

  bool get _isLocked => _lock?.isLocked ?? false;

  /// Whether [notice] may show what it says right now.
  bool shows(LocalNotice notice) {
    if (_isLocked) {
      return false;
    }

    final private = notice.private;
    if (private == null) {
      return true;
    }

    return _isAtScreen() && _previews.showsFrom(private.deviceId);
  }

  @override
  Future<void> show(LocalNotice notice) async {
    if (notice.ongoing) {
      _ongoing[notice.id] = notice;
    }

    final turn = Object();
    _waiting[notice.id] = turn;
    await _clearing;
    if (!identical(_waiting[notice.id], turn)) {
      return;
    }

    _waiting.remove(notice.id);
    return _deliver(notice);
  }

  @override
  Future<void> cancel(String id) {
    _ongoing.remove(id);
    _waiting.remove(id);
    return _notifier.cancel(id);
  }

  @override
  Stream<NoticeResponse> get responses =>
      _notifier.responses.where((_) => !_isLocked);

  void dispose() => _lock?.removeListener(_onLockChanged);

  Future<void> _deliver(LocalNotice notice) {
    if (_isLocked) {
      return _notifier.show(_lockedNotice(notice));
    }

    if (shows(notice)) {
      return _notifier.show(notice);
    }

    return _notifier.show(notice.covered(_coverBody()));
  }

  LocalNotice _lockedNotice(LocalNotice notice) {
    final cover = switch (_lockedCover) {
      final cover? => cover(),
      null => (title: '', body: _coverBody()),
    };

    return LocalNotice(
      id: notice.id,
      channel: notice.channel,
      title: cover.title,
      body: cover.body,
      silent: notice.silent,
      ongoing: notice.ongoing,
      public: true,
    );
  }

  void _onLockChanged() {
    final isLocked = _isLocked;
    if (isLocked == _wasLocked) {
      return;
    }

    _wasLocked = isLocked;
    _clearing = _clearing.then(
      (_) => switch (isLocked) {
        true => _clear(),
        false => _showOngoing(),
      },
    );
    unawaited(_clearing);
  }

  Future<void> _clear() async {
    try {
      await _cancelAll();
    } on Object catch (error) {
      printWarning('Could not take notices away on lock', error);
    }

    await _showOngoing();
  }

  Future<void> _showOngoing() async {
    for (final notice in [..._ongoing.values]) {
      if (!identical(_ongoing[notice.id], notice)) {
        continue;
      }

      try {
        await _deliver(notice);
      } on Object catch (error) {
        printWarning('Could not show an ongoing notice again', error);
      }
    }
  }
}
