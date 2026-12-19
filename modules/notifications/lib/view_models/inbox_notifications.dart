import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:notifications/l10n/l10n.dart';
import 'package:notifications/models/models.dart';
import 'package:notifications/view_models/inbox_view_model.dart';

/// The inbox, as other features see the phones' notifications.
class InboxNotifications implements PhoneNotifications {
  InboxNotifications(this._inbox);

  final InboxViewModel _inbox;

  @override
  List<PhoneNotice> from(String deviceId) => [
    for (final item
        in _inbox.byDevice[deviceId] ?? const <MirroredNotification>[])
      PhoneNotice(
        deviceId: item.deviceId,
        key: item.key,
        appPackage: item.appPackage,
        appName: item.appName,
        title: item.title,
        text: item.text,
        postedAt: item.postedAt,
        canReply: item.canReply,
      ),
  ];

  @override
  String get replyHint => platformNotificationsL10n().reply;

  @override
  Future<void> dismiss(PhoneNotice notice) async {
    if (_find(notice) case final item?) {
      await _inbox.dismiss(item);
    }
  }

  @override
  Future<bool> reply(PhoneNotice notice, String text) async {
    if (_find(notice) case final item?) {
      return _inbox.reply(item, text);
    }

    return false;
  }

  @override
  void addListener(VoidCallback listener) => _inbox.addListener(listener);

  @override
  void removeListener(VoidCallback listener) => _inbox.removeListener(listener);

  MirroredNotification? _find(PhoneNotice notice) => _inbox
      .byDevice[notice.deviceId]
      ?.where((item) => item.key == notice.key)
      .firstOrNull;
}
