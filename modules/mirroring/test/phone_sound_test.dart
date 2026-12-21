import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/services/services.dart';

import 'helpers/fakes.dart';

const _phone = MirrorTarget(routeId: 'adb', id: 'serial', name: 'Pixel');

class _SoundRoute implements SoundRoute {
  final List<FakeFeed> feeds = [];

  /// What happened, in order: pauses, and runs stopped.
  final List<String> log = [];
  bool pauses = true;

  @override
  Future<bool> pausePlayback(MirrorTarget target) async {
    // Whether the sound still came here as the phone was paused.
    log.add('pause while ${playing.isEmpty ? 'stopped' : 'playing'}');
    return pauses;
  }

  /// The runs still going.
  List<FakeFeed> get playing => [
    for (final feed in feeds)
      if (feed.stops == 0) feed,
  ];

  @override
  Future<MirrorFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  ) async {
    final feed = FakeFeed(target);
    feeds.add(feed);
    return feed;
  }
}

void main() {
  late _SoundRoute route;
  late FakeAudioSink sink;
  late MirroringSettings settings;
  late PhoneSounds sounds;
  SoundReach? reach;

  setUp(() {
    route = _SoundRoute();
    sink = FakeAudioSink();
    settings = MirroringSettings(MemorySettingsStore({}));
    reach = (route: route, target: _phone);
    sounds = PhoneSounds(
      reachFor: (deviceId) => switch (deviceId) {
        'pixel' => reach,
        _ => null,
      },
      settings: settings,
      createSink: () => sink,
      codecs: const [.opus],
    );
  });

  tearDown(() => sounds.dispose());

  final packet = MirrorAudioPacket(data: Uint8List(3), ptsUs: 0);

  test('one run for everything that shows the phone, until the last lets '
      'go', () async {
    await settings.setSoundVolume(.4);
    final desktop = sounds.hold('pixel');
    final screen = sounds.hold('pixel');
    await pumpEventQueue();
    expect(route.playing, hasLength(1), reason: 'never twice');
    expect(screen.state, ViewSound.starting);

    final feed = route.feeds.single
      ..emit(const FeedAudioConfigured(MirrorAudioConfig(codec: .opus)));
    await pumpEventQueue();
    feed.emit(FeedAudio(packet));
    expect(screen.state, ViewSound.playing);
    expect(sink.volume, .4);

    desktop.release();
    await pumpEventQueue();
    expect(route.playing, hasLength(1));
    screen.release();
    await pumpEventQueue();
    expect(route.playing, isEmpty, reason: 'the phone plays it again');
    expect(sink.disposed, isTrue);
  });

  test(
    'pictures that bring their own sound keep the run from starting',
    () async {
      final desktop = sounds.hold('pixel');
      await pumpEventQueue();
      expect(route.playing, hasLength(1));

      final screen = sounds.hold('pixel', carried: true);
      await pumpEventQueue();
      expect(route.playing, isEmpty);

      screen.release();
      await pumpEventQueue();
      expect(route.playing, hasLength(1));
      desktop.release();
    },
  );

  test('follows Sound\'s setting, and waits for a cable', () async {
    await settings.setSound(false);
    final hold = sounds.hold('pixel');
    await pumpEventQueue();
    expect(route.feeds, isEmpty);
    expect(hold.state, ViewSound.off);

    reach = null;
    await settings.setSound(true);
    sounds.sync();
    await pumpEventQueue();
    expect(route.feeds, isEmpty, reason: 'no cable yet');

    reach = (route: route, target: _phone);
    sounds.sync();
    await pumpEventQueue();
    expect(route.playing, hasLength(1));

    route.feeds.single.emit(const FeedEnded(.lostConnection));
    await pumpEventQueue();
    sounds.sync();
    await pumpEventQueue();
    expect(route.feeds, hasLength(2), reason: 'back with the cable');
    expect(route.feeds.last.stops, 0);
    hold.release();
  });

  test('a phone that can\'t send its sound says why, and isn\'t asked '
      'again while it shows', () async {
    final hold = sounds.hold('pixel');
    await pumpEventQueue();
    route.feeds.single
      ..emit(const FeedAudioUnavailable(.unsupported))
      ..emit(const FeedEnded(.stoppedHere));
    await pumpEventQueue();
    expect(hold.state, ViewSound.unsupported);

    sounds.sync();
    await pumpEventQueue();
    expect(route.feeds, hasLength(1));
    hold.release();
  });

  /// A run that plays here, held by [hold].
  Future<FakeFeed> playing(PhoneSoundHold hold) async {
    await pumpEventQueue();
    final feed = route.feeds.last
      ..emit(const FeedAudioConfigured(MirrorAudioConfig(codec: .opus)));
    await pumpEventQueue();
    expect(hold.state, ViewSound.playing);
    return feed;
  }

  test('when nothing of the phone shows any more, its music pauses before '
      'the sound stops coming, so its speaker stays quiet', () async {
    final hold = sounds.hold('pixel');
    final feed = await playing(hold);

    hold.release();
    await pumpEventQueue();

    expect(route.log, ['pause while playing']);
    expect(feed.stops, 1);
  });

  test('sent back to the phone on purpose, it goes on playing there', () async {
    final hold = sounds.hold('pixel');
    await playing(hold);

    await settings.setSound(false);
    sounds.sync();
    await pumpEventQueue();

    expect(route.log, isEmpty);
    hold.release();
  });

  test('a cable pulled while it played pauses it', () async {
    final hold = sounds.hold('pixel');
    final feed = await playing(hold);

    feed.emit(const FeedEnded(.lostConnection));
    await pumpEventQueue();

    expect(route.log, hasLength(1));
    hold.release();
  });
}
