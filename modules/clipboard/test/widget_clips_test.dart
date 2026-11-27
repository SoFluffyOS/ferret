import 'package:clipboard/clipboard.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocol/clipboard.dart';

import 'helpers/fakes.dart';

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

void main() {
  group('WidgetClips', () {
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

      final clips = WidgetClips.of(history);

      expect(clips.map((clip) => clip.id), ['arrived']);
      expect(clips.single.deviceName, 'MacBook');
      expect(clips.single.preview, 'Shopping list');
    });

    test('newest first, as the history keeps them, and only a few', () {
      final history = [
        for (var minute = 10; minute > 0; minute--)
          _clip('clip $minute', 'Text $minute', minute: minute),
      ];

      final clips = WidgetClips.of(history);

      expect(clips, hasLength(WidgetClips.limit));
      expect(clips.first.id, 'clip 10');
      expect(clips.last.id, 'clip 6');
    });

    test('a hidden clip can not be copied from a widget', () {
      final history = [
        _clip('arrived', 'Shopping list'),
        _clip('private', 'hunter2', sensitive: true),
      ];

      expect(WidgetClips.find(history, 'arrived')?.id, 'arrived');
      expect(WidgetClips.find(history, 'private'), isNull);
      expect(WidgetClips.find(history, 'unknown'), isNull);
    });

    test('a preview is the first line, short', () {
      expect(WidgetClips.previewOf('\n  Dear   Anna,\nThanks'), 'Dear Anna,');

      final long = WidgetClips.previewOf('a' * 200);
      expect(long, hasLength(WidgetClips.previewLength));
      expect(long, endsWith('…'));
    });
  });

  group('the feature', () {
    late FakeClipboard clipboard;
    late FakeHost host;
    late FakeSession pixel;
    late ClipboardFeature feature;

    Future<void> start({Map<String, Object?>? settings}) async {
      clipboard = FakeClipboard();
      host = await FakeHost.create(settings: settings);
      pixel = FakeSession('pixelpixelpixelp');
      host.sessions = [pixel];
      feature = ClipboardFeature(clipboard: () => clipboard);
      await feature.start(host);
      await feature.onEnvelope(pixel, envelopeOf(pushOf('Shopping list')));
    }

    tearDown(() => feature.stop());

    test('a clip that arrived shows and copies', () async {
      await start();
      final id = feature.widgetClips.single.id;
      clipboard.writes.clear();

      expect(await feature.copyWidgetClip(id), ClipCopyResult.copied);
      expect(clipboard.writes.single.text, 'Shopping list');
      expect(await feature.copyWidgetClip('unknown'), ClipCopyResult.gone);
    });

    test('a clipboard that refuses leaves the clip for another try', () async {
      await start();
      clipboard.failWrites = true;

      expect(
        await feature.copyWidgetClip(feature.widgetClips.single.id),
        ClipCopyResult.unavailable,
      );
    });

    test('with receiving off, no clip shows or copies', () async {
      await start(settings: {ClipboardSettings.autoReceiveKey: false});
      final latest = feature.latest;
      if (latest == null) {
        fail('The received clip should be in history');
      }

      expect(feature.widgetClips, isEmpty);
      expect(await feature.copyWidgetClip(latest.id), ClipCopyResult.gone);
    });
  });
}
