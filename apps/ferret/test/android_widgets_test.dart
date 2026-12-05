import 'package:ferret/wiring/wiring.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter_test/flutter_test.dart';

HomeWidgetDevice _device(
  String id, {
  bool connected = false,
  bool computer = true,
  DateTime? seenAt,
}) => (
  id: id,
  name: id,
  isConnected: connected,
  isComputer: computer,
  seenAt: seenAt,
);

final HomeWidgetClip _clip = (
  id: 'c1',
  preview: 'Shopping list',
  deviceName: 'MacBook',
  at: DateTime(2026, 11, 27, 9),
);

void main() {
  group('clips', () {
    test('show while Ferret runs', () {
      final snapshot = AndroidWidgets.snapshotOf(
        devices: const [],
        clips: [_clip],
      );

      expect(snapshot.clips, [_clip]);
    });

    test('none while paused', () {
      final devices = [_device('laptop', seenAt: DateTime(2026, 11, 27))];

      final snapshot = AndroidWidgets.snapshotOf(
        devices: devices,
        clips: [_clip],
        isRunning: false,
      );

      expect(snapshot.clips, isEmpty);
      expect(snapshot.computerId, 'laptop');
    });

    test('none, and none to copy, while Ferret is locked', () {
      final devices = [_device('laptop', seenAt: DateTime(2026, 11, 27))];

      final snapshot = AndroidWidgets.snapshotOf(
        devices: devices,
        clips: [_clip],
        isLocked: true,
      );

      expect(snapshot.clips, isEmpty);
      expect(snapshot.computerId, 'laptop');
      expect(
        AndroidWidgets.showsClips(isRunning: true, isLocked: true),
        isFalse,
      );
      expect(
        AndroidWidgets.showsClips(isRunning: true, isLocked: false),
        isTrue,
      );
    });
  });

  group('computer', () {
    test('a connected computer goes first', () {
      final devices = [
        _device('phone', connected: true, computer: false),
        _device('desktop', seenAt: DateTime(2026, 11, 27, 9)),
        _device('laptop', connected: true),
      ];

      expect(AndroidWidgets.computerOf(devices)?.id, 'laptop');
    });

    test('otherwise the one seen last', () {
      final devices = [
        _device('never'),
        _device('yesterday', seenAt: DateTime(2026, 11, 26)),
        _device('today', seenAt: DateTime(2026, 11, 27)),
      ];

      expect(AndroidWidgets.computerOf(devices)?.id, 'today');
    });

    test('none without a paired computer', () {
      final devices = [_device('phone', connected: true, computer: false)];

      expect(AndroidWidgets.computerOf(devices), isNull);
      expect(
        AndroidWidgets.snapshotOf(devices: devices, clips: const []),
        HomeWidgetSnapshot(devices: devices),
      );
    });

    test('a computer that left was seen when it left, not when it came', () {
      final connected = DateTime(2026, 11, 27, 9);
      final left = DateTime(2026, 11, 27, 11);

      expect(AndroidWidgets.seenAt(lastSeen: connected), connected);
      expect(
        AndroidWidgets.seenAt(lastSeen: connected, leftAt: left),
        left,
      );
      expect(AndroidWidgets.seenAt(leftAt: left), left);
      expect(
        AndroidWidgets.seenAt(
          lastSeen: DateTime(2026, 11, 27, 12),
          leftAt: left,
        ),
        DateTime(2026, 11, 27, 12),
      );
    });
  });
}
