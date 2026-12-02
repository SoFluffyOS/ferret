import 'package:protocol/protocol.dart';

/// A Ferret device that isn't paired and lets one guest share with it
/// right now, as its announce on the local network says.
class GuestPeer {
  const GuestPeer({
    required this.deviceId,
    required this.name,
    required this.platform,
    required this.formFactor,
  });

  final String deviceId;
  final String name;
  final Platform platform;
  final FormFactor formFactor;
}
