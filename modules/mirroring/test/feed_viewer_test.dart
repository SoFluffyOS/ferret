import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

import 'helpers/fakes.dart';

/// The viewer with a route that isn't Ferret's own: no prompt, no session,
/// only feed events.
void main() {
  late FakeHost host;
  late FakeRoute cable;
  late FakeReceiver receiver;
  late FakeControl control;
  late FakeDecoder decoder;
  late MirrorRoutes routes;
  late MirrorViewer viewer;
  late MirrorTarget galaxy;
  String? clipboard;
  var clipboardWrites = 0;
  Completer<void>? clipboardReads;
  var disposedInTest = false;

  Future<void> create() async {
    host = await FakeHost.create(
      settings: {MirroringSettings.moreWaysKey: true},
    );
    control = FakeControl();
    cable = FakeRoute('cable', control: control);
    receiver = FakeReceiver('cast');
    decoder = FakeDecoder();
    galaxy = cable.target('a1', 'Galaxy');
    final settings = MirroringSettings(host.settings);
    routes = MirrorRoutes(
      ferret: FerretRoute(host: host, featureId: MirroringFeature.featureId),
      settings: settings,
      receiverName: () => 'MacBook',
      routes: [cable],
      receivers: [receiver],
    )..start();
    viewer = MirrorViewer(
      routes: routes,
      createDecoder: () => decoder,
      codecs: const [.h264],
      settings: settings,
      clock: () => DateTime(2026, 11, 18, 21, 10),
      readClipboard: () async {
        final read = clipboard;
        await clipboardReads?.future;
        return read;
      },
      writeClipboard: (text) async {
        clipboard = text;
        clipboardWrites++;
      },
    );
    clipboard = null;
    clipboardWrites = 0;
    clipboardReads = null;
    await settle();
  }

  setUp(create);

  tearDown(() async {
    if (!disposedInTest) {
      await viewer.dispose();
      await routes.dispose();
    }

    disposedInTest = false;
  });

  test('a route that never asks goes from its first config straight to '
      'pictures, and may be controlled', () async {
    await viewer.startTarget(galaxy);
    expect(viewer.current?.phase, ViewPhase.requesting);
    expect(viewer.current?.deviceId, 'cable:a1');
    expect(cable.options.single.control, isTrue);
    expect(cable.options.single.codecs, [MirrorCodec.h264]);
    expect(viewer.control, isNull, reason: 'nothing to control yet');

    cable.feeds.single.play();
    await settle();

    expect(viewer.current?.phase, ViewPhase.streaming);
    expect(viewer.current?.config?.width, 1080);
    expect(viewer.picture.value?.width, 1080);
    expect(viewer.control, control);
  });

  group('what the phone copies', () {
    Future<FakeFeed> streaming() async {
      await viewer.startTarget(galaxy);
      final feed = cable.feeds.single..play();
      await settle();
      return feed;
    }

    test('lands on this computer\'s clipboard, once', () async {
      final feed = await streaming();

      feed.emit(const FeedCopied('from the phone'));
      await settle();
      feed.emit(const FeedCopied('from the phone'));
      await settle();

      expect(clipboard, 'from the phone');
      expect(clipboardWrites, 1);
    });

    test('waits while Ferret is locked, and the newest lands once it '
        'unlocks', () async {
      final feed = await streaming();
      clipboard = 'already here';

      viewer.setLocked(true);
      feed.emit(const FeedCopied('a secret'));
      feed.emit(const FeedCopied('the newest'));
      await settle();
      expect(clipboard, 'already here');

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'the newest');
    });

    test('an app\'s own window copies the same way: held while Ferret is '
        'locked', () async {
      clipboard = 'already here';

      viewer.setLocked(true);
      viewer.copyFromDevice('from an app\'s window');
      await settle();
      expect(clipboard, 'already here');

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'from an app\'s window');
    });

    test('Ferret locking while the clipboard is read still holds it', () async {
      final feed = await streaming();
      clipboard = 'already here';
      final reads = clipboardReads = Completer();

      feed.emit(const FeedCopied('a secret'));
      await settle();
      viewer.setLocked(true);
      reads.complete();
      await settle();
      expect(clipboard, 'already here');

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'a secret');
    });

    test('something copied here while a copy waits for the unlock wins, '
        'even with an earlier copy still on its way', () async {
      final feed = await streaming();
      clipboard = 'old';
      final reads = clipboardReads = Completer();

      feed.emit(const FeedCopied('earlier'));
      viewer.setLocked(true);
      feed.emit(const FeedCopied('held'));
      clipboard = 'copied here';
      reads.complete();
      await settle();

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'copied here');
    });

    test('copies land in the order the phone made them', () async {
      final feed = await streaming();
      clipboard = 'old';
      final reads = clipboardReads = Completer();

      feed
        ..emit(const FeedCopied('new'))
        ..emit(const FeedCopied('old'));
      reads.complete();
      await settle();

      expect(clipboard, 'old');
    });

    test('text Ferret put on the clipboard before the lock, copied here '
        'again while locked, still wins', () async {
      final feed = await streaming();
      feed.emit(const FeedCopied('A'));
      await settle();
      expect(clipboard, 'A');
      clipboard = 'B';

      viewer.setLocked(true);
      feed.emit(const FeedCopied('C'));
      await settle();
      clipboard = 'A';

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'A');
    });

    test('an image copied here while locked, with no text, wins', () async {
      final feed = await streaming();
      clipboard = 'already here';

      viewer.setLocked(true);
      feed.emit(const FeedCopied('from the phone'));
      await settle();
      clipboard = null;

      viewer.setLocked(false);
      await settle();
      expect(clipboard, isNull);
    });

    test('never lands over something copied here while locked', () async {
      final feed = await streaming();
      clipboard = 'already here';

      viewer.setLocked(true);
      feed.emit(const FeedCopied('from the phone'));
      await settle();
      clipboard = 'copied here meanwhile';

      viewer.setLocked(false);
      await settle();
      expect(clipboard, 'copied here meanwhile');
    });
  });

  test('a lost frame is skipped to the next keyframe, which the route is '
      'asked for', () async {
    await viewer.startTarget(galaxy);
    final feed = cable.feeds.single..play();
    await settle();

    decoder.fail();
    feed.emit(
      FeedFrame(MirrorFrame(data: Uint8List(1), ptsUs: 1000, keyframe: false)),
    );
    await settle();

    expect(feed.keyframeRequests, 1);
    expect(decoder.frames, hasLength(1));
  });

  test('the route ending the feed is said in the viewer\'s words, and '
      'recorded', () async {
    await viewer.startTarget(galaxy);
    final feed = cable.feeds.single..play();
    await settle();

    feed.emit(const FeedEnded(.stoppedThere));
    await settle();

    expect(viewer.current?.end, ViewEnd.stoppedOnPhone);
    expect(viewer.control, isNull);
    expect(viewer.lastRecord?.deviceName, 'Galaxy');
    expect(decoder.disposed, isTrue);
  });

  test('Stop here stops the feed', () async {
    await viewer.startTarget(galaxy);
    final feed = cable.feeds.single..play();
    await settle();

    await viewer.stop();

    expect(feed.stops, 1);
    expect(viewer.current?.end, ViewEnd.stoppedHere);
  });

  test(
    'a route that needs a step first says which, and opens nothing',
    () async {
      cable.statusNow = const RouteNeedsSetup(.authorizeComputer, detail: 'a1');

      await viewer.startTarget(galaxy);

      expect(viewer.current?.end, ViewEnd.needsSetup);
      expect(viewer.current?.setup, RouteSetup.authorizeComputer);
      expect(viewer.current?.setupDetail, 'a1');
      expect(cable.feeds, isEmpty);
    },
  );

  test('a route that can\'t open, or isn\'t there, ends the attempt', () async {
    cable.failOpen = true;
    await viewer.startTarget(galaxy);
    expect(viewer.current?.end, ViewEnd.failed);

    await viewer.startTarget(
      const MirrorTarget(routeId: 'gone', id: 'x', name: 'Ghost'),
    );
    expect(viewer.current?.end, ViewEnd.notConnected);
  });

  test('a route that opens and then stays silent gives up', () {
    fakeAsync((async) {
      create();
      async.flushMicrotasks();
      viewer.startTarget(galaxy);
      async.flushMicrotasks();

      async.elapse(const Duration(seconds: 11));

      expect(viewer.current?.end, ViewEnd.noAnswer);
      expect(cable.feeds.single.stops, 1);
      viewer.dispose();
      routes.dispose();
      async.flushMicrotasks();
      disposedInTest = true;
    });
  });

  test('a screen a device sends here itself replaces the one shown', () async {
    await viewer.startTarget(galaxy);
    final first = cable.feeds.single..play();
    await settle();
    routes.incoming.listen(viewer.showIncoming);
    final iphone = FakeFeed(
      const MirrorTarget(routeId: 'cast', id: 'i1', name: 'iPhone'),
    );

    receiver.receive(iphone);
    await settle();
    iphone.play(width: 1170, height: 2532);
    await settle();

    expect(first.stops, 1);
    expect(viewer.current?.deviceName, 'iPhone');
    expect(viewer.current?.phase, ViewPhase.streaming);
    expect(viewer.control, isNull, reason: 'this one is view only');
  });

  test('every way a feed ends has its words here, and back', () {
    for (final end in FeedEnd.values) {
      expect(ViewEnd.ofFeed(end).feedEnd, end);
    }

    expect(ViewEnd.decoderFailed.feedEnd, FeedEnd.failed);
  });

  test('keys travel as keyboard usages; keys off the keyboard don\'t', () {
    expect(MirrorKeys.usageOf(PhysicalKeyboardKey.keyA), 0x04);
    expect(MirrorKeys.usageOf(PhysicalKeyboardKey.enter), 0x28);
    expect(MirrorKeys.usageOf(PhysicalKeyboardKey.shiftLeft), 0xE1);
    expect(MirrorKeys.usageOf(PhysicalKeyboardKey.mediaPlayPause), isNull);

    final down = MirrorKeys.keyOf(
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.keyA,
        logicalKey: LogicalKeyboardKey.keyA,
        timeStamp: Duration.zero,
      ),
      modifiers: const {KeyModifier.shift},
    );
    final up = MirrorKeys.keyOf(
      const KeyUpEvent(
        physicalKey: PhysicalKeyboardKey.keyA,
        logicalKey: LogicalKeyboardKey.keyA,
        timeStamp: Duration.zero,
      ),
    );

    expect(down?.phase, KeyPhase.down);
    expect(down?.usage, 0x04);
    expect(down?.modifiers, {KeyModifier.shift});
    expect(up?.phase, KeyPhase.up);
  });
}
