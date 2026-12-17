/// Something open on a phone: one of its tasks, on one of its displays.
class PhoneTask {
  const PhoneTask({
    required this.taskId,
    required this.packageName,
    required this.displayId,
    int? rootTaskId,
    this.visible = false,
    this.sharesRoot = false,
  }) : rootTaskId = rootTaskId ?? taskId;

  /// Android's id for the task itself.
  final int taskId;

  /// The root task it sits in: what `am display move-stack` moves. A plain
  /// app's root task is the task itself.
  final int rootTaskId;

  /// The app at the bottom of the task, the one that opened it.
  final String packageName;

  /// 0 for the phone's own screen.
  final int displayId;

  /// On screen right now, rather than waiting in Recents.
  final bool visible;

  /// Its root task holds other tasks too, such as both halves of a split
  /// screen: moving the root would move them all.
  final bool sharesRoot;

  /// On the phone's own screen, rather than on a display Ferret made.
  bool get onPhone => displayId == 0;

  /// It can move to a display of its own without taking anything else.
  bool get movesAlone => !sharesRoot;

  @override
  bool operator ==(Object other) =>
      other is PhoneTask &&
      other.taskId == taskId &&
      other.rootTaskId == rootTaskId &&
      other.packageName == packageName &&
      other.displayId == displayId &&
      other.visible == visible &&
      other.sharesRoot == sharesRoot;

  @override
  int get hashCode => Object.hash(
    taskId,
    rootTaskId,
    packageName,
    displayId,
    visible,
    sharesRoot,
  );
}
