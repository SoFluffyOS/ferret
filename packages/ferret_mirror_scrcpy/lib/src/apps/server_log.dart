/// What scrcpy's server and the phone say about a feed.
abstract final class ServerLog {
  /// The phone's own words for an encoder that has no room for one more
  /// stream: `NO_MEMORY` and the error numbers MediaCodec maps it to.
  static const List<String> _noRoom = [
    'NO_MEMORY',
    '0xfffffff4',
    'ERROR_INSUFFICIENT_RESOURCE',
    'Error 1100',
  ];

  /// The id of the display named [name], from `dumpsys display`. Android
  /// 10 writes `DisplayInfo{"name, displayId 4"`, 12 `{"name", displayId
  /// 4"` and 17 `{"name", displayId 4,`.
  static int? displayIdIn(String dumpsys, String name) {
    final match = RegExp(
      'DisplayInfo\\{"${RegExp.escape(name)}"?, displayId (\\d+)',
    ).firstMatch(dumpsys);
    if (match == null) {
      return null;
    }

    return int.tryParse(match.group(1) ?? '');
  }

  /// The phone's video encoder couldn't start for lack of room: it is
  /// already sending as many pictures as it can. Any other capture error
  /// isn't that.
  static bool isEncoderExhausted(String line) {
    final fromEncoder =
        line.contains('CodecException') ||
        line.contains('Failed to initialize');
    return fromEncoder && _noRoom.any(line.contains);
  }
}
