import 'dart:io';

import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shell/services/root_scoped_secret_store.dart';

/// Picks where the device key and pairings live: the platform keystore on
/// phones; on computers a file only this user can read in [paths]' secrets
/// folder, with the device key itself in the login keychain on a Mac.
///
/// Windows (DPAPI) and Linux (Secret Service) keep the key in the file for
/// now.
Future<SecretStore> createSecretStore(FerretPaths paths) async {
  if (Platform.isIOS) {
    await KeystoreSecretStore.keepOnThisDevice();
  }

  if (Platform.isAndroid || Platform.isIOS) {
    return const KeystoreSecretStore();
  }

  final directory = await paths.create(paths.secrets);
  final file = FileSecretStore(directory.path);
  if (!Platform.isMacOS) {
    return file;
  }

  return KeychainIdentityStore(
    file: file,
    keychain: const MacKeychainStore(),
    // A debug build's signature changes with every build, and the keychain
    // asks about each new one.
    moves: !kDebugMode,
  );
}

/// Where the Ferret PIN's record lives: the login keychain on a Mac, kept
/// out of the secrets file like the device key (except in a debug build,
/// whose changing signature the keychain would ask about each time);
/// [secrets] elsewhere. A data folder set with `FERRET_HOME` keeps its own
/// PIN there ([RootScopedSecretStore]).
SecretStore lockSecretStore(SecretStore secrets) {
  if (!Platform.isMacOS || kDebugMode) {
    return secrets;
  }

  final environment = Platform.environment;
  final root = RootScopedSecretStore.lockScopeOf(environment);
  if (root == null) {
    return const MacKeychainStore();
  }

  return RootScopedSecretStore(
    keychain: const MacKeychainStore(),
    root: root,
    legacyRoot: RootScopedSecretStore.legacyScopeOf(environment),
    files: secrets,
  );
}

/// A [SecretStore] in the Android Keystore or the iOS Keychain.
///
/// On iPhone and iPad the items stay on this device: an iCloud or computer
/// backup restored onto a new one, or Quick Start, leaves them behind, so
/// the new device starts as itself instead of a second copy of the old one
/// with the same key. Android's Keystore never lets a key out anyway.
class KeystoreSecretStore implements SecretStore {
  const KeystoreSecretStore();

  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
  );

  /// Set once the items Ferret wrote before they stayed on this device
  /// were written again.
  static const _onThisDeviceKey = 'ferret.keychain.this_device';

  /// Writes again every item an older Ferret saved, so they take this
  /// device only. Reads find an item whatever it was saved as; a write
  /// replaces it.
  static Future<void> keepOnThisDevice() async {
    try {
      if (await _storage.read(key: _onThisDeviceKey) != null) {
        return;
      }

      final items = await _storage.readAll();
      for (final MapEntry(:key, :value) in items.entries) {
        await _storage.write(key: key, value: value);
      }

      await _storage.write(key: _onThisDeviceKey, value: '1');
    } on Object catch (error) {
      printWarning('Keychain items stay as they are for now', error);
    }
  }

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// Generic passwords in the Mac's login keychain, under the service
/// `io.sofluffy.ferret`, one account per key: never synced to iCloud, never
/// moved to another Mac, readable after the first unlock.
///
/// It's the login keychain, not the data protection one: that one needs a
/// provisioning profile, which a Developer ID app outside the App Store
/// doesn't have. The login keychain lets the app that wrote an item read it
/// without a question, and asks before any other app may.
class MacKeychainStore implements SecretStore {
  const MacKeychainStore();

  static const service = 'io.sofluffy.ferret';

  static const _storage = FlutterSecureStorage(
    mOptions: MacOsOptions(
      accountName: service,
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
      usesDataProtectionKeychain: false,
    ),
  );

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}
