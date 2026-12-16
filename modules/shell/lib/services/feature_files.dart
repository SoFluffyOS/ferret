import 'package:feature_kit/feature_kit.dart';

/// Files on their way to a device, handed to the first feature that takes
/// them: Drop, today.
abstract final class FeatureFiles {
  /// Sends [paths] to [deviceId], or to every connected device when it is
  /// null. Null back means no feature took them.
  static Future<Stream<FilesSendProgress>?> send(
    List<FeatureUi> features,
    FeatureContext context,
    List<String> paths, {
    String? deviceId,
  }) async {
    for (final feature in features) {
      final progress = await feature.onFilesDropped(
        context,
        paths,
        deviceId: deviceId,
      );
      if (progress != null) {
        return progress;
      }
    }

    return null;
  }
}
