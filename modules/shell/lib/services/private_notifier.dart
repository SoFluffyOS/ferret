import 'dart:async';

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
/// in are dropped. Locking takes away the notices that already show, so
/// nobody reads or answers them from the system's list.
class PrivateNotifier implements LocalNotifier {
  PrivateNotifier(
    this._notifier, {
    required PrivatePreviews previews,
    required bool Function() isAtScreen,
    required String Function() coverBody,
    AppLockStatus? lock,
    LockedCover Function()? lockedCover,
  }) : _previews = previews,
       _isAtScreen = isAtScreen,
       _coverBody = coverBody,
       _lock = lock,
       _lockedCover = lockedCover {
    lock?.addListener(_onLockChanged);
  }

  final LocalNotifier _notifier;
  final PrivatePreviews _previews;
  final bool Function() _isAtScreen;
  final String Function() _coverBody;
  final AppLockStatus? _lock;
  final LockedCover Function()? _lockedCover;

  /// Notices showing now that a lock takes away; ongoing ones stay, since
  /// they say something is going on, such as "Controlled by Pixel".
  final Set<String> _showing = {};
  static const _keptIds = 200;
  bool _wasLocked = false;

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
  Future<void> show(LocalNotice notice) {
    if (_isLocked) {
      return _notifier.show(_lockedNotice(notice));
    }

    if (!notice.ongoing) {
      _showing
        ..remove(notice.id)
        ..add(notice.id);
      if (_showing.length > _keptIds) {
        _showing.remove(_showing.first);
      }
    }

    if (shows(notice)) {
      return _notifier.show(notice);
    }

    return _notifier.show(notice.covered(_coverBody()));
  }

  @override
  Future<void> cancel(String id) {
    _showing.remove(id);
    return _notifier.cancel(id);
  }

  @override
  Stream<NoticeResponse> get responses =>
      _notifier.responses.where((_) => !_isLocked);

  void dispose() => _lock?.removeListener(_onLockChanged);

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
    if (!isLocked) {
      return;
    }

    final showing = [..._showing];
    _showing.clear();
    for (final id in showing) {
      unawaited(_notifier.cancel(id));
    }
  }
}
