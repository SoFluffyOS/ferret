import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('GNOME: the source in use, with its variant and options', () {
    expect(
      KeyboardLayout.fromGnome(
        "[('xkb', 'de+nodeadkeys'), ('xkb', 'us')]",
        "['compose:ralt']",
      ),
      const KeyboardLayout(
        'de',
        variant: 'nodeadkeys',
        options: 'compose:ralt',
      ),
    );
    expect(
      KeyboardLayout.fromGnome("[('ibus', 'anthy'), ('xkb', 'jp')]", '@as []'),
      const KeyboardLayout('jp'),
    );
    expect(KeyboardLayout.fromGnome('@a(ss) []', ''), isNull);
  });

  test('KDE: the first of its list', () {
    expect(
      KeyboardLayout.fromKde(
        '[Layout]\nLayoutList=fr,us\nVariantList=azerty,\nUse=true\n',
      ),
      const KeyboardLayout('fr', variant: 'azerty'),
    );
    expect(KeyboardLayout.fromKde('[Layout]\nUse=false\n'), isNull);
  });

  test('X11, systemd and Debian', () {
    expect(
      KeyboardLayout.fromSetxkbmap(
        'rules:      evdev\nmodel:      pc105\nlayout:     gb,us\n'
        'variant:    extd,\n',
      ),
      const KeyboardLayout('gb', variant: 'extd'),
    );
    expect(
      KeyboardLayout.fromLocalectl(
        '   System Locale: LANG=de_DE.UTF-8\n'
        '       X11 Layout: de\n        X11 Model: pc105\n',
      ),
      const KeyboardLayout('de'),
    );
    expect(
      KeyboardLayout.fromDefaultKeyboard(
        'XKBMODEL="pc105"\nXKBLAYOUT="es"\nXKBVARIANT=""\nXKBOPTIONS=""\n',
      ),
      const KeyboardLayout('es'),
    );
  });

  test('Hyprland: the main keyboard', () {
    expect(
      KeyboardLayout.fromHyprland(
        '{"keyboards": [{"name": "power-button", "layout": "us", '
        '"main": false}, {"name": "at-keyboard", "layout": "de,us", '
        '"variant": "nodeadkeys,", "options": "", "main": true}]}',
      ),
      const KeyboardLayout('de', variant: 'nodeadkeys'),
    );
    expect(KeyboardLayout.fromHyprland(''), isNull);
  });
}
