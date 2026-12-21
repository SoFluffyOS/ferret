import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads each launcher activity\'s package, once', () {
    const output = '''
3 activities found:
  Activity #0:
    priority=0 preferredOrder=0 match=0x108000 specificIndex=-1 isDefault=true
    com.google.android.contacts/.activities.PeopleActivity
  Activity #1:
    priority=0 preferredOrder=0 match=0x108000 specificIndex=-1 isDefault=true
    com.android.chrome/com.google.android.apps.chrome.Main
  Activity #2:
    priority=0 preferredOrder=0 match=0x108000 specificIndex=-1 isDefault=true
    com.android.chrome/org.chromium.chrome.browser.Second\$Alias
''';

    expect(LauncherPackages.parse(output), {
      'com.google.android.contacts',
      'com.android.chrome',
    });
    expect(LauncherPackages.parse(''), isEmpty);
  });
}
