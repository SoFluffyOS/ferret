import 'package:ferret_mirroring/src/route/mirror_feed.dart';
import 'package:ferret_mirroring/src/route/mirror_target.dart';
import 'package:ferret_mirroring/src/stream/mirror_audio.dart';

/// A route that can bring a device's sound on its own, with no pictures,
/// such as adb with scrcpy's server: for a phone whose apps show here in
/// windows of their own.
abstract interface class SoundRoute {
  /// [target]'s sound until the feed stops: a [FeedAudioConfigured] and
  /// [FeedAudio]s, or one [FeedAudioUnavailable], then [FeedEnded]. While
  /// it comes, the device itself plays nothing. [codecs] is what this
  /// computer plays, best first.
  Future<MirrorFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  );

  /// Pauses what plays on [target], as its pause key does: before its
  /// sound stops coming here, so it doesn't carry on from its speaker.
  /// False when it couldn't.
  Future<bool> pausePlayback(MirrorTarget target);
}
