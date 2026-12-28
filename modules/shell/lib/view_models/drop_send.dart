import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:shell/models/models.dart';

/// One drop on its way: what was dropped, where it goes, and how that is
/// going. `OsDropViewModel` owns it and is the only one to change it.
class DropSend {
  DropSend.files({
    required this.target,
    required this.paths,
    this.folderCount = 0,
  }) : kind = .files,
       text = '',
       itemCount = paths.length;

  /// Text, or a link, as [kind] says.
  DropSend.text({required this.target, required this.text, required this.kind})
    : paths = const [],
      folderCount = 0,
      itemCount = 1;

  final FilesDropTarget target;
  final DropKind kind;
  final List<String> paths;
  final String text;

  /// Everything dropped, folders included.
  final int itemCount;

  /// How many of [itemCount] are folders.
  final int folderCount;

  DropPhase phase = const DropSending(0);

  /// Whether the person put its card away. It goes on, and only a failure
  /// brings the card back.
  bool isHidden = false;

  /// Whether the card with its failure was in view when something was
  /// dragged over it, so the next drop may take its place.
  bool isRead = false;

  /// The feature taking it: null from it when none does.
  Future<FilesSend?>? sending;

  /// Set once a feature took it.
  FilesSend? handle;
  StreamSubscription<FilesSendProgress>? progress;

  /// Takes the card away a moment after everything arrived.
  Timer? sentTimer;

  /// The paired device it goes to, or null for every connected one.
  String? get deviceId => switch (target) {
    DeviceDropTarget(:final deviceId) => deviceId,
    AllDevicesDropTarget() || PaneDropTarget() || ReceiverDropTarget() => null,
  };

  bool get canCancel => phase is DropSending && handle?.cancel != null;

  /// The same drop, to send once more. The feature that has it goes on
  /// with it when it can; otherwise it has to be handed to one again.
  DropSend again() {
    final next = switch (kind) {
      DropKind.files => DropSend.files(
        target: target,
        paths: paths,
        folderCount: folderCount,
      ),
      .text || .link => DropSend.text(target: target, text: text, kind: kind),
    };
    if (handle?.retry case final retry?) {
      next.sending = Future.value(retry());
    }

    return next;
  }

  /// Stops watching it; the send itself goes on.
  void unwatch() {
    sentTimer?.cancel();
    unawaited(progress?.cancel());
  }
}
