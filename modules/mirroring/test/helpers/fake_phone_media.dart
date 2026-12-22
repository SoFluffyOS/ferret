import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';

/// What the phones play, set by the test: the commands sent are
/// remembered.
class FakePhoneMedia extends ChangeNotifier implements PhoneMedia {
  final Map<String, PhoneNowPlaying> playing = {};
  final List<(String, PhoneMediaCommand, Duration)> sent = [];

  void play(PhoneNowPlaying item) {
    playing[item.deviceId] = item;
    notifyListeners();
  }

  void stop(String deviceId) {
    playing.remove(deviceId);
    notifyListeners();
  }

  @override
  PhoneNowPlaying? nowPlaying(String deviceId) => playing[deviceId];

  @override
  Future<void> send(
    PhoneNowPlaying item,
    PhoneMediaCommand command, {
    Duration position = Duration.zero,
  }) async => sent.add((item.playerId, command, position));
}

PhoneNowPlaying song({
  String deviceId = 'ABC123',
  String appPackage = 'com.spotify.music',
  String artist = 'Artist',
  Set<PhoneMediaCommand> commands = const {
    PhoneMediaCommand.play,
    PhoneMediaCommand.pause,
    PhoneMediaCommand.next,
  },
}) => PhoneNowPlaying(
  deviceId: deviceId,
  playerId: 'spotify',
  appPackage: appPackage,
  appName: 'Spotify',
  title: 'Song',
  artist: artist,
  playing: true,
  position: const Duration(seconds: 30),
  positionAt: DateTime(2026, 12, 19, 9),
  duration: const Duration(minutes: 3),
  commands: commands,
);
