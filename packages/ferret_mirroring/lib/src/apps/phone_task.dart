/// Something open on a phone: one of its tasks, on one of its displays.
class PhoneTask {
  const PhoneTask({
    required this.taskId,
    required this.packageName,
    required this.displayId,
    this.visible = false,
  });

  /// Android's id for the task, which moves it to another display.
  final int taskId;

  /// The app at the bottom of the task, the one that opened it.
  final String packageName;

  /// 0 for the phone's own screen.
  final int displayId;

  /// On screen right now, rather than waiting in Recents.
  final bool visible;

  /// On the phone's own screen, rather than on a display Ferret made.
  bool get onPhone => displayId == 0;

  @override
  bool operator ==(Object other) =>
      other is PhoneTask &&
      other.taskId == taskId &&
      other.packageName == packageName &&
      other.displayId == displayId &&
      other.visible == visible;

  @override
  int get hashCode => Object.hash(taskId, packageName, displayId, visible);
}
