import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a package name is one and nothing else', () {
    expect(PhoneApp.isPackageName('com.android.chrome'), isTrue);
    expect(PhoneApp.isPackageName('io.sofluffy.ferret.qa'), isTrue);
    expect(PhoneApp.isPackageName('org.chromium.webapk.a1b2_c3'), isTrue);

    // scrcpy reads these as "force-stop first" and "find by label".
    expect(PhoneApp.isPackageName('+com.android.chrome'), isFalse);
    expect(PhoneApp.isPackageName('?Chrome'), isFalse);
    expect(PhoneApp.isPackageName('Chrome'), isFalse);
    expect(PhoneApp.isPackageName('com.android chrome'), isFalse);
    expect(PhoneApp.isPackageName('com.1android'), isFalse);
    expect(PhoneApp.isPackageName('a.${'b' * 260}'), isFalse);
  });

  test('a task moves alone unless its root holds others', () {
    const alone = PhoneTask(taskId: 8, packageName: 'a.b', displayId: 0);
    const split = PhoneTask(
      taskId: 9,
      rootTaskId: 7,
      packageName: 'a.b',
      displayId: 0,
      sharesRoot: true,
    );

    expect(alone.rootTaskId, 8);
    expect(alone.movesAlone, isTrue);
    expect(split.movesAlone, isFalse);
  });
}
