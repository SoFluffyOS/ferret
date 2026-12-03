import 'dart:io';

/// Whether this app may send and receive multicast.
///
/// iOS refuses multicast and broadcast from an app without Apple's
/// `com.apple.developer.networking.multicast` entitlement, and each try
/// only fails. The iPhone build carries it (`Runner.entitlements`); a
/// build without it sets [iosGranted] to false, and everything that
/// checks [allowed] stops using multicast there.
abstract final class MulticastEntitlement {
  /// The one switch for the iPhone build.
  static const iosGranted = true;

  /// Multicast works here: everywhere but an iPhone without the
  /// entitlement.
  static bool get allowed => allowedOn(isIos: Platform.isIOS);

  static bool allowedOn({required bool isIos}) => !isIos || iosGranted;
}
