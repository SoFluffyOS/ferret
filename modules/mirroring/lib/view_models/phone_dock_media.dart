import 'dart:async';

import 'package:feature_kit/feature_kit.dart';
import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:flutter/foundation.dart';

/// What one phone plays, in its desktop's media control: at the top of the
/// notification panel, and wherever the desktop places it.
class PhoneDockMedia extends ChangeNotifier implements MediaProvider {
  PhoneDockMedia(this._phone, {required this.deviceId}) {
    _phone.addListener(notifyListeners);
  }

  final PhoneMedia _phone;
  final String deviceId;

  @override
  DesktopMedia? get nowPlaying {
    final playing = _phone.nowPlaying(deviceId);
    if (playing == null) {
      return null;
    }

    return DesktopMedia(
      // The id the desktop gives the app, as PhoneDesktop.appIdOf.
      app: AppId(playing.appPackage),
      appName: playing.appName,
      title: playing.title,
      artist: switch (playing.artist.isEmpty) {
        true => null,
        false => playing.artist,
      },
      artwork: playing.artwork,
      playing: playing.playing,
      position: playing.position,
      positionAt: playing.positionAt,
      duration: playing.duration,
      commands: {
        for (final command in playing.commands) _commandOf(command),
      },
    );
  }

  /// Whether the player of [appPackage] shows here, so its own media
  /// notification needn't.
  bool plays(String appPackage) =>
      _phone.nowPlaying(deviceId)?.appPackage == appPackage;

  @override
  void play() => _send(.play);

  @override
  void pause() => _send(.pause);

  @override
  void next() => _send(.next);

  @override
  void previous() => _send(.previous);

  @override
  void seek(Duration position) => _send(.seek, position: position);

  @override
  void dispose() {
    _phone.removeListener(notifyListeners);
    super.dispose();
  }

  void _send(PhoneMediaCommand command, {Duration position = Duration.zero}) {
    final playing = _phone.nowPlaying(deviceId);
    if (playing == null) {
      return;
    }

    unawaited(_phone.send(playing, command, position: position));
  }

  static MediaCommand _commandOf(PhoneMediaCommand command) =>
      switch (command) {
        .play => .play,
        .pause => .pause,
        .next => .next,
        .previous => .previous,
        .seek => .seek,
      };
}
