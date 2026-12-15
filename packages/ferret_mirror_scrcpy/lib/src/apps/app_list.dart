import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads what scrcpy's server prints for `list_apps=true`: one app per
/// line, ` * Name<padding> package` for an app that came with the phone
/// and ` - Name … package` for one its owner installed. A name of 30
/// characters or more puts the package alone on the next line.
abstract final class AppList {
  static final RegExp _app = RegExp(r'^ ([*-]) (.+)$');
  static final RegExp _packageOnly = RegExp(r'^\s{3,}([\w.]+)$');
  static final RegExp _nameAndPackage = RegExp(r'^(.*?)\s+([\w.]+)$');

  static List<PhoneApp> parse(String output) {
    final lines = output.split('\n').map((line) => line.trimRight()).toList();
    final start = lines.indexWhere((line) => line.contains('List of apps:'));
    if (start < 0) {
      return const [];
    }

    final apps = <PhoneApp>[];
    for (var index = start + 1; index < lines.length; index++) {
      final match = _app.firstMatch(lines[index]);
      if (match == null) {
        continue;
      }

      final system = match.group(1) == '*';
      final text = match.group(2) ?? '';
      final next = switch (index + 1 < lines.length) {
        true => _packageOnly.firstMatch(lines[index + 1]),
        false => null,
      };
      if (next != null) {
        apps.add(_phoneApp(text.trim(), next.group(1), system: system));
        index++;
        continue;
      }

      if (_nameAndPackage.firstMatch(text) case final parts?) {
        apps.add(
          _phoneApp(parts.group(1)?.trim(), parts.group(2), system: system),
        );
      }
    }

    return apps;
  }

  static PhoneApp _phoneApp(
    String? label,
    String? packageName, {
    required bool system,
  }) => PhoneApp(
    packageName: packageName ?? '',
    label: label ?? '',
    system: system,
  );
}
