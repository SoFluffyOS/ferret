import 'package:ferret_mirroring/ferret_mirroring.dart';

/// Reads what scrcpy's server prints for `list_apps=true`: one app per
/// line, ` * Name<padding> package` for an app that came with the phone
/// and ` - Name … package` for one its owner installed. A name of 30
/// characters or more puts the package alone on the next line, and a name
/// with a line break in it, even a first one, goes on over the lines after.
abstract final class AppList {
  // A name may hold a carriage return: `.` takes it too.
  static final RegExp _entry = RegExp(r'^ ([*-])(?: (.*))?$', dotAll: true);
  static final RegExp _nameAndPackage = RegExp(
    r'^(.*?)\s*\b([\w.]+)$',
    dotAll: true,
  );
  static final RegExp _packageOnly = RegExp(r'^\s{3,}([\w.]+)$');

  /// Throws a [FormatException] when the list never started, such as when
  /// the server failed first: that isn't a phone with no apps.
  static List<PhoneApp> parse(String output) {
    final lines = output.split('\n').map((line) => line.trimRight()).toList();
    final start = lines.indexWhere((line) => line.contains('List of apps:'));
    if (start < 0) {
      throw const FormatException('scrcpy printed no list of apps');
    }

    final apps = <PhoneApp>[];
    var index = start + 1;
    while (index < lines.length) {
      final entry = _entry.firstMatch(lines[index]);
      index++;
      if (entry == null) {
        continue;
      }

      // The whole entry first, up to the next app: its package is at the
      // end of it, however many lines its name goes on over.
      final entryLines = [entry.group(2) ?? ''];
      while (index < lines.length && !_endsEntry(lines[index])) {
        entryLines.add(lines[index]);
        index++;
      }

      if (_appIn(entryLines, system: entry.group(1) == '*') case final app?) {
        apps.add(app);
      }
    }

    return apps;
  }

  /// The app [lines] describe: the package alone on an indented last line,
  /// when the name was 30 characters or more, so the whole of the line
  /// before is the name even when it ends like a package ("tv.beta");
  /// otherwise the last word of the last line.
  static PhoneApp? _appIn(List<String> lines, {required bool system}) {
    while (lines.length > 1 && lines.last.isEmpty) {
      lines.removeLast();
    }

    final label = lines.sublist(0, lines.length - 1);
    final last = lines.last;
    final below = _packageOnly.firstMatch(last)?.group(1) ?? '';
    if (lines.length > 1 && PhoneApp.isPackageName(below)) {
      return _app(label, below, system: system);
    }

    final found = _packageAtEnd(last);
    if (found == null) {
      return null;
    }

    return _app([...label, found.name], found.packageName, system: system);
  }

  static PhoneApp _app(
    List<String> label,
    String packageName, {
    required bool system,
  }) => PhoneApp(
    packageName: packageName,
    label: label
        .map((part) => part.trim())
        .where((part) => part.isNotEmpty)
        .join(' '),
    system: system,
  );

  /// The next app starts at [line], or the server's own log does.
  static bool _endsEntry(String line) =>
      _entry.hasMatch(line) || line.startsWith('[server]');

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
