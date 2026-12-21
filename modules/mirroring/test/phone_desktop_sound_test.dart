import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/models/models.dart';
import 'package:mirroring/view_models/view_models.dart';

import 'helpers/fakes.dart';

const _phone = MirrorTarget(routeId: 'adb', id: 'serial', name: 'Pixel');

class _SoundRoute implements SoundRoute {
  final List<FakeFeed> feeds = [];
  final List<List<MirrorAudioCodec>> asked = [];

  @override
  Future<MirrorFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  ) async {
    asked.add(codecs);
    final feed = FakeFeed(target);
    feeds.add(feed);
    return feed;
  }
}

void main() {
  late _SoundRoute route;
  late FakeAudioSink sink;
  late MirroringSettings settings;
  SoundReach? reach;

  setUp(() {
    route = _SoundRoute();
    sink = FakeAudioSink();
    settings = MirroringSettings(MemorySettingsStore({}));
    reach = (route: route, target: _phone);
  });

  PhoneDesktopSound soundOf({List<MirrorAudioCodec> codecs = const [.opus]}) {
    final sound = PhoneDesktopSound(
      reach: () => reach,
      settings: settings,
      createSink: () => sink,
      codecs: codecs,
    );
    addTearDown(sound.dispose);
    return sound;
  }

  final packet = MirrorAudioPacket(data: Uint8List(3), ptsUs: 0);

  test('plays the phone\'s sound here at the chosen volume, and stops it '
      'when the desktop closes', () async {
    await settings.setSoundVolume(.4);
    final sound = soundOf();

    await sound.ensure();
    await sound.ensure();
    expect(route.feeds, hasLength(1), reason: 'one run at a time');
    expect(route.asked.single, [MirrorAudioCodec.opus]);
    final feed = route.feeds.single;
    feed.emit(const FeedAudioConfigured(MirrorAudioConfig(codec: .opus)));
    await pumpEventQueue();
    feed.emit(FeedAudio(packet));
    await pumpEventQueue();
    expect(sink.configs, hasLength(1));
    expect(sink.volume, .4);
    expect(sound.isOn, isTrue);

    await sound.dispose();
    expect(feed.stops, 1, reason: 'the phone plays its sound again');
    expect(sink.disposed, isTrue);
  });

  test(
    'waits for a cable, and comes back with one after it came out',
    () async {
      reach = null;
      final sound = soundOf();
      await sound.ensure();
      expect(route.feeds, isEmpty);

      reach = (route: route, target: _phone);
      await sound.ensure();
      route.feeds.single.emit(const FeedEnded(.lostConnection));
      await pumpEventQueue();
      expect(sound.isOn, isFalse);

      await sound.ensure();
      expect(route.feeds, hasLength(2));
    },
  );

  test(
    'a phone that can\'t send its sound keeps it, and is not asked again',
    () async {
      final sound = soundOf();
      await sound.ensure();
      route.feeds.single
        ..emit(const FeedAudioUnavailable(.unsupported))
        ..emit(const FeedEnded(.stoppedHere));
      await pumpEventQueue();

      await sound.ensure();
      expect(route.feeds, hasLength(1));
    },
  );

  test(
    'stays on the phone with Play sound here off, or nothing to play it',
    () async {
      await settings.setSound(false);
      await soundOf().ensure();
      await settings.setSound(true);
      await soundOf(codecs: const []).ensure();

      expect(route.feeds, isEmpty);
    },
  );
}
