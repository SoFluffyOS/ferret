import 'dart:async';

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

class _OneApp implements AppDisplayRoute {
  final control = _ResizingControl();
  late FakeFeed feed;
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
  Future<MirrorFeed> openApp(
    MirrorTarget target,
    AppDisplayOptions options,
  ) async {
    this.options = options;
    await opening;
    return feed = FakeFeed(target, control: control);
  }
}

void main() {
  const target = MirrorTarget(routeId: 'adb', id: 'ABC123', name: 'Pixel 9');
  const chrome = PhoneApp(packageName: 'com.android.chrome', label: 'Chrome');
  late _OneApp route;
  late List<String> copied;

  AppWindowSession sessionOf({
    AppToShow show = const OpenApp('x'),
    MirrorDecoder Function()? decoder,
    Future<String?> Function()? readClipboard,
  }) => AppWindowSession(
    app: chrome,
    show: show,
    target: target,
    route: route,
    createDecoder: decoder ?? FakeDecoder.new,
    codecs: const [.h264, .jpeg],
    writeClipboard: (text) async => copied.add(text),
    readClipboard: readClipboard ?? () async => 'from the Mac',
  );

  setUp(() {
    route = _OneApp();
    copied = [];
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
