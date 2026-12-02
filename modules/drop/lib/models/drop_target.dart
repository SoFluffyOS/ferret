import 'package:protocol/protocol.dart';

/// A device that can receive drops: a connected paired device, a
/// LocalSend device found on the network, or a Ferret device that isn't
/// paired and takes one guest's files right now.
class DropTarget {
  const DropTarget({
    required this.deviceId,
    required this.name,
    required this.formFactor,
    required this.platform,
    this.isLocalSend = false,
    this.isGuest = false,
    this.detail = '',
  });

  final String deviceId;
  final String name;
  final FormFactor formFactor;
  final Platform platform;

  /// A LocalSend device on the network, not a paired Ferret device.
  final bool isLocalSend;

  /// A Ferret device that isn't paired, open to one guest right now.
  final bool isGuest;

  /// For LocalSend devices, the model they report, such as "iPhone".
  final String detail;
}
