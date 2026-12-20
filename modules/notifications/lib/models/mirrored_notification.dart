import 'dart:typed_data';

import 'package:feature_kit/feature_kit.dart';

/// A button of a mirrored notification.
class MirroredAction {
  const MirroredAction({
    required this.id,
    required this.title,
    required this.isReply,
  });

  final String id;
  final String title;
  final bool isReply;
}

/// A notification from another device, shown on this one.
class MirroredNotification {
  const MirroredNotification({
    required this.deviceId,
    required this.key,
    required this.appPackage,
    required this.appName,
    required this.title,
    required this.text,
    required this.postedAt,
    required this.isConversation,
    this.actions = const [],
    this.appIcon,
    this.textHidden = false,
    this.ongoing = false,
    this.progress,
    this.kind = .other,
  });

  final String deviceId;

  /// The source device's key for it.
  final String key;
  final String appPackage;
  final String appName;
  final String title;
  final String text;
  final DateTime postedAt;
  final bool isConversation;
  final List<MirroredAction> actions;
  final Uint8List? appIcon;

  /// The phone held the text back: it looked like a one-time code.
  final bool textHidden;

  /// Live status, such as a download or a route: listed apart, never
  /// popped up.
  final bool ongoing;

  /// Its progress bar, when it has one.
  final PhoneNoticeProgress? progress;
  final PhoneNoticeKind kind;

  /// The same notification with [text] in place of its own.
  MirroredNotification withText(String text) => MirroredNotification(
    deviceId: deviceId,
    key: key,
    appPackage: appPackage,
    appName: appName,
    title: title,
    text: text,
    postedAt: postedAt,
    isConversation: isConversation,
    actions: actions,
    appIcon: appIcon,
    textHidden: textHidden,
    ongoing: ongoing,
    progress: progress,
    kind: kind,
  );

  /// The first action that takes typed text, if any.
  MirroredAction? get replyAction {
    for (final action in actions) {
      if (action.isReply) {
        return action;
      }
    }

    return null;
  }

  bool get canReply => replyAction != null;

  /// The line to show as the heading: the title, or the app when it has none.
  String get heading => switch (title.isEmpty) {
    true => appName,
    false => title,
  };
}
