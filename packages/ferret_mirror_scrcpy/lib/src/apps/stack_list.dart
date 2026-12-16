import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads `am stack list`: every root task on every display, as Android 10
/// and 11 (`Stack id=`) and 12 to 17 (`RootTask id=`) print it.
///
/// One [PhoneTask] per task, with its root's id: the one `am display
/// move-stack` takes. A root that holds more than one task, such as a
/// split screen, says so ([PhoneTask.sharesRoot]). The phone's home
/// screen, Recents and anything not of the standard type are left out.
abstract final class StackList {
  static final RegExp _root = RegExp(
    r'^\s*(?:RootTask|Stack) id=(\d+) .*displayId=(\d+)',
  );
  static final RegExp _type = RegExp(r'mActivityType=(\w+)');
  static final RegExp _child = RegExp(r'^\s*taskId=(\d+): ([\w.]+)/\S*');

  /// Any task, named or not: an unnamed one still moves with its root.
  static final RegExp _anyChild = RegExp(r'^\s*taskId=\d+:');

  static List<PhoneTask> parse(String output) {
    final roots = <_Root>[];
    for (final line in output.split('\n')) {
      if (_root.firstMatch(line) case final match?) {
        roots.add(
          _Root(
            id: int.parse(match.group(1) ?? '0'),
            displayId: int.parse(match.group(2) ?? '0'),
          ),
        );
        continue;
      }

      final root = roots.lastOrNull;
      if (root == null) {
        continue;
      }

      if (_type.firstMatch(line) case final match? when root.type == null) {
        root.type = match.group(1);
        continue;
      }

      if (_anyChild.hasMatch(line)) {
        root.tasks++;
      }

      if (_child.firstMatch(line) case final match?) {
        root.children.add((
          taskId: int.parse(match.group(1) ?? '0'),
          packageName: match.group(2) ?? '',
          visible: line.contains('visible=true'),
        ));
      }
    }

    return [
      for (final root in roots)
        if (root.type == 'standard')
          for (final child in root.children)
            PhoneTask(
              taskId: child.taskId,
              rootTaskId: root.id,
              packageName: child.packageName,
              displayId: root.displayId,
              visible: child.visible,
              sharesRoot: root.tasks > 1,
            ),
    ];
  }
}

class _Root {
  _Root({required this.id, required this.displayId});

  final int id;
  final int displayId;
  String? type;

  /// Every task in it, with or without a name.
  int tasks = 0;
  final List<({int taskId, String packageName, bool visible})> children = [];
}
