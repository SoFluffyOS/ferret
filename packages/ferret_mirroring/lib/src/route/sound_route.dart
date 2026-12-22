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
  Future<SoundFeed> openSound(
    MirrorTarget target,
    List<MirrorAudioCodec> codecs,
  );
}

/// A device's sound alone, from [SoundRoute.openSound]. However it ends,
/// stopped here, the connection lost, this computer gone, the device
/// itself pauses what played, so it doesn't carry on from its speaker.
/// Only [handBack] lets it go on there.
abstract interface class SoundFeed implements MirrorFeed {
  /// Ends the feed with the sound going on from the device, where the
  /// person sent it on purpose.
  Future<void> handBack();
}
