import 'package:ferret_remote_input/ferret_remote_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a lock or another user in front ends the capture', () {
    expect(
      LinuxInputCapture.sessionSignalRevokes(
        '/org/freedesktop/login1/session/_32: '
        'org.freedesktop.login1.Session.Lock ()',
      ),
      isTrue,
    );
    expect(
      LinuxInputCapture.sessionSignalRevokes(
        '/org/freedesktop/login1/session/_32: '
        'org.freedesktop.DBus.Properties.PropertiesChanged '
        "('org.freedesktop.login1.Session', {'LockedHint': <true>}, @as [])",
      ),
      isTrue,
    );
    expect(
      LinuxInputCapture.sessionSignalRevokes(
        '/org/freedesktop/login1/session/_32: '
        'org.freedesktop.DBus.Properties.PropertiesChanged '
        "('org.freedesktop.login1.Session', {'Active': <false>}, @as [])",
      ),
      isTrue,
    );
  });

  test('unlocking, or idling, changes nothing', () {
    for (final line in [
      '/org/freedesktop/login1/session/_32: '
          'org.freedesktop.login1.Session.Unlock ()',
      '/org/freedesktop/login1/session/_32: '
          'org.freedesktop.DBus.Properties.PropertiesChanged '
          "('org.freedesktop.login1.Session', {'IdleHint': <true>}, @as [])",
      'The name org.freedesktop.login1 is owned by :1.3',
    ]) {
      expect(LinuxInputCapture.sessionSignalRevokes(line), isFalse);
    }
  });
}
