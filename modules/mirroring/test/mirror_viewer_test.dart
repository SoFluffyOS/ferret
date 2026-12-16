import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protocol/mirroring.dart';

import 'helpers/fakes.dart';

void main() {
  late FakeHost host;
  late FakeSession pixel;
  late FakeDecoder decoder;
  late FerretRoute route;
  late MirrorRoutes routes;
  late MirrorViewer viewer;
  late DateTime now;
  late int decodersMade;
  late bool disposedInTest;

  StreamConfig config({int id = 1, Codec codec = .CODEC_H264}) => StreamConfig(
    configId: id,
    codec: codec,
    width: 1080,
    height: 2400,
    fps: 60,
    sps: [0x67],
    pps: [0x68],
  );

  Frame frame(int sequence, {bool keyframe = false, int configId = 1}) => Frame(
    configId: configId,
    sequence: Int64(sequence),
    ptsUs: Int64(sequence * 1000),
    keyframe: keyframe,
    data: [sequence],
  );

  Future<void> create({
    FakeDecoder? withDecoder,
    FutureOr<GeneratedMessage> Function(GeneratedMessage)? answer,
    List<MirrorCodec> codecs = const [.h264, .jpeg],
    Future<List<MirrorCodec>> Function()? findCodecs,
    List<MirrorRoute> extraRoutes = const [],
  }) async {
    host = await FakeHost.create();
    pixel = FakeSession(
      'pixel',
      answer: answer ?? (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [pixel];
    decoder = withDecoder ?? FakeDecoder();
    decodersMade = 0;
    disposedInTest = false;
    now = DateTime(2026, 11, 18, 21, 10);
    route = FerretRoute(
      host: host,
      featureId: MirroringFeature.featureId,
      clock: () => now,
    );
    routes = MirrorRoutes(
      ferret: route,
      settings: MirroringSettings(host.settings),
      receiverName: () => 'MacBook',
      routes: extraRoutes,
    );
    viewer = MirrorViewer(
      routes: routes,
      createDecoder: () {
        decodersMade++;
        return decoder;
      },
      codecs: codecs,
      findCodecs: findCodecs,
      settings: MirroringSettings(host.settings),
      clock: () => now,
    );
  }

  /// Request, consent on the phone, config and a first keyframe.
  Future<void> stream() async {
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();
    route.onFrame(pixel, frame(0, keyframe: true));
    await settle();
  }

  setUp(create);

  tearDown(() async {
    if (!disposedInTest) {
      await viewer.dispose();
    }
  });

  /// A viewer made under fake time has to be let go under it too.
  void disposeIn(FakeAsync async) {
    viewer.dispose();
    async.flushMicrotasks();
    disposedInTest = true;
  }

  test('request, consent, streaming: the phases in order', () async {
    await viewer.show('pixel');
    final request = pixel.requests.single as StartRequest;
    expect(request.version, 1);
    expect(request.codecs, [Codec.CODEC_H264, Codec.CODEC_JPEG]);
    expect(viewer.current?.phase, ViewPhase.waitingForPhone);
    expect(decodersMade, 0, reason: 'no decoder before the yes');

    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    expect(viewer.current?.phase, ViewPhase.starting);
    expect(viewer.current?.startedAt, now);

    route.onConfig(pixel, config());
    await settle();
    expect(decoder.configs.single.width, 1080);
    expect(decoder.configs.single.sps, [0x67]);
    expect(viewer.current?.config?.codec, MirrorCodec.h264);

    route.onFrame(pixel, frame(0, keyframe: true));
    await settle();
    expect(viewer.current?.phase, ViewPhase.streaming);
    expect(viewer.picture.value?.width, 1080);
    expect(decoder.frames.single.keyframe, isTrue);
  });

  for (final (reason, end) in [
    (DenyReason.DENY_REASON_DENIED, ViewEnd.denied),
    (DenyReason.DENY_REASON_TIMEOUT, ViewEnd.timedOut),
    (DenyReason.DENY_REASON_BUSY, ViewEnd.busy),
    (DenyReason.DENY_REASON_UNSUPPORTED, ViewEnd.unsupported),
    (DenyReason.DENY_REASON_TURNED_OFF, ViewEnd.turnedOff),
    (DenyReason.DENY_REASON_VERSION, ViewEnd.version),
    (DenyReason.DENY_REASON_NO_CODEC, ViewEnd.noCodec),
    (DenyReason.DENY_REASON_CANNOT_ASK, ViewEnd.cannotAsk),
    (DenyReason.DENY_REASON_FAILED, ViewEnd.failed),
  ]) {
    test('the phone saying ${reason.name} ends as ${end.name}', () async {
      await viewer.show('pixel');

      route.onDeny(pixel, StartDeny(reason: reason));
      await settle();

      expect(viewer.current?.phase, ViewPhase.ended);
      expect(viewer.current?.end, end);
      expect(viewer.lastEndFor('pixel'), end);
      expect(viewer.lastRecord, isNull, reason: 'nothing was shown');
      expect(decodersMade, 0);
    });
  }

  test('a phone that says no right away never waits', () async {
    await viewer.dispose();
    await create(
      answer: (_) => StartDeny(reason: .DENY_REASON_TURNED_OFF),
    );

    await viewer.show('pixel');

    expect(viewer.current?.end, ViewEnd.turnedOff);
  });

  test('a phone that doesn\'t answer, or isn\'t there, says so', () async {
    pixel.answer = null;
    await viewer.show('pixel');
    expect(viewer.current?.end, ViewEnd.noAnswer);

    await viewer.show('gone');
    expect(viewer.current?.end, ViewEnd.notConnected);
    expect(viewer.current?.deviceId, 'gone');
  });

  test('the phone stopping ends the picture with why', () async {
    await stream();
    now = now.add(const Duration(minutes: 12));

    route.onStop(pixel, Stop(reason: .STOP_REASON_STOPPED_ON_SOURCE));
    await settle();

    expect(viewer.current?.end, ViewEnd.stoppedOnPhone);
    expect(viewer.picture.value, isNull);
    expect(decoder.disposed, isTrue);
    expect(pixel.sentOf<Stop>(), isEmpty, reason: 'no echo');
    expect(viewer.lastRecord?.end, MirrorEnd.stoppedOnPhone);
    expect(viewer.lastRecord?.duration, const Duration(minutes: 12));
    expect(viewer.lastRecord?.role, MirrorRole.viewed);
  });

  test('the phone locking is told apart from Stop', () async {
    await stream();

    route.onStop(pixel, Stop(reason: .STOP_REASON_SYSTEM_ENDED));
    await settle();

    expect(viewer.current?.end, ViewEnd.systemEnded);
  });

  test('Stop on the computer tells the phone and records it', () async {
    await stream();

    await viewer.stop();

    expect(viewer.current?.end, ViewEnd.stoppedHere);
    expect(
      pixel.sentOf<Stop>().single.reason,
      StopReason.STOP_REASON_VIEWER_DONE,
    );
    expect(decoder.disposed, isTrue);
    final history = MirroringSettings(host.settings).history;
    expect(history.single.end, MirrorEnd.viewerDone);
    expect(history.single.deviceName, 'Pixel');

    route.onFrame(pixel, frame(5, keyframe: true));
    expect(decoder.frames, hasLength(1), reason: 'late frames are ignored');
  });

  test('giving up while the phone asks takes the question back', () async {
    await viewer.show('pixel');

    await viewer.stop();

    expect(
      pixel.sentOf<Stop>().single.reason,
      StopReason.STOP_REASON_VIEWER_DONE,
    );
    expect(viewer.lastRecord, isNull);

    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    expect(viewer.current?.phase, ViewPhase.ended, reason: 'a late yes');
    expect(decodersMade, 0);
  });

  group('a dropped connection', () {
    test('keeps the last picture and says it is reconnecting', () async {
      await stream();
      host.setSessions([]);

      route.onSessionClosed('pixel');
      await settle();

      expect(viewer.current?.phase, ViewPhase.reconnecting);
      expect(viewer.current?.lost, isFalse);
      expect(viewer.current?.isLive, isTrue);
      expect(viewer.picture.value, isNotNull);
      expect(viewer.control, isNull);
      expect(decoder.disposed, isFalse);
      expect(viewer.lastRecord, isNull, reason: 'it is not over');
    });

    test('the phone coming back in time goes on with the same picture and '
        'no new prompt', () async {
      await routes.dispose();
      await viewer.dispose();
      await create(answer: (_) => StartPending());
      routes.start();
      await stream();
      host.setSessions([]);
      route.onSessionClosed('pixel');
      await settle();

      host.setSessions([pixel]);
      await settle();
      expect(pixel.requests, hasLength(2), reason: 'asked again by itself');
      expect(viewer.current?.phase, ViewPhase.reconnecting);

      route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      route.onConfig(pixel, config(id: 2));
      await settle();
      route.onFrame(pixel, frame(1, keyframe: true, configId: 2));
      await settle();

      expect(viewer.current?.phase, ViewPhase.streaming);
      expect(viewer.current?.startedAt, now, reason: 'one session, not two');
      expect(decodersMade, 1);
      expect(decoder.configs, hasLength(2));
    });

    test('after 20 seconds the picture goes and it says the phone is '
        'lost, but keeps waiting for it', () {
      fakeAsync((async) {
        create();
        async.flushMicrotasks();
        routes.start();
        stream();
        async.flushMicrotasks();
        host.setSessions([]);
        route.onSessionClosed('pixel');
        async.flushMicrotasks();

        async.elapse(const Duration(seconds: 21));

        expect(viewer.current?.phase, ViewPhase.reconnecting);
        expect(viewer.current?.lost, isTrue);
        expect(viewer.picture.value, isNull);
        expect(decoder.disposed, isTrue);

        host.setSessions([pixel]);
        async.flushMicrotasks();
        expect(pixel.requests, hasLength(2));
        expect(
          viewer.current?.phase,
          ViewPhase.waitingForPhone,
          reason: 'the phone let go of its capture, so its owner is asked',
        );
        expect(viewer.current?.lost, isFalse);
        disposeIn(async);
      });
    });

    test('a JPEG retry while reconnecting cancels the reconnect\'s wait, so '
        'it can\'t cut a later reconnect short', () {
      fakeAsync((async) {
        create();
        async.flushMicrotasks();
        routes.start();
        stream();
        async.flushMicrotasks();

        // The phone drops; its last frames exhaust every decoder here.
        host.setSessions([]);
        route.onSessionClosed('pixel');
        async.flushMicrotasks();
        expect(viewer.current?.phase, ViewPhase.reconnecting);
        host.sessions = [pixel];
        decoder.giveUp();
        async.flushMicrotasks();
        expect((pixel.requests.last as StartRequest).codecs, [
          Codec.CODEC_JPEG,
        ]);

        route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_JPEG));
        route.onConfig(pixel, config(codec: .CODEC_JPEG));
        async.flushMicrotasks();
        route.onFrame(pixel, frame(0, keyframe: true));
        async.flushMicrotasks();
        expect(viewer.current?.phase, ViewPhase.streaming);

        // It drops again 5 seconds later: its own 20 seconds count, not
        // what was left of the first.
        async.elapse(const Duration(seconds: 5));
        host.setSessions([]);
        route.onSessionClosed('pixel');
        async.flushMicrotasks();
        async.elapse(const Duration(seconds: 16));

        expect(viewer.current?.phase, ViewPhase.reconnecting);
        expect(viewer.current?.lost, isFalse);
        expect(viewer.picture.value, isNotNull);
        disposeIn(async);
      });
    });

    test('it asks again once: a phone that drops before any picture ends '
        'it for good', () async {
      routes.start();
      await stream();
      host.setSessions([]);
      route.onSessionClosed('pixel');
      await settle();
      host.setSessions([pixel]);
      await settle();
      expect(pixel.requests, hasLength(2));

      host.setSessions([]);
      route.onSessionClosed('pixel');
      await settle();

      expect(viewer.current?.phase, ViewPhase.ended);
      expect(viewer.current?.end, ViewEnd.lostConnection);
      expect(viewer.lastRecord?.end, MirrorEnd.lostConnection);

      host.setSessions([pixel]);
      await settle();
      expect(pixel.requests, hasLength(2), reason: 'not a third time');
    });

    test('Stop while it reconnects ends it here', () async {
      await stream();
      host.setSessions([]);
      route.onSessionClosed('pixel');
      await settle();

      await viewer.stop();

      expect(viewer.current?.end, ViewEnd.stoppedHere);
      expect(viewer.lastRecord?.end, MirrorEnd.viewerDone);
      expect(decoder.disposed, isTrue);
    });

    test('a connection lost before any picture just ends it', () async {
      await viewer.show('pixel');
      host.setSessions([]);

      route.onSessionClosed('pixel');
      await settle();

      expect(viewer.current?.end, ViewEnd.lostConnection);
    });
  });

  test('nobody answering on the phone, or no picture after the yes, times '
      'out', () {
    fakeAsync((async) {
      create();
      async.flushMicrotasks();
      viewer.show('pixel');
      async.flushMicrotasks();

      async.elapse(const Duration(seconds: 66));
      expect(viewer.current?.end, ViewEnd.timedOut);
      expect(pixel.sentOf<Stop>(), hasLength(1));

      viewer.show('pixel');
      async.flushMicrotasks();
      route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      async.elapse(const Duration(seconds: 11));
      expect(viewer.current?.end, ViewEnd.noAnswer);
      disposeIn(async);
    });
  });

  test('frames wait while the decoder is set up, then play in order', () async {
    final gate = Completer<void>();
    decoder.configureGate = gate;
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());

    route
      ..onFrame(pixel, frame(0, keyframe: true))
      ..onFrame(pixel, frame(1));
    expect(decoder.frames, isEmpty);

    gate.complete();
    await settle();
    expect(decoder.frames.map((frame) => frame.ptsUs), [0, 1000]);
  });

  test('frames of another config, and before a keyframe, are '
      'dropped', () async {
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    route
      ..onFrame(pixel, frame(0))
      ..onFrame(pixel, frame(1, keyframe: true, configId: 9))
      ..onFrame(pixel, frame(2, keyframe: true))
      ..onFrame(pixel, frame(3));

    expect(decoder.frames.map((frame) => frame.ptsUs), [2000, 3000]);
  });

  test('a decoding error asks for a keyframe and skips to it', () async {
    await stream();

    decoder.fail();
    route.onFrame(pixel, frame(1));
    await settle();
    expect(pixel.sentOf<KeyframeRequest>(), hasLength(1));
    expect(decoder.frames, hasLength(1));

    decoder.fail();
    await settle();
    expect(pixel.sentOf<KeyframeRequest>(), hasLength(1), reason: 'not twice');

    route.onFrame(pixel, frame(2, keyframe: true));
    expect(decoder.frames, hasLength(2));
  });

  test('while Ferret is locked, a phone\'s screen goes on undecoded, and '
      'picks up from a keyframe once unlocked', () async {
    await stream();
    final asked = pixel.sentOf<KeyframeRequest>().length;

    viewer.setLocked(true);
    route
      ..onFrame(pixel, frame(1))
      ..onFrame(pixel, frame(2));
    await settle();
    expect(decoder.frames, hasLength(1));
    expect(viewer.current?.isLive, isTrue);

    viewer.setLocked(false);
    await settle();
    expect(pixel.sentOf<KeyframeRequest>(), hasLength(asked + 1));
    route.onFrame(pixel, frame(3, keyframe: true));
    await settle();
    expect(decoder.frames, hasLength(2));
  });

  test('a decoder that falls behind drops to the next keyframe', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(autoShow: false));
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    route.onFrame(pixel, frame(0, keyframe: true));
    for (var sequence = 1; sequence <= 20; sequence++) {
      route.onFrame(pixel, frame(sequence));
    }

    await settle();
    expect(decoder.frames, hasLength(12));
    expect(pixel.sentOf<KeyframeRequest>(), hasLength(1));
  });

  test('a decoder that keeps up by itself gets every frame, before its '
      'first picture and after', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(autoShow: false, keepsUp: true));
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    route.onFrame(pixel, frame(0, keyframe: true));
    for (var sequence = 1; sequence <= 20; sequence++) {
      route.onFrame(pixel, frame(sequence));
    }

    await settle();
    expect(decoder.frames, hasLength(21));

    // Its first picture comes long after: what it still holds isn't held
    // against it.
    decoder.show(decoder.frames.first);
    for (var sequence = 21; sequence <= 40; sequence++) {
      route.onFrame(pixel, frame(sequence));
    }

    await settle();
    expect(decoder.frames, hasLength(41));
    expect(pixel.sentOf<KeyframeRequest>(), isEmpty);
  });

  test('H.264 that failed for one phone\'s screen is still offered to its '
      'camera and to other phones', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(failH264: true));
    pixel = FakeSession(
      'pixel',
      flags: const [MirroringFeature.shareFlag, MirroringFeature.cameraFlag],
      answer: (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [pixel];
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    await viewer.stop();

    await viewer.showCamera('pixel');
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_H264]);
    await viewer.stop();

    final tablet = FakeSession(
      'tablet',
      answer: (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [pixel, tablet];
    await viewer.show('tablet');
    expect((tablet.requests.single as StartRequest).codecs, [
      Codec.CODEC_H264,
      Codec.CODEC_JPEG,
    ]);
  });

  test('H.264 that failed over Wi-Fi is still offered to the same phone\'s '
      'cable', () async {
    await viewer.dispose();
    final cable = FakeRoute('adb');
    await create(
      withDecoder: FakeDecoder(failH264: true),
      extraRoutes: [cable],
    );
    await host.settings.set(MirroringSettings.lookForCableKey, true);
    routes.start();
    await settle();
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    await viewer.stop();

    await viewer.startTarget(
      cable.target('R58', 'Pixel', ferretDeviceId: 'pixel'),
    );
    expect(cable.options.last.codecs, [MirrorCodec.h264, MirrorCodec.jpeg]);
  });

  test('a stream every decoder here broke on after its first picture is '
      'asked for again as JPEG, not left frozen', () async {
    await stream();
    expect(viewer.current?.phase, ViewPhase.streaming);

    decoder.giveUp();
    await settle();

    expect(pixel.requests, hasLength(2));
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    expect(pixel.sentOf<KeyframeRequest>(), isEmpty);
  });

  test(
    'a camera every decoder here broke on ends, rather than freeze',
    () async {
      await viewer.dispose();
      await create();
      pixel = FakeSession(
        'pixel',
        flags: const [MirroringFeature.shareFlag, MirroringFeature.cameraFlag],
        answer: (_) => StartPending(timeoutSeconds: 60),
      );
      host.sessions = [pixel];
      await viewer.showCamera('pixel');
      route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      route.onConfig(pixel, config());
      await settle();
      route.onFrame(pixel, frame(0, keyframe: true));
      await settle();

      decoder.giveUp();
      await settle();

      expect(viewer.current?.end, ViewEnd.decoderFailed);
      expect(pixel.requests, hasLength(1));
    },
  );

  test('after a JPEG-only retry, H.264 from the phone isn\'t played', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(failH264: true));
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    final tried = decoder.configs.length;

    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    expect(viewer.current?.end, ViewEnd.failed);
    expect(decoder.configs, hasLength(tried));
  });

  test('an ending closes its own picture, not one shown while it '
      'cleaned up', () async {
    await viewer.dispose();
    await create();
    pixel = FakeSession(
      'pixel',
      flags: const [MirroringFeature.shareFlag, MirroringFeature.cameraFlag],
      answer: (_) => StartPending(timeoutSeconds: 60),
    );
    final tablet = FakeSession(
      'tablet',
      answer: (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [pixel, tablet];
    await viewer.showCamera('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();
    route.onFrame(pixel, frame(0, keyframe: true));
    await settle();

    // The camera's decoders all break; telling the phone to stop takes a
    // while, and meanwhile another phone's screen shows.
    final gate = pixel.sendGate = Completer<void>();
    decoder.giveUp();
    await settle();
    expect(viewer.current?.end, ViewEnd.decoderFailed);

    await viewer.show('tablet');
    route.onAccept(tablet, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(tablet, config());
    await settle();
    route.onFrame(tablet, frame(0, keyframe: true));
    await settle();
    expect(viewer.current?.phase, ViewPhase.streaming);

    gate.complete();
    await settle();
    expect(viewer.current?.phase, ViewPhase.streaming);
    expect(viewer.picture.value, isNotNull);
  });

  test(
    'screens asking at once share one lookup of what decodes here',
    () async {
      await viewer.dispose();
      var asked = 0;
      final found = Completer<List<MirrorCodec>>();
      await create(
        codecs: const [.jpeg],
        findCodecs: () {
          asked++;
          return found.future;
        },
      );

      final first = viewer.show('pixel');
      final second = viewer.show('pixel');
      found.complete(const [.h264, .jpeg]);
      await Future.wait([first, second]);
      expect(asked, 1);
    },
  );

  test('a rotation reconfigures the decoder', () async {
    await stream();

    route.onConfig(
      pixel,
      StreamConfig(configId: 2, codec: .CODEC_H264, width: 2400, height: 1080),
    );
    await settle();
    route
      ..onFrame(pixel, frame(1))
      ..onFrame(pixel, frame(2, keyframe: true, configId: 2));
    await settle();

    expect(decoder.configs.last.width, 2400);
    expect(decoder.frames.last.ptsUs, 2000);
    expect(viewer.current?.config?.width, 2400);
    expect(viewer.picture.value?.width, 2400);
  });

  test('a computer without any decoder says what to install', () async {
    await viewer.dispose();
    await create(
      withDecoder: FakeDecoder(
        missing: const DecoderMissing(package: 'gstreamer1.0-libav'),
      ),
    );
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));

    route.onConfig(pixel, config());
    await settle();

    expect(viewer.current?.end, ViewEnd.decoderMissing);
    expect(viewer.current?.setupDetail, 'gstreamer1.0-libav');
    expect(
      pixel.sentOf<Stop>().single.reason,
      StopReason.STOP_REASON_VIEWER_DONE,
    );
  });

  test('a stream this computer can\'t decode ends with that, and stops the '
      'phone', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(failConfigure: true));
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    // H.264 gets one more go as JPEG pictures, which don't play either.
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_JPEG));
    route.onConfig(pixel, config(codec: .CODEC_JPEG));
    await settle();

    expect(viewer.current?.end, ViewEnd.decoderFailed);
    expect(
      pixel.sentOf<Stop>().last.reason,
      StopReason.STOP_REASON_VIEWER_DONE,
    );
  });

  test('H.264 that doesn\'t play here is asked for again as JPEG pictures, '
      'and not offered again', () async {
    await viewer.dispose();
    await create(withDecoder: FakeDecoder(failH264: true));
    await viewer.show('pixel');
    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
    route.onConfig(pixel, config());
    await settle();

    expect(pixel.requests, hasLength(2));
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
    expect(viewer.current?.end, isNull);

    route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_JPEG));
    route.onConfig(pixel, config(codec: .CODEC_JPEG));
    await settle();
    route.onFrame(pixel, frame(0, keyframe: true));
    await settle();
    expect(viewer.current?.phase, ViewPhase.streaming);

    await viewer.stop();
    await viewer.show('pixel');
    expect((pixel.requests.last as StartRequest).codecs, [Codec.CODEC_JPEG]);
  });

  test('H.264 that never shows a picture is asked for again as JPEG', () {
    fakeAsync((async) {
      viewer.dispose();
      async.flushMicrotasks();
      create(withDecoder: FakeDecoder(autoShow: false));
      async.flushMicrotasks();
      viewer.show('pixel');
      async.flushMicrotasks();
      route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      route.onConfig(pixel, config());
      async.flushMicrotasks();
      route.onFrame(pixel, frame(0, keyframe: true));
      async.flushMicrotasks();

      async.elapse(viewer.firstPictureTimeout + const Duration(seconds: 1));
      expect((pixel.requests.last as StartRequest).codecs, [
        Codec.CODEC_JPEG,
      ]);
      expect(viewer.current?.end, isNull);
      disposeIn(async);
    });
  });

  test('a decoder installed while Ferret runs is offered from the next '
      'screen on, and then no longer looked for', () async {
    await viewer.dispose();
    var asked = 0;
    var found = const <MirrorCodec>[.jpeg];
    await create(
      codecs: const [.jpeg],
      findCodecs: () async {
        asked++;
        return found;
      },
    );

    await viewer.show('pixel');
    expect((pixel.requests.single as StartRequest).codecs, [Codec.CODEC_JPEG]);
    await viewer.stop();

    found = const [.h264, .jpeg];
    await viewer.show('pixel');
    expect((pixel.requests.last as StartRequest).codecs, [
      Codec.CODEC_H264,
      Codec.CODEC_JPEG,
    ]);
    await viewer.stop();

    await viewer.show('pixel');
    expect(asked, 2);
  });

  test('the screen going off and on is shown', () async {
    await stream();

    route.onSourceState(pixel, SourceState(screenOff: true));
    expect(viewer.current?.screenOff, isTrue);

    route.onSourceState(pixel, SourceState());
    expect(viewer.current?.screenOff, isFalse);
  });

  test('frames from a phone nobody watches are answered with Stop, once a '
      'second', () async {
    route
      ..onFrame(pixel, frame(0, keyframe: true))
      ..onFrame(pixel, frame(1));
    await settle();

    expect(
      pixel.sentOf<Stop>().single.reason,
      StopReason.STOP_REASON_NOT_MIRRORING,
    );
  });

  test('every second: frames shown, drops counted from gaps, stats sent, '
      'latency from the echo', () {
    fakeAsync((async) {
      create();
      async.flushMicrotasks();
      final ticks = <ViewStats?>[];
      viewer.statsChanges.listen((_) => ticks.add(viewer.current?.stats));
      viewer.show('pixel');
      async.flushMicrotasks();
      route.onAccept(pixel, StartAccept(version: 1, codec: .CODEC_H264));
      route.onConfig(pixel, config());
      async.flushMicrotasks();

      route
        ..onFrame(pixel, frame(0, keyframe: true))
        ..onFrame(pixel, frame(1))
        ..onFrame(pixel, frame(5, keyframe: true));
      async.elapse(const Duration(seconds: 1));

      final sent = pixel.sentOf<Stats>().single;
      expect(sent.fps, 3);
      expect(sent.droppedFrames, 3);
      expect(sent.sentAtMs.toInt(), now.millisecondsSinceEpoch);
      async.flushMicrotasks();
      expect(ticks.last?.fps, 3);

      now = now.add(const Duration(milliseconds: 40));
      route.onStats(
        pixel,
        Stats(echoSentAtMs: sent.sentAtMs, bitrateKbps: 5200),
      );
      expect(viewer.current?.stats.latencyMs, 20);
      expect(viewer.current?.stats.bitrateKbps, 5200);
      async.flushMicrotasks();
      expect(ticks, hasLength(2));
      disposeIn(async);
    });
  });

  test('starting again with the same phone keeps the session; another '
      'phone replaces it', () async {
    final tablet = FakeSession(
      'tablet',
      name: 'Tablet',
      answer: (_) => StartPending(timeoutSeconds: 60),
    );
    host.sessions = [pixel, tablet];
    await stream();

    await viewer.show('pixel');
    expect(pixel.requests, hasLength(1));
    expect(viewer.current?.phase, ViewPhase.streaming);

    await viewer.show('tablet');
    expect(pixel.sentOf<Stop>(), hasLength(1));
    expect(viewer.current?.deviceName, 'Tablet');
    expect(viewer.current?.phase, ViewPhase.waitingForPhone);
  });

  test('an attempt that is over can be dismissed; a live one can\'t', () async {
    await viewer.show('pixel');
    viewer.dismiss();
    expect(viewer.current, isNotNull);

    route.onDeny(pixel, StartDeny(reason: .DENY_REASON_DENIED));
    await settle();
    viewer.dismiss();
    expect(viewer.current, isNull);
    expect(viewer.lastEndFor('pixel'), ViewEnd.denied);
  });
}
