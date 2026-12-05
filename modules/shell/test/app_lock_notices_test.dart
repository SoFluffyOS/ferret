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
  int cancelledAll = 0;
  final StreamController<NoticeResponse> taps = .broadcast();
  Completer<void>? gate;

  @override
  Future<void> show(LocalNotice notice) async {
    shown.add(notice);
    await gate?.future;
  }

  @override
  Future<void> cancel(String id) async => cancelled.add(id);

  @override
  Stream<NoticeResponse> get responses => taps.stream;

  Future<void> cancelAll() async => cancelledAll++;
}

void main() {
  late _Lock lock;
  late _Notices notices;
  late PrivateNotifier notifier;

  PrivateNotifier notifierFor(_Lock lock) => PrivateNotifier(
    notices,
    previews: PrivatePreviews(MemorySettingsStore()),
    isAtScreen: () => true,
    coverBody: () => 'Open Ferret to see it.',
    cancelAll: notices.cancelAll,
    lock: lock,
    lockedCover: () =>
        (title: 'Something new', body: 'Unlock Ferret to see it.'),
  );

  setUp(() {
    lock = _Lock();
    notices = _Notices();
    notifier = notifierFor(lock);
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

  test('locking takes away every notice in the list', () async {
    for (final notice in samples) {
      await notifier.show(notice);
    }

    lock.setLocked(locked: true);
    await pumpEventQueue();

    expect(notices.cancelledAll, 1);
  });

  test(
    'starting locked takes away notices an earlier run left there',
    () async {
      final lockedAtStart = _Lock()..setLocked(locked: true);

      notifierFor(lockedAtStart);
      await pumpEventQueue();

      expect(notices.cancelledAll, 1);
    },
  );

  test('ongoing notices are covered on lock and come back on unlock', () async {
    const control = LocalNotice(
      id: 'remote_input.control',
      channel: .problems,
      title: 'Controlled by Pixel 7',
      category: 'remote_input.control',
      ongoing: true,
      public: true,
    );
    await notifier.show(control);

    lock.setLocked(locked: true);
    await pumpEventQueue();

    expect(notices.shown.last.id, control.id);
    expect(notices.shown.last.title, 'Something new');
    expect(notices.shown.last.category, isNull);
    expect(notices.shown.last.ongoing, isTrue);

    lock.setLocked(locked: false);
    await pumpEventQueue();

    expect(notices.shown.last.title, 'Controlled by Pixel 7');
    expect(notices.shown.last.category, 'remote_input.control');
  });

  test('a cancelled ongoing notice does not come back on lock', () async {
    const control = LocalNotice(
      id: 'remote_input.control',
      channel: .problems,
      title: 'Controlled by Pixel 7',
      ongoing: true,
    );
    await notifier.show(control);
    await notifier.cancel(control.id);
    final shownBefore = notices.shown.length;

    lock.setLocked(locked: true);
    await pumpEventQueue();

    expect(notices.shown, hasLength(shownBefore));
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

  test('a notice cancelled while notices are taken away never shows', () async {
    final clearing = Completer<void>();
    final slow = PrivateNotifier(
      notices,
      previews: PrivatePreviews(MemorySettingsStore()),
      isAtScreen: () => true,
      coverBody: () => 'Open Ferret to see it.',
      cancelAll: () => clearing.future,
      lock: lock,
    );
    lock.setLocked(locked: true);
    await pumpEventQueue();

    final showing = slow.show(samples[1]);
    await slow.cancel(samples[1].id);
    clearing.complete();
    await showing;

    expect(notices.shown, isEmpty);
  });

  test(
    'an ongoing notice cancelled while others come back stays away',
    () async {
      const first = LocalNotice(
        id: 'remote_input.control',
        channel: .problems,
        title: 'Controlled by Pixel 7',
        ongoing: true,
      );
      const second = LocalNotice(
        id: 'drop.sending',
        channel: .transfers,
        title: 'Sending to Pixel 7',
        ongoing: true,
      );
      await notifier.show(first);
      await notifier.show(second);
      notices.gate = Completer<void>();

      lock.setLocked(locked: true);
      await pumpEventQueue();
      final shownBefore = notices.shown.length;
      await notifier.cancel(second.id);
      notices.gate!.complete();
      await pumpEventQueue();

      expect(notices.shown.skip(shownBefore), isEmpty);
      expect(notices.shown.last.id, first.id);
    },
  );
}
