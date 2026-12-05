import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeEngine implements FerretEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNotifier implements LocalNotifier {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Lock extends ChangeNotifier implements AppLockStatus {
  bool _locked = true;

  @override
  bool get isLocked => _locked;

  void setLocked({required bool locked}) {
    _locked = locked;
    notifyListeners();
  }
}

void main() {
  late _Lock lock;
  late FeatureContext feature;

  setUp(() {
    lock = _Lock();
    feature = FeatureContext(
      engine: _FakeEngine(),
      navigatorKey: GlobalKey<NavigatorState>(),
      notifier: _FakeNotifier(),
    )..appLock = lock;
  });

  test('returns at once while unlocked', () async {
    lock.setLocked(locked: false);

    await feature.whenUnlocked();

    expect(feature.isLocked, isFalse);
  });

  test('keeps waiting when Ferret locks again before it returns', () async {
    var returned = false;
    void relock() {
      if (!lock.isLocked) {
        lock
          ..removeListener(relock)
          ..setLocked(locked: true);
      }
    }

    final waiting = feature.whenUnlocked().then((_) => returned = true);
    await pumpEventQueue();
    lock
      ..addListener(relock)
      ..setLocked(locked: false);
    await pumpEventQueue();

    expect(returned, isFalse);
    expect(feature.isLocked, isTrue);

    lock.setLocked(locked: false);
    await waiting;
    expect(returned, isTrue);
  });
}
