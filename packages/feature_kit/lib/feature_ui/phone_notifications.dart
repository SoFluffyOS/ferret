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
}

/// The phones' notifications. Set by the feature that mirrors them; null
/// where none does. Notifies its listeners on any change.
abstract interface class PhoneNotifications implements Listenable {
  /// What [deviceId] sent that is still here, newest first.
  List<PhoneNotice> from(String deviceId);

  /// The hint of a reply field, in the language on screen.
  String get replyHint;

  /// Dismisses [notice] here and on its phone.
  Future<void> dismiss(PhoneNotice notice);

  /// Sends [text] as the answer to [notice]. False when it wasn't sent.
  Future<bool> reply(PhoneNotice notice, String text);
}
