import 'package:flutter/foundation.dart';

/// A notification from a paired phone, as the feature that mirrors them
/// shares it with others, such as a desktop of the phone's apps.
@immutable
class PhoneNotice {
  const PhoneNotice({
    required this.deviceId,
    required this.key,
    required this.appPackage,
    required this.appName,
    required this.title,
    required this.text,
    required this.postedAt,
    required this.canReply,
    this.ongoing = false,
    this.progress,
    this.kind = .other,
    this.appIcon,
  });

  final String deviceId;

  /// The phone's key for it.
  final String key;
  final String appPackage;
  final String appName;
  final String title;

  /// What the phone held back, such as a one-time code, says so instead.
  final String text;
  final DateTime postedAt;
  final bool canReply;

  /// Live status rather than news, such as a download, a route or a media
  /// player: shown apart, never popped up, and left alone by Clear all.
  final bool ongoing;

  /// Its progress bar, when it has one.
  final PhoneNoticeProgress? progress;

  final PhoneNoticeKind kind;

  /// A small PNG of its app's icon, when the phone sent one: the only one
  /// there is for an app with no launcher icon, such as Android System.
  final Uint8List? appIcon;
}

/// What a phone notification is about, when the phone says.
enum PhoneNoticeKind {
  other,
  media,
  call,
  navigation,
  progress,
  service,
  alarm,
  stopwatch,
}

/// A notification's progress bar.
@immutable
class PhoneNoticeProgress {
  const PhoneNoticeProgress({
    required this.current,
    required this.max,
    this.indeterminate = false,
  });

  final int current;

  /// 0 for a bar that only shows something is going on.
  final int max;
  final bool indeterminate;

  @override
  bool operator ==(Object other) =>
      other is PhoneNoticeProgress &&
      other.current == current &&
      other.max == max &&
      other.indeterminate == indeterminate;

  @override
  int get hashCode => Object.hash(current, max, indeterminate);
}

/// The phones' notifications. Set by the feature that mirrors them; null
/// where none does. Notifies its listeners on any change.
abstract interface class PhoneNotifications implements Listenable {
  /// What [deviceId] sent that is still here, newest first.
  List<PhoneNotice> from(String deviceId);

  /// The hint of a reply field, in the language on screen.
  String get replyHint;

  /// Dismisses [notice] here and on its phone. An ongoing one stays.
  Future<void> dismiss(PhoneNotice notice);

  /// Sends [text] as the answer to [notice]. False when it wasn't sent.
  Future<bool> reply(PhoneNotice notice, String text);

  /// Opens [notice] on its phone, as tapping it there does: what it is
  /// about comes to the front of the phone's screen. False when it didn't.
  Future<bool> open(PhoneNotice notice);
}
