import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

class _Lock extends ChangeNotifier implements AppLockStatus {
  bool _locked = false;

  @override
  bool get isLocked => _locked;

  void setLocked({required bool locked}) {
    _locked = locked;
    notifyListeners();
  }
}

class _Notices implements LocalNotifier {
  final List<LocalNotice> shown = [];
  final List<String> cancelled = [];
  final StreamController<NoticeResponse> taps = .broadcast();

  @override
  Future<void> show(LocalNotice notice) async => shown.add(notice);

  @override
  Future<void> cancel(String id) async => cancelled.add(id);

  @override
  Stream<NoticeResponse> get responses => taps.stream;
}

void main() {
  late _Lock lock;
  late _Notices notices;
  late PrivateNotifier notifier;

  setUp(() {
    lock = _Lock();
    notices = _Notices();
    notifier = PrivateNotifier(
      notices,
      previews: PrivatePreviews(MemorySettingsStore()),
      isAtScreen: () => true,
      coverBody: () => 'Open Ferret to see it.',
      lock: lock,
      lockedCover: () =>
          (title: 'Something new', body: 'Unlock Ferret to see it.'),
    );
  });

  const samples = [
    LocalNotice(
      id: 'messages.pixel/1',
      channel: .incoming,
      title: 'Mom',
      body: 'Dinner at 7?',
      category: 'messages.message',
      groupKey: 'pixel',
      private: PrivateContent('pixel', cover: 'New text on Pixel 7'),
    ),
    LocalNotice(
      id: 'shell.online',
      channel: .suggestions,
      title: 'Pixel 7 is connected',
    ),
    LocalNotice(
      id: 'drop.received',
      channel: .transfers,
      title: 'Received holiday.jpg from Pixel 7',
      category: 'drop.received',
      progress: 1,
    ),
    LocalNotice(
      id: 'calls.ring',
      channel: .incoming,
      title: 'Mom is calling on Pixel 7',
      category: 'calls.incoming',
      ringing: true,
    ),
  ];

  test(
    'every notice gets the same cover while locked, with no buttons',
    () async {
      lock.setLocked(locked: true);

      for (final notice in samples) {
        await notifier.show(notice);
      }

      for (final shown in notices.shown) {
        expect(shown.title, 'Something new');
        expect(shown.body, 'Unlock Ferret to see it.');
        expect(shown.category, isNull);
        expect(shown.groupKey, isNull);
        expect(shown.image, isNull);
        expect(shown.ringing, isFalse);
        expect(shown.progress, isNull);
      }
      expect(notifier.shows(samples.first), isFalse);
    },
  );

  test('locking takes away the notices already showing', () async {
    for (final notice in samples) {
      await notifier.show(notice);
    }

    lock.setLocked(locked: true);

    expect(
      notices.cancelled,
      containsAll(['messages.pixel/1', 'drop.received']),
    );
  });

  test('answers that come in while locked are dropped', () async {
    final heard = <NoticeResponse>[];
    notifier.responses.listen(heard.add);
    lock.setLocked(locked: true);

    notices.taps.add(
      const NoticeResponse(
        noticeId: 'messages.pixel/1',
        actionId: 'reply',
        replyText: 'hi',
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(heard, isEmpty);

    lock.setLocked(locked: false);
    notices.taps.add(const NoticeResponse(noticeId: 'messages.pixel/1'));
    await Future<void>.delayed(Duration.zero);
    expect(heard, hasLength(1));
  });

  test('unlocked, notices show as before', () async {
    await notifier.show(samples[1]);

    expect(notices.shown.last.title, 'Pixel 7 is connected');
  });
}
