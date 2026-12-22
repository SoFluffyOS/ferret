import 'package:ferret_mirror_scrcpy/ferret_mirror_scrcpy.dart';
import 'package:flutter_test/flutter_test.dart';

/// As a Pixel 7 on Android 17 says it, around its keyguard.
String _policy({required bool showing}) =>
    '''
WINDOW MANAGER POLICY STATE (dumpsys window policy)
    mSafeMode=false mSystemReady=true mSystemBooted=true
    mKeyguardOccluded=false mPendingKeyguardOccluded=false
    KeyguardServiceDelegate
      showing=$showing
      showingAndNotOccluded=$showing
      inputRestricted=$showing
      occluded=false
      secure=true
      dreaming=false
      systemIsReady=true
      deviceHasKeyguard=true
      enabled=true
''';

void main() {
  test('reads whether the lock screen shows', () {
    expect(PhoneLock.isShowing(_policy(showing: true)), isTrue);
    expect(PhoneLock.isShowing(_policy(showing: false)), isFalse);
  });

  test('says no when the phone doesn\'t say', () {
    expect(PhoneLock.isShowing(''), isFalse);
    expect(PhoneLock.isShowing('showing=true'), isFalse);
  });

  test('asks the window manager\'s policy', () {
    expect(PhoneLock.command, ['dumpsys', 'window', 'policy']);
  });
}
