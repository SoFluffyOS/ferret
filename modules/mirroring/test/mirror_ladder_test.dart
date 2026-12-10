import 'dart:async';

import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/mirroring.dart';

import 'helpers/fakes.dart';

/// Which way the viewer takes to a paired phone that Ferret and a cable
/// both reach, and when it changes its mind.
void main() {
  late FakeHost host;
  late FakeSession pixel;
  late FakeRoute cable;
  late FakeControl control;
  late FerretRoute ferret;
  late MirrorRoutes routes;
  late MirrorViewer viewer;
  late MirroringSettings settings;
  late MirrorTarget phone;

  /// The phone reached over Wi-Fi debugging, unless [usb]: Ferret comes
  /// first only then, because a phone on a USB cable goes over it.
  Future<void> create({
    FutureOr<GeneratedMessage> Function(GeneratedMessage)? answer,
    bool connected = true,
    bool pluggedIn = true,
    bool usb = false,
    MirrorDecoder Function()? createDecoder,
  }) async {
    host = await FakeHost.create(
      settings: {MirroringSettings.lookForCableKey: true},
    );
    pixel = FakeSession(
      'pixel',
      answer: answer ?? (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [if (connected) pixel];
    control = FakeControl();
    cable = FakeRoute('adb', control: control);
    settings = MirroringSettings(host.settings);
    ferret = FerretRoute(host: host, featureId: MirroringFeature.featureId);
    routes = MirrorRoutes(
      ferret: ferret,
      settings: settings,
      receiverName: () => 'MacBook',
      pairedPhones: () => {'pixel': 'Pixel'},
      routes: [cable],
    )..start();
    viewer = MirrorViewer(
      routes: routes,
      createDecoder: createDecoder ?? FakeDecoder.new,
      codecs: const [.h264, .jpeg],
      settings: settings,
    );
    await settle();
    phone = switch (usb) {
      true => cable.target('2A13', 'Pixel', ferretDeviceId: 'pixel'),
      false => cable.target('192.168.1.20:41567', 'Pixel', wireless: true),
    };
    if (pluggedIn) {
      cable.find([phone]);
      await settle();
    }
  }

  tearDown(() async {
    await viewer.dispose();
    await routes.dispose();
  });

  test('plugged in over USB: the cable, faster, with no question on the '
      'phone', () async {
    await create(usb: true);

    await viewer.show('pixel');
    cable.feeds.single.play();
    await settle();

    expect(pixel.requests, isEmpty);
    expect(viewer.current?.way, MirrorWay.cable);
    expect(viewer.current?.viaFallback, isFalse);
    expect(viewer.control, control);
  });

  test(
    'connected and on Wi-Fi debugging: Ferret asks the phone, the cable '
    'waits',
    () async {
      await create();

      await viewer.show('pixel');

      expect(viewer.current?.way, MirrorWay.wifi);
      expect(viewer.current?.phase, ViewPhase.waitingForPhone);
      expect(cable.feeds, isEmpty);
    },
  );

  test('asked for control: the cable, with no question on the phone', () async {
    await create();

    await viewer.show('pixel', preferControl: true);
    cable.feeds.single.play();
    await settle();

    expect(pixel.requests, isEmpty);
    expect(viewer.current?.target.routeId, cable.id);
    expect(viewer.current?.deviceId, 'pixel');
    expect(viewer.current?.viaFallback, isFalse);
    expect(viewer.control, control);
  });

  test(
    'taking control while Ferret shows the phone stops that first',
    () async {
      await create();
      await viewer.show('pixel');
      ferret.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      await settle();

      await viewer.show('pixel', preferControl: true);

      expect(pixel.sentOf<Stop>(), hasLength(1));
      expect(viewer.current?.target.routeId, cable.id);
    },
  );

  test('not connected over Ferret: the cable right away', () async {
    await create(connected: false);

    await viewer.show('pixel');

    expect(viewer.current?.target.routeId, cable.id);
    expect(cable.feeds, hasLength(1));
  });

  test(
    'not connected and not plugged in: says so, with nothing tried',
    () async {
      await create(connected: false, pluggedIn: false);

      await viewer.show('pixel');
      await settle();

      expect(viewer.current?.end, ViewEnd.notConnected);
      expect(viewer.current?.endedAt, isNotNull);
      expect(cable.feeds, isEmpty);
    },
  );

  for (final (reason, end) in [
    (DenyReason.DENY_REASON_CANNOT_ASK, ViewEnd.cannotAsk),
    (DenyReason.DENY_REASON_VERSION, ViewEnd.version),
    (DenyReason.DENY_REASON_UNSUPPORTED, ViewEnd.unsupported),
    (DenyReason.DENY_REASON_NO_CODEC, ViewEnd.noCodec),
  ]) {
    test('Ferret ending with ${end.name} goes on over the cable', () async {
      await create(answer: (_) => StartDeny(reason: reason));

      await viewer.show('pixel');
      await settle();

      expect(end.mayFallBack, isTrue);
      expect(viewer.current?.target.routeId, cable.id);
      expect(viewer.current?.viaFallback, isTrue);
      expect(viewer.current?.isLive, isTrue);
      expect(cable.feeds, hasLength(1));
    });
  }

  test(
    'a phone that never answers the request goes on over the cable',
    () async {
      await create();
      pixel.answer = null;

      await viewer.show('pixel');
      await settle();

      expect(viewer.current?.target.routeId, cable.id);
      expect(viewer.current?.viaFallback, isTrue);
    },
  );

  for (final (reason, end) in [
    (DenyReason.DENY_REASON_DENIED, ViewEnd.denied),
    (DenyReason.DENY_REASON_TURNED_OFF, ViewEnd.turnedOff),
    (DenyReason.DENY_REASON_TIMEOUT, ViewEnd.timedOut),
    (DenyReason.DENY_REASON_BUSY, ViewEnd.busy),
  ]) {
    test('${end.name} is the owner\'s answer: never worked around with the '
        'cable', () async {
      await create(answer: (_) => StartDeny(reason: reason));

      await viewer.show('pixel');
      await settle();

      expect(end.mayFallBack, isFalse);
      expect(viewer.current?.end, end);
      expect(cable.feeds, isEmpty);
    });
  }

  test('a no on the prompt, after the phone asked, stays a no', () async {
    await create();
    await viewer.show('pixel');

    ferret.onDeny(pixel, StartDeny(reason: .DENY_REASON_DENIED));
    await settle();

    expect(viewer.current?.end, ViewEnd.denied);
    expect(cable.feeds, isEmpty);
  });

  test('once pictures showed over Ferret, a failure ends it: no silent '
      'switch to the cable', () async {
    await create();
    await viewer.show('pixel');
    ferret.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    await settle();

    ferret.onStop(pixel, Stop(reason: .STOP_REASON_FAILED));
    await settle();

    expect(viewer.current?.end, ViewEnd.failed);
    expect(cable.feeds, isEmpty);
  });

  test('the cable failing after a fall-through ends it there', () async {
    await create(answer: (_) => StartDeny(reason: .DENY_REASON_CANNOT_ASK));
    await viewer.show('pixel');
    await settle();

    cable.feeds.single.emit(const FeedEnded(.failed));
    await settle();

    expect(viewer.current?.end, ViewEnd.failed);
    expect(pixel.requests, hasLength(1), reason: 'Ferret is not asked again');
  });

  test(
    'the USB cable failing to start goes over Ferret instead, once',
    () async {
      await create(
        usb: true,
        answer: (_) => StartDeny(reason: .DENY_REASON_CANNOT_ASK),
      );
      await viewer.show('pixel');
      await settle();

      cable.feeds.single.emit(const FeedEnded(.failed));
      await settle();

      expect(pixel.requests, hasLength(1), reason: 'Ferret is asked');
      expect(viewer.current?.viaFallback, isFalse, reason: 'not "via cable"');
      expect(viewer.current?.isLive, isFalse);
      expect(cable.feeds, hasLength(1), reason: 'not back to the cable');
    },
  );

  test(
    'Stop while the cable is cleaned up stops: Ferret is not tried after',
    () async {
      await create(usb: true);
      await viewer.show('pixel');
      await settle();
      final cleanup = Completer<void>();
      cable.feeds.single.stopping = cleanup.future;

      cable.feeds.single.emit(const FeedEnded(.noCodec));
      await settle();
      await viewer.stop();
      cleanup.complete();
      await settle();

      expect(pixel.requests, isEmpty);
      expect(viewer.current?.isLive, isFalse);
    },
  );

  test(
    'the USB picture closing before it ever showed goes over Ferret',
    () async {
      await create(usb: true);
      await viewer.show('pixel');
      await settle();

      cable.feeds.single.emit(const FeedEnded(.lostConnection));
      await settle();

      expect(pixel.requests, hasLength(1));
    },
  );

  test(
    'the USB cable sending its setup, then closing before a picture, goes '
    'over Ferret',
    () async {
      await create(usb: true);
      await viewer.show('pixel');
      await settle();

      cable.feeds.single.emit(
        const FeedConfigured(
          MirrorStreamConfig(codec: .h264, width: 1080, height: 2400),
        ),
      );
      await settle();
      cable.feeds.single.emit(const FeedEnded(.lostConnection));
      await settle();

      expect(pixel.requests, hasLength(1));
    },
  );

  test(
    "the cable's setup failing after Ferret took over doesn't end Ferret",
    () async {
      final gate = Completer<void>();
      final answered = Completer<void>();
      var made = 0;
      await create(
        usb: true,
        answer: (_) async {
          await answered.future;
          return StartPending(timeoutSeconds: 60);
        },
        createDecoder: () => switch (made++) {
          0 => FakeDecoder(failConfigure: true)..configureGate = gate,
          _ => FakeDecoder(),
        },
      );
      await viewer.show('pixel');
      await settle();

      cable.feeds.single.emit(
        const FeedConfigured(
          MirrorStreamConfig(codec: .h264, width: 1080, height: 2400),
        ),
      );
      await settle();
      cable.feeds.single.emit(const FeedEnded(.lostConnection));
      await settle();
      expect(pixel.requests, hasLength(1));

      gate.complete();
      await settle();
      answered.complete();
      await settle();

      expect(viewer.current?.isLive, isTrue);
      expect(viewer.current?.end, isNull);
    },
  );

  test('stopping on the phone over USB is not worked around', () async {
    await create(usb: true);
    await viewer.show('pixel');
    await settle();

    cable.feeds.single.emit(const FeedEnded(.stoppedThere));
    await settle();

    expect(pixel.requests, isEmpty);
    expect(viewer.current?.end, ViewEnd.stoppedOnPhone);
  });

  group('quality presets', () {
    test('the preset in settings is what the route is asked for', () async {
      await create(connected: false);
      await settings.setQuality(.fast);

      await viewer.show('pixel');

      expect(cable.options.single.maxSize, 1600);
      expect(cable.options.single.bitrate, 3000000);
    });

    test('over the cable a change restarts the picture and keeps the '
        'session', () async {
      await create(connected: false, usb: true);
      await viewer.show('pixel');
      cable.feeds.single.play();
      await settle();
      final startedAt = viewer.current?.startedAt;

      await settings.setQuality(.sharp);
      await viewer.restart();
      await settle();

      expect(cable.feeds, hasLength(2));
      expect(cable.feeds.first.stops, 1);
      expect(cable.options.last.bitrate, 8000000);
      expect(viewer.current?.isMirroring, isTrue);
      expect(viewer.current?.startedAt, startedAt);
      expect(viewer.picture.value, isNotNull, reason: 'the last frame holds');
      expect(viewer.lastRecord, isNull);

      cable.feeds.last.play();
      await settle();
      expect(viewer.current?.phase, ViewPhase.streaming);
    });

    test('over Ferret nothing restarts: the phone would have to ask '
        'again', () async {
      await create(pluggedIn: false);
      await viewer.show('pixel');
      ferret.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      await settle();

      await viewer.restart();

      expect(pixel.requests, hasLength(1));
      expect(pixel.sentOf<Stop>(), isEmpty);
    });
  });

  group('a cable pulled out', () {
    test('holds the picture, and picks up when the phone is plugged back '
        'in', () async {
      await create(connected: false);
      await viewer.show('pixel');
      cable.feeds.single.play();
      await settle();

      cable.find(const []);
      cable.feeds.single.emit(const FeedEnded(.lostConnection));
      await settle();
      expect(viewer.current?.phase, ViewPhase.reconnecting);
      expect(cable.feeds, hasLength(1));

      cable.find([phone]);
      await settle();
      expect(cable.feeds, hasLength(2));
      cable.feeds.last.play();
      await settle();

      expect(viewer.current?.phase, ViewPhase.streaming);
    });
  });

  group('a device that starts by itself', () {
    test('ends for good when it drops: only it can start again', () async {
      await create();
      final feed = FakeFeed(
        const MirrorTarget(routeId: 'airplay', id: 'i1', name: 'iPhone'),
      );

      await viewer.showIncoming(feed);
      feed.play();
      await settle();
      expect(viewer.isShowingIncoming, isTrue);
      expect(viewer.current?.way, MirrorWay.airplay);

      feed.emit(const FeedEnded(.lostConnection));
      await settle();

      expect(viewer.current?.end, ViewEnd.lostConnection);
      expect(viewer.isShowingIncoming, isFalse);
    });
  });
}
