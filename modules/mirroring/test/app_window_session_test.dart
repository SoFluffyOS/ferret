import 'dart:async';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

/// A control for an app's own display: remembers the sizes it was given.
class _ResizingControl extends FakeControl implements DisplayResizing {
  final List<(int, int)> sizes = [];

  @override
  void resizeDisplay(int width, int height) => sizes.add((width, height));
}

/// An app's own display whose density can change: remembers each one.
class _DensityFeed extends FakeFeed implements DisplayDensity {
  _DensityFeed(super.target, {super.control});

  final List<int> densities = [];

  @override
  void setDisplayDensity(int dpi) => densities.add(dpi);
}

class _OneApp implements AppDisplayRoute {
  final control = _ResizingControl();
  late _DensityFeed feed;
  AppDisplayOptions? options;

  /// What [openApp] waits for, for a phone slow to make the display.
  Future<void>? opening;

  @override
  Future<AppDisplaySupport> appDisplaySupport(MirrorTarget target) async =>
      const AppDisplaySupported();

  @override
  Future<List<PhoneApp>> apps(MirrorTarget target) async => const [];

  @override
  Future<List<PhoneTask>> tasks(MirrorTarget target) async => const [];

  @override
  Future<Set<String>> launcherPackages(MirrorTarget target) async => const {};

  /// Whether the phone is locked, and how many displays were asked for.
  bool locked = false;
  int opened = 0;

  @override
  Future<bool> isLocked(MirrorTarget target) async => locked;

  @override
  Future<bool> showOnPhone(MirrorTarget target, String packageName) async =>
      true;

  @override
  Future<MirrorFeed> openApp(
    MirrorTarget target,
    AppDisplayOptions options,
  ) async {
    this.options = options;
    opened++;
    await opening;
    return feed = _DensityFeed(target, control: control);
  }
}

void main() {
  const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9');
  const chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
  late _OneApp route;
  late List<String> copied;
  late List<String> revealed;

  AppWindowSession sessionOf({
    AppToShow show = const OpenApp('x'),
    MirrorDecoder Function()? decoder,
    Future<String?> Function()? readClipboard,
    Duration noticeTime = const Duration(seconds: 10),
    Duration firstPictureTimeout = const Duration(seconds: 10),
  }) => AppWindowSession(
    noticeTime: noticeTime,
    firstPictureTimeout: firstPictureTimeout,
    app: chrome,
    show: show,
    target: target,
    route: route,
    createDecoder: decoder ?? FakeDecoder.new,
    codecs: const [.h264, .jpeg],
    writeClipboard: (text) async => copied.add(text),
    readClipboard: readClipboard ?? () async => 'from the Mac',
    clock: () => DateTime(2026, 12, 16, 9, 5, 7),
    screenshots: ScreenshotStore(
      downloads: '/Users/me/Downloads',
      run: (executable, arguments) async =>
          revealed.add('$executable ${arguments.join(' ')}'),
    ),
  );

  setUp(() {
    route = _OneApp();
    copied = [];
    revealed = [];
  });

  /// A session showing its first picture, with the decoder that drew it.
  Future<(AppWindowSession, FakeDecoder)> shown({
    Duration noticeTime = const Duration(seconds: 10),
  }) async {
    late FakeDecoder decoder;
    final session = sessionOf(
      decoder: () => decoder = FakeDecoder(),
      noticeTime: noticeTime,
    );
    addTearDown(session.stop);
    await session.start(width: 2400, height: 1600, dpi: 320);
    route.feed.play();
    await pumpEventQueue();
    return (session, decoder);
  }

  test('a screenshot saves the app\'s picture, named after the phone and '
      'the app, and shows it in its folder', () async {
    final (session, decoder) = await shown();

    await session.screenshot();

    expect(decoder.saved, [
      '/Users/me/Downloads/Ferret/Pixel 9 Chrome 2026-12-16 at 09.05.07.png',
    ]);
    expect(session.notice, StageNotice.screenshotSaved);
    expect(session.screenshotFolder, 'Downloads › Ferret');

    await session.revealScreenshot();

    expect(revealed, [
      'open -R /Users/me/Downloads/Ferret/'
          'Pixel 9 Chrome 2026-12-16 at 09.05.07.png',
    ]);
    expect(session.notice, isNull);
  }, testOn: 'mac-os');

  test('⇧⌘S takes the screenshot, and one that can\'t be saved says '
      'so', () async {
    final (session, decoder) = await shown();
    decoder.canSave = false;

    session.perform(const TakeScreenshot());
    await pumpEventQueue();

    expect(session.notice, StageNotice.screenshotFailed);
    session.dismissNotice();
    expect(session.notice, isNull);
  });

  test('nothing is saved while Ferret is locked, or before the first '
      'picture', () async {
    final early = sessionOf();
    addTearDown(early.stop);
    await early.start(width: 2400, height: 1600, dpi: 320);
    await early.screenshot();
    expect(early.notice, isNull);

    final (session, decoder) = await shown();
    session.locked = true;

    await session.screenshot();

    expect(decoder.saved, isEmpty);
    expect(session.notice, isNull);
  });

  test('the notice goes away by itself', () async {
    final (session, _) = await shown(
      noticeTime: const Duration(milliseconds: 20),
    );

    await session.screenshot();
    expect(session.notice, StageNotice.screenshotSaved);

    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(session.notice, isNull);
  });

  test('starts the app\'s display at the window\'s size, H.264 only', () async {
    final session = sessionOf();

    await session.start(width: 2400, height: 1600, dpi: 320);

    final options = route.options;
    expect(options?.width, 2400);
    expect(options?.height, 1600);
    expect(options?.dpi, 320);
    expect(options?.codecs, [MirrorCodec.h264]);
    expect(options?.bitrate, AppWindowSession.bitrate);
    await session.stop();
  });

  test('a locked phone says so, and the app opens by itself once it is '
      'unlocked, at the window\'s size now', () async {
    final session = AppWindowSession(
      app: chrome,
      show: const OpenApp('x'),
      target: target,
      route: route,
      createDecoder: FakeDecoder.new,
      codecs: const [.h264],
      resizeDelay: Duration.zero,
      unlockPoll: const Duration(milliseconds: 10),
    );
    addTearDown(session.stop);
    route.locked = true;
    await session.start(width: 2400, height: 1600, dpi: 320);
    final first = route.feed;
    first.emit(const FeedEnded(.phoneLocked));
    await pumpEventQueue();

    expect(session.phase, AppWindowPhase.locked);
    expect(session.phase.isOver, isFalse, reason: 'the window waits');
    expect(first.stops, 1, reason: 'the empty display goes');
    session.resize(1200, 800);
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(route.opened, 1, reason: 'still locked');

    route.locked = false;
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(route.opened, 2);
    expect(route.options?.width, 1200);
    expect(route.options?.height, 800);
    expect(session.phase.isOver, isFalse);
  });

  test('follows where the app is', () async {
    final session = sessionOf();
    await session.start(width: 2400, height: 1600, dpi: 320);

    route.feed.emit(const FeedAppChanged(.opening));
    expect(session.phase, AppWindowPhase.opening);
    route.feed.emit(const FeedAppChanged(.shown));
    expect(session.phase, AppWindowPhase.shown);
    route.feed.emit(const FeedAppChanged(.left));
    expect(session.phase, AppWindowPhase.closedOnPhone);
    await session.stop();
  });

  test('says why the phone stopped sending the app', () async {
    for (final (end, phase) in [
      (FeedEnd.busy, AppWindowPhase.busy),
      (FeedEnd.lostConnection, AppWindowPhase.disconnected),
      (FeedEnd.failed, AppWindowPhase.failed),
    ]) {
      final session = sessionOf();
      await session.start(width: 100, height: 100, dpi: 160);

      route.feed.emit(FeedEnded(end));

      expect(session.phase, phase);
    }
  });

  test('resizes the display a moment after the window stops changing', () {
    fakeAsync((async) {
      final session = sessionOf();
      unawaited(session.start(width: 2400, height: 1600, dpi: 320));
      async.flushMicrotasks();

      session
        ..resize(2000, 1500)
        ..resize(1800, 1200);
      async.elapse(session.resizeDelay);

      expect(route.control.sizes, [(1800, 1200)]);
      unawaited(session.stop());
      async.flushMicrotasks();
    });
  });

  test('passes clicks and keys on, pastes the Mac\'s clipboard, and puts '
      'what the app copies on it', () async {
    final session = sessionOf();
    await session.start(width: 2400, height: 1600, dpi: 320);

    session
      ..perform(
        const SendPointer(MirrorPointer(phase: .down, x: 0.5, y: 0.5)),
      )
      ..perform(const PressButton(.back))
      ..perform(const PasteClipboard());
    await Future<void>.delayed(Duration.zero);
    route.feed.emit(const FeedCopied('from the app'));
    await Future<void>.delayed(Duration.zero);

    expect(route.control.pointers, hasLength(1));
    expect(route.control.pressed, [DeviceButton.back]);
    expect(route.control.pasted, ['from the Mac']);
    expect(copied, ['from the app']);
    await session.stop();
  });

  test('stopping gives the app back: the feed stops', () async {
    final session = sessionOf();
    await session.start(width: 2400, height: 1600, dpi: 320);

    await session.stop();
    await session.stop();

    expect(route.feed.stops, 1);
  });

  test('an app that stayed on the phone lets the encoder go at once, and '
      'the window still says why', () async {
    final session = sessionOf();
    await session.start(width: 2400, height: 1600, dpi: 320);

    route.feed.emit(const FeedAppChanged(.stayedOnPhone));
    await Future<void>.delayed(Duration.zero);

    expect(route.feed.stops, 1);
    expect(session.phase, AppWindowPhase.stayedOnPhone);
  });

  test('a stop while the display is still being made waits for it, and '
      'lets it go', () async {
    final slow = Completer<void>();
    route.opening = slow.future;
    final session = sessionOf();
    final starting = session.start(width: 2400, height: 1600, dpi: 320);

    var stopped = false;
    final stopping = session.stop().then((_) => stopped = true);
    await Future<void>.delayed(Duration.zero);
    expect(stopped, isFalse);

    slow.complete();
    await starting;
    await stopping;
    expect(route.feed.stops, 1);
    expect(identical(session.stop(), session.stop()), isTrue);
  });

  test(
    'nothing typed or pasted reaches the phone while Ferret is locked',
    () async {
      final session = sessionOf()..locked = true;
      await session.start(width: 2400, height: 1600, dpi: 320);

      session
        ..perform(const SendText('secret'))
        ..perform(const PasteClipboard());
      await Future<void>.delayed(Duration.zero);

      expect(route.control.typed, isEmpty);
      expect(route.control.pasted, isEmpty);
      await session.stop();
    },
  );

  test('nothing is decoded while Ferret is locked, and the picture comes '
      'back from a keyframe', () async {
    final (session, decoder) = await shown();
    final decodedBefore = decoder.frames.length;
    final keyframesBefore = route.feed.keyframeRequests;

    session.locked = true;
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 1, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore));

    session.locked = false;
    expect(route.feed.keyframeRequests, keyframesBefore + 1);
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 2, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore + 1));
  });

  test('nothing is decoded while the window can\'t be seen, and the '
      'picture comes back from a keyframe', () async {
    final (session, decoder) = await shown();
    final decodedBefore = decoder.frames.length;
    final keyframesBefore = route.feed.keyframeRequests;

    session.hidden = true;
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 1, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore));
    expect(session.picture.value, isNotNull, reason: 'the last one stays');

    session.hidden = false;
    expect(route.feed.keyframeRequests, keyframesBefore + 1);
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 2, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore + 1));
  });

  test('a window hidden while Ferret is locked stays paused until both '
      'let go', () async {
    final (session, decoder) = await shown();
    final decodedBefore = decoder.frames.length;

    session
      ..locked = true
      ..hidden = true
      ..locked = false;
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 1, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore));

    session.hidden = false;
    route.feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 2, keyframe: true)),
    );
    expect(decoder.frames, hasLength(decodedBefore + 1));
  });

  test('a window that starts while Ferret is locked decodes nothing', () async {
    late FakeDecoder decoder;
    final session = sessionOf(decoder: () => decoder = FakeDecoder())
      ..locked = true;
    addTearDown(session.stop);
    await session.start(width: 2400, height: 1600, dpi: 320);
    route.feed.play();
    await pumpEventQueue();

    expect(decoder.frames, isEmpty);
    expect(session.picture.value, isNull);
  });

  test('Ferret locking while the clipboard is read pastes nothing', () async {
    final reading = Completer<String?>();
    final session = sessionOf(readClipboard: () => reading.future);
    await session.start(width: 2400, height: 1600, dpi: 320);

    session.perform(const PasteClipboard());
    session.locked = true;
    reading.complete('a secret');
    await Future<void>.delayed(Duration.zero);

    expect(route.control.pasted, isEmpty);
    await session.stop();
  });

  test('locked, only releases of what was pressed before go: no key or '
      'button stays down on the phone', () async {
    final session = sessionOf();
    addTearDown(session.stop);
    await session.start(width: 2400, height: 1600, dpi: 320);
    session.locked = true;

    session
      ..perform(const SendKey(MirrorKey(phase: .down, usage: 0x04)))
      ..perform(const SendText('secret'))
      ..perform(
        const SendPointer(MirrorPointer(phase: .down, x: 0.5, y: 0.5)),
      )
      ..perform(const SendKey(MirrorKey(phase: .up, usage: 0x04)))
      ..perform(
        const SendPointer(MirrorPointer(phase: .up, x: 0.5, y: 0.5)),
      );

    expect(route.control.keys.map((key) => key.phase), [KeyPhase.up]);
    expect(route.control.typed, isEmpty);
    expect(route.control.pointers.map((pointer) => pointer.phase), [
      PointerPhase.up,
    ]);
  });

  test('a window whose first picture never comes says it failed', () async {
    final session = sessionOf(
      firstPictureTimeout: const Duration(milliseconds: 20),
    );
    addTearDown(session.stop);
    await session.start(width: 2400, height: 1600, dpi: 320);
    route.feed.emit(const FeedAppChanged(.shown));

    await Future<void>.delayed(const Duration(milliseconds: 60));

    expect(session.phase, AppWindowPhase.failed);
  });

  test('locked, a window waits for its first picture until unlocked', () async {
    final session = sessionOf(
      firstPictureTimeout: const Duration(milliseconds: 20),
    );
    addTearDown(session.stop);
    session.locked = true;
    await session.start(width: 2400, height: 1600, dpi: 320);
    route.feed.emit(const FeedAppChanged(.shown));

    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(session.phase, AppWindowPhase.shown);

    session.locked = false;
    route.feed.play();
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(session.phase, AppWindowPhase.shown);
  });

  test(
    'a window locked while it waits fails only once unlocked for good',
    () async {
      final session = sessionOf(
        firstPictureTimeout: const Duration(milliseconds: 20),
      );
      addTearDown(session.stop);
      await session.start(width: 2400, height: 1600, dpi: 320);
      route.feed.emit(const FeedAppChanged(.shown));
      session.locked = true;

      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(session.phase, AppWindowPhase.shown);

      session.locked = false;
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(session.phase, AppWindowPhase.failed);
    },
  );

  test('a first picture in time keeps the window', () async {
    final session = sessionOf(
      firstPictureTimeout: const Duration(milliseconds: 40),
    );
    addTearDown(session.stop);
    await session.start(width: 2400, height: 1600, dpi: 320);
    route.feed
      ..play()
      ..emit(const FeedAppChanged(.shown));

    await Future<void>.delayed(const Duration(milliseconds: 80));

    expect(session.phase, AppWindowPhase.shown);
  });

  test('a picture this computer can\'t decode ends the window', () async {
    final session = sessionOf(
      decoder: () => FakeDecoder(failConfigure: true),
    );
    await session.start(width: 2400, height: 1600, dpi: 320);

    route.feed.play();
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(session.phase, AppWindowPhase.failed);
  });

  test('a window moved to a screen with another pixel ratio gives its '
      'display the new density, also before the display is there', () async {
    final slow = Completer<void>();
    route.opening = slow.future;
    final session = sessionOf();
    addTearDown(session.stop);
    final starting = session.start(width: 2400, height: 1600, dpi: 320);

    session.setDensity(160);
    slow.complete();
    await starting;
    expect(route.feed.densities, [160]);

    session.setDensity(320);
    expect(route.feed.densities, [160, 320]);
  });

  test('a resize before the display is there goes once it is', () {
    fakeAsync((async) {
      final slow = Completer<void>();
      route.opening = slow.future;
      final session = sessionOf();
      unawaited(session.start(width: 2400, height: 1600, dpi: 320));

      session.resize(1800, 1200);
      async.elapse(session.resizeDelay);
      slow.complete();
      async.flushMicrotasks();

      expect(route.control.sizes, [(1800, 1200)]);
      unawaited(session.stop());
      async.flushMicrotasks();
    });
  });
}
