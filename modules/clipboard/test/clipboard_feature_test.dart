import 'package:clipboard/clipboard.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret_clipboard/ferret_clipboard.dart';
import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fakes.dart';

void main() {
  late FakeClipboard clipboard;
  late FakeHost host;
  late FakeSession pixel;
  late ClipboardFeature feature;
  late DateTime now;

  Future<void> start({
    Map<String, Object?>? settings,
    ClipboardAccess access = .always,
    ClipboardContent? initial,
  }) async {
    clipboard = FakeClipboard(access: access, content: initial);
    host = await FakeHost.create(settings: settings);
    pixel = FakeSession('pixelpixelpixelp');
    host.sessions = [pixel];
    now = DateTime(2026, 11, 18, 9);
    feature = ClipboardFeature(clipboard: () => clipboard, clock: () => now);
    await feature.start(host);
  }

  tearDown(() => feature.stop());

  group('sending', () {
    test('a copy here goes to connected devices', () async {
      await start();

      clipboard.copy(const .text('hello'));
      await settle();

      expect(pixel.pushes.single.item.text, 'hello');
      expect(pixel.pushes.single.item.sourceDeviceId, host.identity.deviceId);
      expect(pixel.pushes.single.item.contentHash, hasLength(32));
      expect(feature.latest?.direction, ClipDirection.sent);
      expect(feature.latest?.deviceNames, ['Pixel']);
    });

    test('Activity names the device as this device calls it', () async {
      await start();
      await nameHere(host.trustStore, pixel.remoteDeviceId, 'Work phone');

      clipboard.copy(const .text('hello'));
      await settle();

      expect(feature.latest?.deviceNames, ['Work phone']);
    });

    test('links are sent as links', () async {
      await start();

      clipboard.copy(const .text('https://ferret.dev/docs'));
      await settle();

      expect(pixel.pushes.single.item.kind.name, 'CLIP_KIND_URL');
    });

    test('what was on the clipboard at start is not sent', () async {
      await start(initial: const .text('old'));

      clipboard.copy(const .text('old'));
      await settle();

      expect(pixel.pushes, isEmpty);
    });

    test('the same content copied twice is sent once', () async {
      await start();

      clipboard.copy(const .text('twice'));
      await settle();
      clipboard.copy(const .text('twice'));
      await settle();

      expect(pixel.pushes, hasLength(1));
    });

    test('nothing is sent when auto send is off', () async {
      await start(settings: {ClipboardSettings.autoSendKey: false});

      clipboard.copy(const .text('quiet'));
      await settle();

      expect(clipboard.watching, isFalse);
      expect(pixel.pushes, isEmpty);
    });

    test('turning auto send off stops watching', () async {
      await start();
      expect(clipboard.watching, isTrue);

      await feature.settings.setAutoSend(false);
      await settle();

      expect(clipboard.watching, isFalse);
    });

    test('iOS never reads on its own', () async {
      await start(access: .onRequest);

      clipboard.copy(const .text('hello'));
      await settle();

      expect(clipboard.watching, isFalse);
      expect(pixel.pushes, isEmpty);
    });

    test('Send clipboard sends even what was sent already', () async {
      await start();
      clipboard.copy(const .text('again'));
      await settle();

      final result = await feature.sendClipboard();

      expect(result, ClipSendResult.sent);
      expect(pixel.pushes, hasLength(2));
    });

    test('Send clipboard to one device reaches only that one', () async {
      await start();
      final laptop = FakeSession('laptoplaptoplapt', name: 'Laptop');
      host.sessions = [pixel, laptop];
      clipboard.content = const .text('just you');

      final result = await feature.sendClipboard(
        toDeviceId: laptop.remoteDeviceId,
      );

      expect(result, ClipSendResult.sent);
      expect(pixel.pushes, isEmpty);
      expect(laptop.pushes, hasLength(1));
    });

    test('the tile sends the text it read', () async {
      await start(access: .foreground);

      final result = await feature.sendText('from the tile');

      expect(result, ClipSendResult.sent);
      expect(pixel.pushes.single.item.text, 'from the tile');
    });

    test('an empty clipboard says so', () async {
      await start();

      expect(await feature.sendClipboard(), ClipSendResult.nothingToSend);
    });

    test(
      'with no devices, the copy is kept for one that connects soon',
      () async {
        await start();
        host.sessions = [];

        clipboard.copy(const .text('later'));
        await settle();
        final waiting = feature.latest;
        expect(waiting?.skip, ClipSkip.noDevices);
        expect(feature.isWaiting(feature.history.first), isTrue);

        now = now.add(const Duration(seconds: 30));
        host.sessions = [pixel];
        feature.onSessionOpened(pixel);
        await settle();

        expect(pixel.pushes.single.item.text, 'later');
        final delivered = feature.history.single;
        expect(delivered.skip, ClipSkip.none);
        expect(delivered.deliveredLater, isTrue);
        expect(delivered.deviceNames, ['Pixel']);
        expect(feature.isWaiting(delivered), isFalse);
      },
    );

    test('a device that connects after the expiry gets nothing old', () async {
      await start();
      host.sessions = [];
      clipboard.copy(const .text('stale'));
      await settle();

      now = now.add(const Duration(minutes: 3));
      expect(feature.isWaiting(feature.history.single), isFalse);
      feature.onSessionOpened(pixel);
      await settle();

      expect(pixel.pushes, isEmpty);
      expect(feature.history.single.skip, ClipSkip.noDevices);
    });

    test('a failed send is reported, not hidden', () async {
      await start();
      pixel.failSends = true;
      clipboard.content = const .text('lost');

      expect(await feature.sendClipboard(), ClipSendResult.failed);
    });
  });

  group('private items', () {
    test('are skipped by default and kept out of history', () async {
      await start();

      clipboard.copy(const .text('hunter2', sensitive: true));
      await settle();

      expect(pixel.pushes, isEmpty);
      expect(feature.latest?.skip, ClipSkip.sensitive);
      expect(feature.latest?.item.text, isEmpty);
      expect(feature.latest?.hasContent, isFalse);
    });

    test('are sent marked private when turned on', () async {
      await start(settings: {ClipboardSettings.syncSensitiveKey: true});

      clipboard.copy(const .text('hunter2', sensitive: true));
      await settle();

      expect(pixel.pushes.single.item.sensitive, isTrue);
    });

    test('received ones are skipped by default', () async {
      await start();

      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('pin', sensitive: true)),
      );

      expect(clipboard.writes, isEmpty);
      expect(feature.latest?.skip, ClipSkip.sensitive);
    });

    test('leave memory after the expiry', () async {
      await start(
        settings: {
          ClipboardSettings.syncSensitiveKey: true,
          ClipboardSettings.expirySecondsKey: 1,
        },
      );

      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('pin', sensitive: true)),
      );
      expect(feature.latest?.item.text, 'pin');
      expect(clipboard.writes.single.sensitive, isTrue);

      await Future<void>.delayed(const Duration(milliseconds: 1100));

      expect(feature.latest?.redacted, isTrue);
      expect(feature.latest?.item.text, isEmpty);
    });
  });

  test('clips from a device that is no longer paired leave Recent clips; '
      'what this device sent stays', () async {
    await start();
    await feature.onEnvelope(pixel, envelopeOf(pushOf('from the pixel')));
    expect(feature.history, hasLength(1));

    await feature.onPairedDevices({'someone-else'});

    expect(feature.history, isEmpty);
  });

  group('images', () {
    final small = Uint8List.fromList(List.filled(64, 1));

    test('are sent to devices that take images', () async {
      await start();

      clipboard.copy(.image(small, imageMime: 'image/png'));
      await settle();

      expect(pixel.pushes.single.item.image, small);
      expect(pixel.pushes.single.item.imageMime, 'image/png');
    });

    test('over the size limit are not sent', () async {
      await start(settings: {ClipboardSettings.maxImageBytesKey: 32});

      clipboard.copy(.image(small, imageMime: 'image/png'));
      await settle();

      expect(pixel.pushes, isEmpty);
      expect(feature.latest?.skip, ClipSkip.tooLarge);
    });

    test('are not sent when images are off', () async {
      await start(settings: {ClipboardSettings.syncImagesKey: false});

      clipboard.content = .image(small, imageMime: 'image/png');
      final result = await feature.sendClipboard();

      expect(result, ClipSendResult.imagesOff);
      expect(pixel.pushes, isEmpty);
    });

    test('skip devices that turned images off', () async {
      await start();
      host.sessions = [
        FakeSession('nopicsnopicsnopi', flags: ['receive']),
      ];
      clipboard.content = .image(small, imageMime: 'image/png');

      expect(await feature.sendClipboard(), ClipSendResult.noDevices);
    });

    test('put here by another feature go on the clipboard and stay '
        'here', () async {
      await start();
      final photo = Uint8List.fromList(List.filled(64, 7));

      expect(
        await feature.putOnClipboard(.image(photo, imageMime: 'image/jpeg')),
        isTrue,
      );
      await settle();

      expect(clipboard.writes.single.image, photo);
      expect(clipboard.writes.single.imageMime, 'image/jpeg');
      expect(pixel.pushes, isEmpty);
    });

    test('a converted copy of a put image is not sent out either', () async {
      final converted = Uint8List.fromList(List.filled(64, 9));
      await start();
      clipboard.storeAs = .image(converted, imageMime: 'image/png');

      await feature.putOnClipboard(
        .image(Uint8List.fromList(List.filled(64, 7)), imageMime: 'image/jpeg'),
      );
      await settle();

      expect(clipboard.content?.image, converted);
      expect(pixel.pushes, isEmpty);
    });

    test('a copy made here just after put text still goes out', () async {
      await start();
      // Copied here before the put could read the clipboard back.
      clipboard.storeAs = const .text('copied here');

      await feature.putOnClipboard(const .text('from the phone'));
      await settle();

      expect(pixel.pushes.single.item.text, 'copied here');
    });

    test('a failed put says so', () async {
      await start();
      clipboard.failWrites = true;

      expect(
        await feature.putOnClipboard(.image(small, imageMime: 'image/png')),
        isFalse,
      );
    });

    test('received over the limit are dropped', () async {
      await start(settings: {ClipboardSettings.maxImageBytesKey: 32});
      final push = pushOf('')
        ..item.kind = .CLIP_KIND_IMAGE
        ..item.image = small
        ..item.imageMime = 'image/png';

      await feature.onEnvelope(pixel, envelopeOf(push));

      expect(clipboard.writes, isEmpty);
      expect(feature.latest?.skip, ClipSkip.tooLarge);
    });
  });

  group('receiving', () {
    test(
      'puts the clip on the clipboard and says where it came from',
      () async {
        await start();

        await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));

        expect(clipboard.writes.single.text, 'from the phone');
        expect(feature.latest?.direction, ClipDirection.received);
        expect(feature.latest?.onClipboard, isTrue);
        expect(feature.latest?.deviceNames, ['Pixel']);
      },
    );

    test('never echoes what it just wrote back to the devices', () async {
      await start();

      await feature.onEnvelope(pixel, envelopeOf(pushOf('ping pong')));
      await settle();

      expect(clipboard.writes, hasLength(1));
      expect(pixel.pushes, isEmpty);
    });

    test('the same item arriving twice is applied once', () async {
      await start();

      await feature.onEnvelope(pixel, envelopeOf(pushOf('once')));
      clipboard.content = const .text('something else');
      await feature.onEnvelope(pixel, envelopeOf(pushOf('once')));

      expect(clipboard.writes, hasLength(1));
      expect(feature.history, hasLength(1));
    });

    test('content already on the clipboard is not written again, but is '
        'still noted', () async {
      await start();
      clipboard.copy(const .text('same'));
      await settle();
      final copies = <ClipCopy>[];
      final listening = feature.copies.listen(copies.add);
      addTearDown(listening.cancel);

      await feature.onEnvelope(pixel, envelopeOf(pushOf('same', id: 'other')));
      await settle();

      expect(clipboard.writes, isEmpty);
      expect(feature.latest?.direction, ClipDirection.received);
      expect(feature.latest?.onClipboard, isTrue);
      expect(feature.latest?.skip, ClipSkip.none);
      expect(feature.latest?.deviceNames, ['Pixel']);
      expect(copies, isEmpty);
      expect(pixel.pushes.where((push) => push.item.id == 'other'), isEmpty);
    });

    test('its own items coming back are ignored', () async {
      await start();

      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('mine', source: host.identity.deviceId)),
      );

      expect(clipboard.writes, isEmpty);
    });

    test('with auto receive off, waits for Copy', () async {
      await start(settings: {ClipboardSettings.autoReceiveKey: false});

      await feature.onEnvelope(pixel, envelopeOf(pushOf('on demand')));
      expect(clipboard.writes, isEmpty);
      expect(feature.latest?.onClipboard, isFalse);

      final latest = feature.latest;
      if (latest == null) {
        fail('The received clip should be in history');
      }

      expect(await feature.copyToClipboard(latest), isTrue);
      await settle();

      expect(clipboard.writes.single.text, 'on demand');
      expect(feature.latest?.onClipboard, isTrue);
      expect(pixel.pushes, isEmpty);
    });

    test('a failed write is shown in history', () async {
      await start();
      clipboard.failWrites = true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('nope')));

      expect(feature.latest?.skip, ClipSkip.writeFailed);
    });
  });

  test('history keeps the last 20 and clears', () async {
    await start();

    for (var index = 0; index < 25; index++) {
      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('clip $index', id: 'id-$index')),
      );
    }

    expect(feature.history, hasLength(ClipboardFeature.historyLimit));
    expect(feature.latest?.item.text, 'clip 24');

    feature.clearHistory();
    expect(feature.history, isEmpty);
  });

  test('flags follow the settings', () async {
    await start(settings: {ClipboardSettings.syncImagesKey: false});

    expect(feature.flags, containsAll(['receive', 'send']));
    expect(feature.flags, isNot(contains('images')));
  });

  test('an iPhone never says it sends by itself', () async {
    await start(access: .onRequest);

    expect(feature.flags, contains('receive'));
    expect(feature.flags, isNot(contains('send')));
  });

  group('copies to keep', () {
    test('a copy here is noted, a private one never', () async {
      await start();
      final copies = <ClipCopy>[];
      final subscription = feature.copies.listen(copies.add);

      clipboard.copy(const .text('keep me'));
      await settle();
      clipboard.copy(const .text('keep me'));
      await settle();
      clipboard.copy(const .text('secret', sensitive: true));
      await settle();

      expect([for (final copy in copies) copy.content.text], ['keep me']);
      expect(copies.single.fromDeviceId, isNull);
      await subscription.cancel();
    });

    test('listening watches the clipboard while copies stay here', () async {
      await start(settings: {ClipboardSettings.autoSendKey: false});
      expect(clipboard.watching, isFalse);

      final copies = <ClipCopy>[];
      final subscription = feature.copies.listen(copies.add);
      await settle();
      clipboard.copy(const .text('local only'));
      await settle();

      expect(clipboard.watching, isTrue);
      expect(copies.single.content.text, 'local only');
      expect(pixel.pushes, isEmpty);

      await subscription.cancel();
      await settle();
      expect(clipboard.watching, isFalse);
    });

    test(
      'a clip from another device is noted with where it came from',
      () async {
        await start();
        final copies = <ClipCopy>[];
        final subscription = feature.copies.listen(copies.add);

        await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
        await settle();

        expect(copies.single.content.text, 'from the phone');
        expect(copies.single.fromDeviceId, pixel.remoteDeviceId);
        await subscription.cancel();
      },
    );
  });

  group('while Ferret is locked', () {
    test('a received clip waits off the clipboard, and the newest goes on '
        'it at unlock', () async {
      await start();
      var locked = true;
      feature.holdsReceived = () => locked;

      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('first', id: 'remote-1')),
      );
      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('second', id: 'remote-2')),
      );

      expect(clipboard.writes, isEmpty);
      expect(feature.latest?.onClipboard, isFalse);

      locked = false;
      await feature.releaseHeld();

      expect(clipboard.writes.single.text, 'second');
      expect(feature.latest?.onClipboard, isTrue);
    });

    test('a held clip that expired stays off the clipboard', () async {
      await start();
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('old news')));
      now = now.add(const Duration(hours: 2));
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
    });

    test('a held clip never replaces something copied here after it', () async {
      await start();
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      now = now.add(const Duration(seconds: 30));
      clipboard.copy(const .text('copied here'));
      await settle();
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(clipboard.content?.text, 'copied here');
    });

    test('a held clip copied here before it still goes on at unlock', () async {
      await start();
      feature.holdsReceived = () => true;

      clipboard.copy(const .text('copied here'));
      await settle();
      now = now.add(const Duration(seconds: 30));
      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes.single.text, 'from the phone');
    });

    test('a held clip never replaces a copy Ferret could not see', () async {
      await start(access: .foreground, initial: const .text('before'));
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      clipboard.content = const .text('copied in another app');
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(clipboard.content?.text, 'copied in another app');
    });

    test('a clip held again after a relock keeps what the clipboard held '
        'as it arrived', () async {
      await start(access: .foreground, initial: const .text('before'));
      feature.holdsReceived = () => true;
      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));

      // Locked again while unlocking reads the clipboard, and another app
      // copies just after that read.
      clipboard.onRead = () {
        clipboard.onRead = null;
        clipboard.content = const .text('copied in another app');
      };
      await feature.releaseHeld();
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(clipboard.content?.text, 'copied in another app');
    });

    test('a held clip goes on when the clipboard did not change', () async {
      await start(access: .foreground, initial: const .text('before'));
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes.single.text, 'from the phone');
    });

    test('where the clipboard is read only on request, a copy elsewhere '
        'while held still counts', () async {
      await start(access: .onRequest);
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      expect(clipboard.watching, isTrue);
      now = now.add(const Duration(seconds: 30));
      clipboard.copy(const .text('copied in another app'));
      await settle();
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(clipboard.watching, isFalse);
    });

    test('where the clipboard is read only on request, a held clip still '
        'goes on at unlock', () async {
      await start(access: .onRequest);
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes.single.text, 'from the phone');
    });

    test('a newer clip already on the clipboard drops the held one', () async {
      await start(initial: const .text('same'));
      clipboard.copy(const .text('same'));
      await settle();
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('older')));
      await feature.onEnvelope(
        pixel,
        envelopeOf(pushOf('same', id: 'remote-2')),
      );
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(clipboard.content?.text, 'same');
    });

    test('a held clip from a device unpaired meanwhile stays off', () async {
      await start();
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('sold phone')));
      await feature.onPairedDevices({});
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
    });

    test('until the app starts, the UI holds received clips', () async {
      await start();
      final ui = ClipboardFeatureUi(feature: feature, system: _Desktop());
      addTearDown(ui.viewModel.dispose);

      await feature.onEnvelope(pixel, envelopeOf(pushOf('too early')));
      expect(clipboard.writes, isEmpty);

      final lock = _Lock()..isLocked = true;
      await ui.onAppStarted(_LockContext(lock));
      await settle();
      expect(clipboard.writes, isEmpty);

      lock.unlock();
      await settle();
      expect(clipboard.writes.single.text, 'too early');
    });

    test('an app started unlocked puts what came early on', () async {
      await start();
      final ui = ClipboardFeatureUi(feature: feature, system: _Desktop());
      addTearDown(ui.viewModel.dispose);

      await feature.onEnvelope(pixel, envelopeOf(pushOf('too early')));
      await ui.onAppStarted(_LockContext(_Lock()));
      await settle();

      expect(clipboard.writes.single.text, 'too early');
    });

    test('clearing the history forgets a held clip too', () async {
      await start();
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('forgotten phone')));
      feature.clearHistory();
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
      expect(feature.history, isEmpty);
    });

    test(
      'a clip still arriving when the history is cleared is not noted',
      () async {
        await start();
        feature.holdsReceived = () => true;

        final arriving = feature.onEnvelope(
          pixel,
          envelopeOf(pushOf('forgotten phone')),
        );
        feature.clearHistory();
        await arriving;
        feature.holdsReceived = () => false;
        await feature.releaseHeld();

        expect(clipboard.writes, isEmpty);
        expect(feature.history, isEmpty);
      },
    );

    test('a lock while the clipboard is read at unlock keeps the clip '
        'waiting', () async {
      await start(access: .foreground, initial: const .text('before'));
      var locked = true;
      feature.holdsReceived = () => locked;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      locked = false;
      final releasing = feature.releaseHeld();
      locked = true;
      await releasing;

      expect(clipboard.writes, isEmpty);

      locked = false;
      await feature.releaseHeld();

      expect(clipboard.writes.single.text, 'from the phone');
    });

    test('where the clipboard is read only on request, a copy in the same '
        'instant as a held clip still counts', () async {
      await start(access: .onRequest);
      feature.holdsReceived = () => true;

      await feature.onEnvelope(pixel, envelopeOf(pushOf('from the phone')));
      clipboard.copy(const .text('copied in another app'));
      await settle();
      feature.holdsReceived = () => false;
      await feature.releaseHeld();

      expect(clipboard.writes, isEmpty);
    });
  });
}

class _Lock extends ChangeNotifier implements AppLockStatus {
  @override
  bool isLocked = false;

  void unlock() {
    isLocked = false;
    notifyListeners();
  }
}

class _LockContext implements FeatureContext {
  _LockContext(this.appLock);

  @override
  final AppLockStatus appLock;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Desktop extends Fake implements FerretSystem {
  @override
  bool get isAndroid => false;

  @override
  Stream<SystemAction> get actions => const Stream.empty();
}
