import 'dart:async';
import 'dart:typed_data';

import 'package:feature_kit/feature_kit.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:media/media.dart';
import 'package:protocol/media.dart';

RemotePlayer _remote(
  String id, {
  String deviceId = 'pixel',
  String title = 'Song',
  bool playing = true,
  int lastActiveAtMs = 0,
  int durationMs = 200000,
  bool connected = true,
  List<MediaAction> actions = const [
    .MEDIA_ACTION_PLAY,
    .MEDIA_ACTION_PAUSE,
    .MEDIA_ACTION_NEXT,
    .MEDIA_ACTION_PREVIOUS,
    .MEDIA_ACTION_SEEK,
  ],
}) => RemotePlayer(
  deviceId: deviceId,
  deviceName: 'Pixel',
  player: MediaPlayer(
    playerId: id,
    appId: 'com.spotify.music',
    appName: 'Spotify',
    title: title,
    artist: 'Artist',
    status: switch (playing) {
      true => .MEDIA_PLAYBACK_STATUS_PLAYING,
      false => .MEDIA_PLAYBACK_STATUS_PAUSED,
    },
    durationMs: Int64(durationMs),
    positionMs: Int64(30000),
    actions: actions,
  ),
  positionAtMs: 5000,
  lastActiveAtMs: lastActiveAtMs,
  artwork: Uint8List.fromList([1, 2, 3]),
  isConnected: connected,
);

void main() {
  late List<RemotePlayer> players;
  late StreamController<void> changes;
  late List<(PlayerKey, MediaAction, int)> sent;
  late SharedPhoneMedia media;

  setUp(() {
    players = [];
    changes = StreamController<void>.broadcast(sync: true);
    sent = [];
    media = SharedPhoneMedia(
      players: () => players,
      changes: changes.stream,
      command: (key, action, {positionMs = 0}) async {
        sent.add((key, action, positionMs));
        return .ok;
      },
    );
  });

  tearDown(() async {
    media.dispose();
    await changes.close();
  });

  test('shows what the phone plays, with what it can do', () {
    players = [_remote('spotify')];

    final playing = media.nowPlaying('pixel');

    expect(playing?.title, 'Song');
    expect(playing?.artist, 'Artist');
    expect(playing?.appName, 'Spotify');
    expect(playing?.appPackage, 'com.spotify.music');
    expect(playing?.playing, isTrue);
    expect(playing?.artwork, [1, 2, 3]);
    expect(playing?.position, const Duration(seconds: 30));
    expect(playing?.positionAt, DateTime.fromMillisecondsSinceEpoch(5000));
    expect(playing?.duration, const Duration(seconds: 200));
    expect(playing?.commands, PhoneMediaCommand.values.toSet());
  });

  test('only that phone, connected, with something to show', () {
    players = [
      _remote('other', deviceId: 'tablet'),
      _remote('gone', connected: false),
      _remote('empty', title: ''),
    ];

    expect(media.nowPlaying('pixel'), isNull);
  });

  test('picks the playing player, and a live stream has no seek', () {
    players = [
      _remote('paused', playing: false, lastActiveAtMs: 900),
      _remote('radio', lastActiveAtMs: 100, durationMs: 0),
    ];

    final playing = media.nowPlaying('pixel');

    expect(playing?.playerId, 'radio');
    expect(playing?.duration, isNull);
    expect(playing?.commands, isNot(contains(PhoneMediaCommand.seek)));
  });

  test('commands reach the player, a toggle where it only toggles', () async {
    players = [
      _remote('spotify'),
      _remote(
        'podcast',
        playing: false,
        lastActiveAtMs: 1,
        actions: const [.MEDIA_ACTION_TOGGLE],
      ),
    ];
    final spotify = media.nowPlaying('pixel');
    if (spotify == null) {
      fail('Nothing plays');
    }

    await media.send(spotify, .pause);
    await media.send(spotify, .seek, position: const Duration(seconds: 90));
    await media.send(
      const PhoneNowPlaying(
        deviceId: 'pixel',
        playerId: 'podcast',
        appPackage: 'fm.podcast',
        appName: 'Podcast',
        title: 'Episode',
        artist: '',
        playing: false,
      ),
      .play,
    );

    expect(sent, [
      (const PlayerKey('pixel', 'spotify'), MediaAction.MEDIA_ACTION_PAUSE, 0),
      (
        const PlayerKey('pixel', 'spotify'),
        MediaAction.MEDIA_ACTION_SEEK,
        90000,
      ),
      (const PlayerKey('pixel', 'podcast'), MediaAction.MEDIA_ACTION_TOGGLE, 0),
    ]);
  });

  test('tells its listeners when the players change', () {
    var told = 0;
    media.addListener(() => told++);

    changes.add(null);

    expect(told, 1);
  });
}
