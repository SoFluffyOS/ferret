import 'package:ferret_mirroring/ferret_mirroring.dart';

/// What was open on the phone, and when the phone was asked for it.
class TaskLook {
  const TaskLook({required this.at, required this.tasks});

  /// When the phone was asked: a look shared by several windows is as old
  /// as its question, not as the window that reads it.
  final DateTime at;

  final List<PhoneTask> tasks;
}

/// Looks at what is open on the phone. [fresh] asks the phone itself; an
/// ordinary look may get one a moment old.
typedef TaskLooker = Future<TaskLook> Function({required bool fresh});
