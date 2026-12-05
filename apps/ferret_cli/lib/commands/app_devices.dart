import 'dart:async';

import 'package:core/core.dart';

/// What the running app said about its devices: null [devices] when no app
/// is running, or it is too old to say, or it is [locked].
typedef AppDevicesAnswer = ({List<Map<String, Object?>>? devices, bool locked});

/// The devices paired with the Ferret app running on this computer, the
/// ones `ring`, `open`, `notify` and the others reach.
abstract final class AppDevices {
  static const Duration _patience = Duration(seconds: 2);

  /// Each device as `{id, name, connected}` (and `reconnecting`, `battery`
  /// when known), as the first line of `watch` lists them.
  static Future<AppDevicesAnswer> read(String appRoot) async {
    const none = (devices: null, locked: false);
    final events = await AppControl(appRoot).watch({
      'include_content': false,
      'types': const ['ready'],
    });
    if (events == null) {
      return none;
    }

    try {
      final ready = await events.first.timeout(_patience);
      return switch (ready) {
        {'type': 'ready', 'devices': final List<Object?> devices} => (
          devices: [
            for (final device in devices)
              if (device case final Map<String, Object?> known) known,
          ],
          locked: false,
        ),
        {'error': 'locked'} => (devices: null, locked: true),
        _ => none,
      };
    } on Object {
      return none;
    }
  }
}
