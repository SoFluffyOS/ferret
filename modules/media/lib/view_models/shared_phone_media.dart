import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:media/feature/feature.dart';
import 'package:media/models/models.dart';
import 'package:media/services/services.dart';
import 'package:protocol/media.dart';

/// Sends [action] to the player [key] names; [positionMs] is where a seek
/// goes.
typedef SeekingPlayerCommand = Future<CommandOutcome> Function(
  PlayerKey key,
  MediaAction action, {
  int positionMs,
});

/// What the phones play, as other features see it, such as a desktop of a
/// phone's apps. Follows the same player Now Playing would pick for that
/// phone, and keeps to the person's choice to hide other devices' media.
class SharedPhoneMedia extends ChangeNotifier implements PhoneMedia {
  SharedPhoneMedia({
    required List<RemotePlayer> Function() players,
    required Stream<void> changes,
    required SeekingPlayerCommand command,
  }) : _players = players,
       _command = command {
    _subscription = changes.listen((_) => notifyListeners());
  }

  SharedPhoneMedia.of(MediaFeature feature)
    : this(
        players: () => feature.remotePlayers,
        changes: feature.changes,
        command: feature.command,
      );

  final List<RemotePlayer> Function() _players;
  final SeekingPlayerCommand _command;
  late final StreamSubscription<void> _subscription;

  @override
  PhoneNowPlaying? nowPlaying(String deviceId) {
    final players = [
      for (final remote in _players())
        if (remote.deviceId == deviceId &&
            remote.isConnected &&
            remote.player.title.isNotEmpty)
          remote,
    ];
    final selected = PlayerSelector.select(players);
    if (selected == null) {
      return null;
    }

    final player = selected.player;
    final duration = switch (selected.durationMs) {
      > 0 && final ms => Duration(milliseconds: ms),
      _ => null,
    };

    return PhoneNowPlaying(
      deviceId: deviceId,
      playerId: player.playerId,
      appPackage: player.appId,
      appName: player.appName,
      title: player.title,
      artist: player.artist,
      playing: selected.isPlaying,
      artwork: selected.artwork,
      position: Duration(milliseconds: player.positionMs.toInt()),
      positionAt: .fromMillisecondsSinceEpoch(selected.positionAtMs),
      duration: duration,
      commands: {
        if (selected.can(.MEDIA_ACTION_PLAY) ||
            selected.can(.MEDIA_ACTION_TOGGLE))
          .play,
        if (selected.can(.MEDIA_ACTION_PAUSE) ||
            selected.can(.MEDIA_ACTION_TOGGLE))
          .pause,
        if (selected.can(.MEDIA_ACTION_NEXT)) .next,
        if (selected.can(.MEDIA_ACTION_PREVIOUS)) .previous,
        if (selected.can(.MEDIA_ACTION_SEEK) && duration != null) .seek,
      },
    );
  }

  @override
  Future<void> send(
    PhoneNowPlaying item,
    PhoneMediaCommand command, {
    Duration position = Duration.zero,
  }) async {
    final key = PlayerKey(item.deviceId, item.playerId);
    final remote = _players().where((player) => player.key == key).firstOrNull;
    final action = _actionOf(command, remote);

    await _command(key, action, positionMs: position.inMilliseconds);
  }

  /// A player that only toggles gets a toggle for play and pause.
  static MediaAction _actionOf(
    PhoneMediaCommand command,
    RemotePlayer? remote,
  ) {
    bool onlyToggles(MediaAction action) =>
        remote != null &&
        remote.can(.MEDIA_ACTION_TOGGLE) &&
        !remote.can(action);

    return switch (command) {
      .play when onlyToggles(.MEDIA_ACTION_PLAY) => .MEDIA_ACTION_TOGGLE,
      .pause when onlyToggles(.MEDIA_ACTION_PAUSE) => .MEDIA_ACTION_TOGGLE,
      .play => .MEDIA_ACTION_PLAY,
      .pause => .MEDIA_ACTION_PAUSE,
      .next => .MEDIA_ACTION_NEXT,
      .previous => .MEDIA_ACTION_PREVIOUS,
      .seek => .MEDIA_ACTION_SEEK,
    };
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
