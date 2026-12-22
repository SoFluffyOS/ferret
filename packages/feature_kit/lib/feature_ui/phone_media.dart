import 'package:flutter/foundation.dart';

/// What a player on a paired phone can be asked to do.
enum PhoneMediaCommand { play, pause, next, previous, seek }

/// What a paired phone plays, as the feature that follows media shares it
/// with others, such as a desktop of the phone's apps.
@immutable
class PhoneNowPlaying {
  const PhoneNowPlaying({
    required this.deviceId,
    required this.playerId,
    required this.appPackage,
    required this.appName,
    required this.title,
    required this.artist,
    required this.playing,
    this.artwork,
    this.position,
    this.positionAt,
    this.duration,
    this.commands = const {},
  });

  final String deviceId;

  /// The phone's own id for the player.
  final String playerId;

  /// The app that plays it, such as "com.spotify.music".
  final String appPackage;
  final String appName;
  final String title;
  final String artist;
  final bool playing;

  /// A small JPEG or PNG of the cover.
  final Uint8List? artwork;

  /// Where it was at [positionAt], on this device's clock.
  final Duration? position;
  final DateTime? positionAt;

  /// Null when unknown, such as for a live stream.
  final Duration? duration;
  final Set<PhoneMediaCommand> commands;
}

/// The phones' media players. Set by the feature that follows media; null
/// where none does. Notifies its listeners on any change.
abstract interface class PhoneMedia implements Listenable {
  /// What [deviceId] plays, or played last, while it's connected. Null when
  /// nothing does.
  PhoneNowPlaying? nowPlaying(String deviceId);

  /// Asks the player [item] names to run [command]; [position] is where a
  /// seek goes.
  Future<void> send(
    PhoneNowPlaying item,
    PhoneMediaCommand command, {
    Duration position = Duration.zero,
  });
}
