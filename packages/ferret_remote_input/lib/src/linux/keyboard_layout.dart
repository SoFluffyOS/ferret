import 'dart:convert';
import 'dart:io';

/// An XKB keyboard layout by name, such as `de` with the variant
/// `nodeadkeys`.
class KeyboardLayout {
  const KeyboardLayout(this.layout, {this.variant = '', this.options = ''});

  static const us = KeyboardLayout('us');

  final String layout;
  final String variant;
  final String options;

  @override
  bool operator ==(Object other) =>
      other is KeyboardLayout &&
      other.layout == layout &&
      other.variant == variant &&
      other.options == options;

  @override
  int get hashCode => Object.hash(layout, variant, options);

  @override
  String toString() => 'KeyboardLayout($layout, $variant, $options)';

  /// The layout the desktop types with, asked of GNOME, then KDE, then X11,
  /// then the system's own setting; US when none says. With several, the
  /// one in use on GNOME, the first elsewhere.
  static Future<KeyboardLayout> detect() async {
    final gnome = await _run('gsettings', [
      'get',
      'org.gnome.desktop.input-sources',
      'mru-sources',
    ]);
    final gnomeSources = await _run('gsettings', [
      'get',
      'org.gnome.desktop.input-sources',
      'sources',
    ]);
    final gnomeOptions = await _run('gsettings', [
      'get',
      'org.gnome.desktop.input-sources',
      'xkb-options',
    ]);
    final inUse =
        fromGnome(gnome, gnomeOptions) ?? fromGnome(gnomeSources, gnomeOptions);
    if (inUse != null) {
      return inUse;
    }

    final home = Platform.environment['HOME'];
    if (home != null) {
      final kde = _readFile('$home/.config/kxkbrc');
      if (fromKde(kde) case final layout?) {
        return layout;
      }
    }

    if (fromHyprland(await _run('hyprctl', ['devices', '-j']))
        case final layout?) {
      return layout;
    }

    // Under Wayland, setxkbmap only knows Xwayland's own layout.
    if (Platform.environment['WAYLAND_DISPLAY'] == null) {
      if (fromSetxkbmap(await _run('setxkbmap', ['-query']))
          case final layout?) {
        return layout;
      }
    }

    if (fromLocalectl(await _run('localectl', ['status'])) case final layout?) {
      return layout;
    }

    if (fromDefaultKeyboard(_readFile('/etc/default/keyboard'))
        case final layout?) {
      return layout;
    }

    return us;
  }

  static final _gnomeSource = RegExp(r"\('xkb',\s*'([^']+)'\)");
  static final _quoted = RegExp(r"'([^']*)'");

  /// From `gsettings get org.gnome.desktop.input-sources sources` (or
  /// `mru-sources`), such as `[('xkb', 'de+nodeadkeys'), ('ibus', …)]`.
  static KeyboardLayout? fromGnome(String sources, String options) {
    final match = _gnomeSource.firstMatch(sources);
    if (match == null) {
      return null;
    }

    final name = match.group(1) ?? '';
    final plus = name.indexOf('+');
    final joined = [
      for (final option in _quoted.allMatches(options)) option.group(1) ?? '',
    ].join(',');
    if (plus < 0) {
      return KeyboardLayout(name, options: joined);
    }

    return KeyboardLayout(
      name.substring(0, plus),
      variant: name.substring(plus + 1),
      options: joined,
    );
  }

  /// From `hyprctl devices -j`: the main keyboard's layout.
  static KeyboardLayout? fromHyprland(String text) {
    try {
      final devices = jsonDecode(text);
      if (devices case {'keyboards': final List<Object?> keyboards}) {
        final main = keyboards.whereType<Map<String, Object?>>().where(
          (keyboard) => keyboard['main'] == true,
        );
        final keyboard =
            main.firstOrNull ??
            keyboards.whereType<Map<String, Object?>>().firstOrNull;
        if (keyboard case {'layout': final String layout}
            when _first(layout).isNotEmpty) {
          return KeyboardLayout(
            _first(layout),
            variant: _first('${keyboard['variant'] ?? ''}'),
            options: '${keyboard['options'] ?? ''}',
          );
        }
      }
    } on FormatException {
      return null;
    }

    return null;
  }

  /// From KDE's `~/.config/kxkbrc`.
  static KeyboardLayout? fromKde(String text) {
    final values = _keyValues(text, '=');
    final layout = _first(values['LayoutList']);
    if (layout.isEmpty) {
      return null;
    }

    return KeyboardLayout(
      layout,
      variant: _first(values['VariantList']),
      options: values['Options'] ?? '',
    );
  }

  /// From `setxkbmap -query`.
  static KeyboardLayout? fromSetxkbmap(String text) {
    final values = _keyValues(text, ':');
    final layout = _first(values['layout']);
    if (layout.isEmpty) {
      return null;
    }

    return KeyboardLayout(
      layout,
      variant: _first(values['variant']),
      options: values['options'] ?? '',
    );
  }

  /// From `localectl status`.
  static KeyboardLayout? fromLocalectl(String text) {
    final values = _keyValues(text, ':');
    final layout = _first(values['X11 Layout']);
    if (layout.isEmpty) {
      return null;
    }

    return KeyboardLayout(
      layout,
      variant: _first(values['X11 Variant']),
      options: values['X11 Options'] ?? '',
    );
  }

  /// From Debian's `/etc/default/keyboard`.
  static KeyboardLayout? fromDefaultKeyboard(String text) {
    final values = {
      for (final MapEntry(:key, :value) in _keyValues(text, '=').entries)
        key: value.replaceAll('"', ''),
    };
    final layout = _first(values['XKBLAYOUT']);
    if (layout.isEmpty) {
      return null;
    }

    return KeyboardLayout(
      layout,
      variant: _first(values['XKBVARIANT']),
      options: values['XKBOPTIONS'] ?? '',
    );
  }

  static Map<String, String> _keyValues(String text, String separator) => {
    for (final line in text.split('\n'))
      if (line.indexOf(separator) case final at when at > 0)
        line.substring(0, at).trim(): line.substring(at + 1).trim(),
  };

  static String _first(String? list) => (list ?? '').split(',').first.trim();

  static Future<String> _run(String command, List<String> arguments) async {
    try {
      final result = await Process.run(command, arguments);
      if (result.exitCode != 0) {
        return '';
      }

      return '${result.stdout}';
    } on Object {
      return '';
    }
  }

  static String _readFile(String path) {
    try {
      return File(path).readAsStringSync();
    } on Object {
      return '';
    }
  }
}
