import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads what scrcpy's server prints for `list_apps=true`: one app per
/// line, ` * Name<padding> package` for an app that came with the phone
/// and ` - Name … package` for one its owner installed. A name of 30
/// characters or more puts the package alone on the next line, and a name
/// with a line break in it, even a first one, goes on over the lines after.
abstract final class AppList {
  static final RegExp _entry = RegExp(r'^ ([*-])(?: (.*))?$');
  static final RegExp _nameAndPackage = RegExp(r'^(.*?)\s*\b([\w.]+)$');
  static final RegExp _packageOnly = RegExp(r'^\s{3,}([\w.]+)$');

  /// How many lines one app's name may go on over.
  static const _maxLines = 4;

  static List<PhoneApp> parse(String output) {
    final lines = output.split('\n').map((line) => line.trimRight()).toList();
    final start = lines.indexWhere((line) => line.contains('List of apps:'));
    if (start < 0) {
      return const [];
    }

    final apps = <PhoneApp>[];
    var index = start + 1;
    while (index < lines.length) {
      final entry = _entry.firstMatch(lines[index]);
      index++;
      if (entry == null) {
        continue;
      }

      final system = entry.group(1) == '*';
      final label = <String>[];
      var text = entry.group(2) ?? '';
      for (var line = 0; line < _maxLines; line++) {
        // A name of 30 characters or more puts the package alone on the
        // next, indented line: the whole of this one is the name, even when
        // it ends in something like a package, such as "tv.beta".
        final below = _packageBelow(lines, index);
        if (below != null) {
          label.add(text.trim());
          apps.add(
            PhoneApp(
              packageName: below,
              label: label.where((part) => part.isNotEmpty).join(' '),
              system: system,
            ),
          );
          index++;
          break;
        }

        final found = _packageAtEnd(text);
        if (found != null) {
          label.add(found.name);
          apps.add(
            PhoneApp(
              packageName: found.packageName,
              label: label.where((part) => part.isNotEmpty).join(' '),
              system: system,
            ),
          );
          break;
        }

        label.add(text.trim());
        if (index >= lines.length || _entry.hasMatch(lines[index])) {
          break;
        }

        text = lines[index];
        index++;
      }
    }

    return apps;
  }

  /// The package alone on the indented line at [index], if it is one.
  static String? _packageBelow(List<String> lines, int index) {
    if (index >= lines.length) {
      return null;
    }

    final packageName = _packageOnly.firstMatch(lines[index])?.group(1) ?? '';
    if (!PhoneApp.isPackageName(packageName)) {
      return null;
    }

    return packageName;
  }

  /// The name and the package at the end of [text], when its last word is
  /// a package name.
  static ({String name, String packageName})? _packageAtEnd(String text) {
    final match = _nameAndPackage.firstMatch(text.trim());
    final packageName = match?.group(2) ?? '';
    if (match == null || !PhoneApp.isPackageName(packageName)) {
      return null;
    }

    return (name: (match.group(1) ?? '').trim(), packageName: packageName);
  }
}
