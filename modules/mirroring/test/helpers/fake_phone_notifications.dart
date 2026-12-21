import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';

/// The phones' notifications, kept here: what is dismissed and answered
/// is remembered.
class FakePhoneNotifications extends ChangeNotifier
    implements PhoneNotifications {
  final List<PhoneNotice> notices = [];
  final List<String> dismissed = [];

  /// What was opened on the phone, by key, and whether it opens.
  final List<String> opened = [];
  bool opens = true;

  /// What the phone does as a notification opens, such as bring an app up.
  void Function()? whenOpened;

  @override
  Future<bool> open(PhoneNotice notice) async {
    opened.add(notice.key);
    if (opens) {
      whenOpened?.call();
    }
    return opens;
  }

  final List<(String, String)> replies = [];

  /// Whether a reply goes through.
  bool sends = true;

  void post(PhoneNotice notice) {
    notices.insert(0, notice);
    notifyListeners();
  }

  @override
  List<PhoneNotice> from(String deviceId) => [
    for (final notice in notices)
      if (notice.deviceId == deviceId) notice,
  ];

  @override
  String get replyHint => 'Reply';

  @override
  Future<void> dismiss(PhoneNotice notice) async {
    dismissed.add(notice.key);
    notices.remove(notice);
    notifyListeners();
  }

  @override
  Future<bool> reply(PhoneNotice notice, String text) async {
    replies.add((notice.key, text));
    return sends;
  }
}

PhoneNotice notice(
  String key, {
  String deviceId = 'ABC123',
  String title = 'Alex',
  String text = 'Lunch?',
  bool canReply = true,
  String appPackage = 'com.google.android.gm',
  bool ongoing = false,
  PhoneNoticeProgress? progress,
  PhoneNoticeKind kind = PhoneNoticeKind.other,
}) => PhoneNotice(
  deviceId: deviceId,
  key: key,
  appPackage: appPackage,
  appName: 'Gmail',
  title: title,
  text: text,
  postedAt: DateTime(2026, 12, 19, 9),
  canReply: canReply,
  ongoing: ongoing,
  progress: progress,
  kind: kind,
);
