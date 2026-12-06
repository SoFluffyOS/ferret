import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

class _Lock extends ChangeNotifier implements AppLockStatus {
  bool _locked = false;

  @override
  bool get isLocked => _locked;

  set isLocked(bool locked) {
    _locked = locked;
    notifyListeners();
  }
}

void main() {
  test('runs once each time Ferret locks, such as to close Quick Look', () {
    final lock = _Lock();
    var closed = 0;
    final onLock = OnLock(lock, () => closed++)..start();
    addTearDown(onLock.dispose);

    lock.isLocked = true;
    lock.notifyListeners();
    expect(closed, 1);

    lock.isLocked = false;
    expect(closed, 1);

    lock.isLocked = true;
    expect(closed, 2);
  });
}
