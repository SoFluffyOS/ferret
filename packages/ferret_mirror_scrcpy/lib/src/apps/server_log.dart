/// What a line scrcpy's server printed means for a feed.
abstract final class ServerLog {
  static final RegExp _newDisplay = RegExp(
    r'New display: \d+x\d+/\d+ \(id=(\d+)\)',
  );

  static const List<String> _encoderFailures = [
    'Capture/encoding error',
    r'MediaCodec$CodecException',
    'NO_MEMORY',
    '0xfffffff4',
    'ERROR_INSUFFICIENT_RESOURCE',
  ];

  /// The id of the display the server made, from `New display: 1600x1000/320
  /// (id=4)`.
  static int? newDisplayId(String line) {
    final match = _newDisplay.firstMatch(line);
    if (match == null) {
      return null;
    }

    return int.tryParse(match.group(1) ?? '');
  }

  /// The phone's video encoder couldn't start: most often, it is already
  /// sending as many pictures as it can.
  static bool isEncoderFailure(String line) =>
      _encoderFailures.any(line.contains);
}
