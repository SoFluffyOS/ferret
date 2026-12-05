import 'dart:io';

import 'package:core/core.dart';
import 'package:local_auth/local_auth.dart';

/// How this device checks its owner without the PIN, as its own settings
/// name it.
enum BiometricKind {
  touchId,
  faceId,
  windowsHello,
  fingerprint;

  /// The name strings use as `kind`: `touchId`, `faceId`, `hello` or
  /// `fingerprint`.
  String get key => switch (this) {
    .touchId => 'touchId',
    .faceId => 'faceId',
    .windowsHello => 'hello',
    .fingerprint => 'fingerprint',
  };
}

/// The system's own prompt (Touch ID, Face ID, Windows Hello, a phone's
/// fingerprint) that can unlock Ferret in place of its PIN, once the owner
/// turned that on.
abstract interface class BiometricUnlock {
  /// What this device offers, or null when it has nothing set up.
  Future<BiometricKind?> available();

  /// Shows the system prompt with [reason]. True once the owner passed it;
  /// false when it failed or was cancelled.
  Future<bool> authenticate(String reason);
}

/// [BiometricUnlock] through `local_auth`. Linux has no such prompt. On a
/// Mac, an iPhone or Android only biometrics count, never the device's
/// own password, which someone at an unlocked computer may not know but
/// shouldn't need to; Windows Hello can't be limited that way.
class SystemBiometricUnlock implements BiometricUnlock {
  SystemBiometricUnlock({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<BiometricKind?> available() async {
    if (Platform.isLinux) {
      return null;
    }

    try {
      if (!await _auth.isDeviceSupported() || !await _auth.canCheckBiometrics) {
        return null;
      }

      final enrolled = await _auth.getAvailableBiometrics();
      if (enrolled.isEmpty && !Platform.isWindows) {
        return null;
      }

      if (Platform.isMacOS) {
        return .touchId;
      }

      if (Platform.isWindows) {
        return .windowsHello;
      }

      if (Platform.isIOS && enrolled.contains(BiometricType.face)) {
        return .faceId;
      }

      if (Platform.isIOS) {
        return .touchId;
      }

      return .fingerprint;
    } on Object catch (error) {
      printWarning('Biometrics are unavailable', error);
      return null;
    }
  }

  @override
  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: !Platform.isWindows,
        persistAcrossBackgrounding: true,
      );
    } on Object catch (error) {
      printWarning('The biometric prompt ended', error.runtimeType);
      return false;
    }
  }
}
