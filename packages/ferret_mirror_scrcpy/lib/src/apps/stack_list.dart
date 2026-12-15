import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads `am stack list`: every root task on every display, as Android 10
/// and 11 (`Stack id=`) and 12 to 17 (`RootTask id=`) print it.
///
/// [PhoneTask.taskId] is the root task's id: the one `am display
/// move-stack` takes. A plain app's root task is its only task. The
/// phone's home screen, Recents and anything not of the standard type are
/// left out.
abstract final class StackList {
  static final RegExp _root = RegExp(
    r'^\s*(?:RootTask|Stack) id=(\d+) .*displayId=(\d+)',
  );
  static final RegExp _type = RegExp(r'mActivityType=(\w+)');
  static final RegExp _child = RegExp(
    r'^\s*taskId=\d+: ([\w.]+)/\S*.*?(?:visible=(true|false))?(?: |$)',
  );

  static List<PhoneTask> parse(String output) {
    final tasks = <PhoneTask>[];
    _Root? root;
    for (final line in output.split('\n')) {
      if (_root.firstMatch(line) case final match?) {
        root = _Root(
          id: int.parse(match.group(1) ?? '0'),
          displayId: int.parse(match.group(2) ?? '0'),
        );
        continue;
      }

      final current = root;
      if (current == null) {
        continue;
      }

      if (_type.firstMatch(line) case final match? when current.type == null) {
        current.type = match.group(1);
        continue;
      }

      final child = _child.firstMatch(line);
      if (child == null || current.taken || current.type != 'standard') {
        continue;
      }

      current.taken = true;
      tasks.add(
        PhoneTask(
          taskId: current.id,
          packageName: child.group(1) ?? '',
          displayId: current.displayId,
          visible: line.contains('visible=true'),
        ),
      );
    }

    return tasks;
  }
}

class _Root {
  _Root({required this.id, required this.displayId});

  final int id;
  final int displayId;
  String? type;
  bool taken = false;
}
