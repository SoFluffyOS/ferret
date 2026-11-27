import 'package:clipboard/clipboard.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/clipboard.dart';

ClipEntry _clip(
  String id,
  String text, {
  ClipDirection direction = .received,
  ClipSkip skip = .none,
  bool sensitive = false,
  ClipKind kind = ClipKind.CLIP_KIND_TEXT,
  int minute = 0,
}) => ClipEntry(
  item: ClipItem(id: id, kind: kind, text: text, sensitive: sensitive),
  direction: direction,
  at: DateTime(2026, 11, 27, 9, minute),
  deviceNames: const ['MacBook'],
  skip: skip,
  onClipboard: true,
);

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

void main() {
  group('clips', () {
    test('only plain text that arrived from another device shows', () {
      final history = [
        _clip('arrived', 'Shopping list'),
        _clip('copied here', 'Mine', direction: .sent),
        _clip('private', 'hunter2', sensitive: true),
        _clip('code', 'Your verification code is 482 913'),
        _clip('image', '', kind: ClipKind.CLIP_KIND_IMAGE),
        _clip('too big', 'Big', skip: .tooLarge),
        _clip('blank', '   \n  '),
        _clip('redacted', 'Gone', sensitive: true).redact(),
      ];

      final clips = AndroidWidgets.clipsOf(history);

      expect(clips.map((clip) => clip.id), ['arrived']);
      expect(clips.single.deviceName, 'MacBook');
      expect(clips.single.preview, 'Shopping list');
    });

    test('newest first, as the history keeps them, and only a few', () {
      final history = [
        for (var minute = 10; minute > 0; minute--)
          _clip('clip $minute', 'Text $minute', minute: minute),
      ];

      final clips = AndroidWidgets.clipsOf(history);

      expect(clips, hasLength(AndroidWidgets.clipLimit));
      expect(clips.first.id, 'clip 10');
      expect(clips.last.id, 'clip 6');
    });

    test('a hidden clip can not be copied from a widget', () {
      final history = [
        _clip('arrived', 'Shopping list'),
        _clip('private', 'hunter2', sensitive: true),
      ];

      expect(AndroidWidgets.clipFor(history, 'arrived')?.id, 'arrived');
      expect(AndroidWidgets.clipFor(history, 'private'), isNull);
      expect(AndroidWidgets.clipFor(history, 'unknown'), isNull);
    });

    test('a preview is the first line, short', () {
      expect(
        AndroidWidgets.previewOf('\n  Dear   Anna,\nThanks'),
        'Dear Anna,',
      );

      final long = AndroidWidgets.previewOf('a' * 200);
      expect(long, hasLength(AndroidWidgets.previewLength));
      expect(long, endsWith('…'));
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
        AndroidWidgets.snapshotOf(devices: devices, history: const []),
        HomeWidgetSnapshot(devices: devices),
      );
    });
  });
}
