import 'package:media/models/media_outcomes.dart';
import 'package:media/models/player_key.dart';
import 'package:protocol/media.dart';

/// Sends [action] to the player [key] names on another device, as
/// [MediaFeature.command] does.
typedef PlayerCommand = Future<CommandOutcome> Function(
  PlayerKey key,
  MediaAction action,
);
