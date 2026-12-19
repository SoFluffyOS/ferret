import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';

/// One phone's notifications, in its desktop's notification panel.
/// Opening one brings its app up on the desktop; it stays until it is
/// dismissed, here or on the phone.
class PhoneDockNotifications extends ChangeNotifier
    implements NotificationProvider {
  PhoneDockNotifications(
    this._phone, {
    required this.deviceId,
    required String deviceName,
  }) : source = deviceName {
    _phone.addListener(notifyListeners);
  }

  final PhoneNotifications _phone;
  final String deviceId;

  @override
  final String source;

  @override
  List<DesktopNotification> get notifications {
    final hint = _phone.replyHint;
    return [
      for (final notice in _phone.from(deviceId))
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
        ),
    ];
  }

  /// The phone keeps its own Do Not Disturb.
  @override
  bool? get doNotDisturb => null;

  @override
  void setDoNotDisturb(bool value) {}

  /// The desktop brings the app up; the notification stays, as on the
  /// phone until it is dismissed there.
  @override
  void open(NotificationId id) {}

  @override
  void perform(NotificationId id, String action) {}

  @override
  Future<void> reply(NotificationId id, String text) async {
    final notice = _find(id);
    if (notice == null || !await _phone.reply(notice, text)) {
      throw StateError('The reply was not sent');
    }
  }

  @override
  void dismiss(NotificationId id) {
    if (_find(id) case final notice?) {
      unawaited(_phone.dismiss(notice));
    }
  }

  /// Clear all clears them on the phone too, as its own does.
  @override
  void clear() {
    for (final notice in _phone.from(deviceId)) {
      unawaited(_phone.dismiss(notice));
    }
  }

  @override
  void dispose() {
    _phone.removeListener(notifyListeners);
    super.dispose();
  }

  PhoneNotice? _find(NotificationId id) => _phone
      .from(deviceId)
      .where((notice) => notice.key == id.value)
      .firstOrNull;
}
