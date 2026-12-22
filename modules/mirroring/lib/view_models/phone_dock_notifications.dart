import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart' show PhoneApp;
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';
import 'package:mirroring/view_models/phone_dock_media.dart';

/// One phone's notifications, in its desktop's notification panel.
/// Opening one brings its app up on the desktop; it stays until it is
/// dismissed, here or on the phone. Ongoing ones, such as a download, sit
/// apart and end on the phone.
class PhoneDockNotifications extends ChangeNotifier
    implements NotificationProvider {
  PhoneDockNotifications(
    this._phone, {
    required this.deviceId,
    required String deviceName,
    PhoneDockMedia? media,
  }) : source = deviceName,
       _media = media {
    _phone.addListener(notifyListeners);
    media?.addListener(notifyListeners);
  }

  final PhoneNotifications _phone;
  final String deviceId;

  /// The phone's media control: a player's notification doesn't show
  /// again beside it.
  final PhoneDockMedia? _media;

  @override
  final String source;

  @override
  List<DesktopNotification> get notifications {
    final hint = _phone.replyHint;
    return [
      for (final notice in _shown())
        DesktopNotification(
          id: NotificationId(notice.key),
          // The id the desktop gives the app, as PhoneDesktop.appIdOf.
          app: AppId(notice.appPackage),
          appName: notice.appName,
          time: notice.postedAt,
          lines: [(title: notice.title, body: notice.text)],
          replyHint: switch (notice.canReply) {
            true => hint,
            false => null,
          },
          ongoing: notice.ongoing,
          progress: switch (notice.progress) {
            final PhoneNoticeProgress bar when bar.indeterminate =>
              const NotificationProgress.indeterminate(),
            final PhoneNoticeProgress bar => NotificationProgress(
              current: bar.current,
              max: bar.max,
            ),
            null => null,
          },
        ),
    ];
  }

  /// The phone keeps its own Do Not Disturb.
  @override
  bool? get doNotDisturb => null;

  @override
  void setDoNotDisturb(bool value) {}

  /// Opens a notification as tapping it on the phone does, and brings what
  /// it opened to the desktop; set by the desktop.
  bool Function(PhoneNotice notice)? onOpen;

  /// The notification stays, as on the phone until it is dismissed there.
  @override
  bool open(NotificationId id) {
    if ((_find(id), onOpen) case (final notice?, final open?)) {
      return open(notice);
    }

    return false;
  }

  /// Runs [notice]'s own tap on the phone. False when it didn't.
  Future<bool> openOnPhone(PhoneNotice notice) => _phone.open(notice);

  @override
  void perform(NotificationId id, String action) {}

  @override
  Future<void> reply(NotificationId id, String text) async {
    final notice = _find(id);
    if (notice == null || !await _phone.reply(notice, text)) {
      throw StateError('The reply was not sent');
    }
  }

  /// An ongoing one stays: it ends on the phone.
  @override
  void dismiss(NotificationId id) {
    if (_find(id) case final notice? when !notice.ongoing) {
      unawaited(_phone.dismiss(notice));
    }
  }

  /// Clear all clears them on the phone too, as its own does, but for the
  /// ongoing ones.
  @override
  void clear() {
    for (final notice in _phone.from(deviceId)) {
      if (!notice.ongoing) {
        unawaited(_phone.dismiss(notice));
      }
    }
  }

  @override
  void dispose() {
    _phone.removeListener(notifyListeners);
    _media?.removeListener(notifyListeners);
    super.dispose();
  }

  /// The app behind [app]'s notifications, by the name and icon they
  /// carry: the only way to know one with no launcher icon, such as
  /// Android System.
  PhoneApp? appOf(AppId app) {
    PhoneApp? found;
    for (final notice in _phone.from(deviceId)) {
      if (notice.appPackage != app.value) {
        continue;
      }

      found = PhoneApp(
        packageName: notice.appPackage,
        label: notice.appName,
        icon: notice.appIcon,
      );
      if (notice.appIcon != null) {
        return found;
      }
    }

    return found;
  }

  /// All but a player's notification while the media control shows it.
  Iterable<PhoneNotice> _shown() => _phone
      .from(deviceId)
      .where(
        (notice) =>
            notice.kind != .media ||
            !(_media?.plays(notice.appPackage) ?? false),
      );

  PhoneNotice? _find(NotificationId id) => _phone
      .from(deviceId)
      .where((notice) => notice.key == id.value)
      .firstOrNull;
}
