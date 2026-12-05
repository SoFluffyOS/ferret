import 'dart:io';

import 'package:core/core.dart';
import 'package:shell/services/app_lock.dart';

/// The Ferret PIN's items in the login keychain for a data folder set with
/// `FERRET_HOME`: each key ends in [root], so two data folders never share
/// a PIN. The usual folder keeps the plain names it always had.
///
/// Before Ferret kept them apart, every folder used the plain record. A
/// folder whose own [files] mark its lock as on, but that has no record of
/// its own yet, takes a copy of that one, once.
class RootScopedSecretStore implements SecretStore {
  const RootScopedSecretStore({
    required this.keychain,
    required this.root,
    required this.files,
  });

  final SecretStore keychain;

  /// The data folder, as [lockScopeOf] gives it.
  final String root;

  /// The folder's own secrets, which keep its mark that the lock is on.
  final SecretStore files;

  /// The data folder in [environment] whose PIN is kept apart, or null for
  /// the usual one.
  static String? lockScopeOf(Map<String, String> environment) {
    final custom = environment[FerretPaths.homeVariable];
    if (custom == null || custom.isEmpty) {
      return null;
    }

    final root = _folder(custom);
    if (environment['HOME'] case final home? when home.isNotEmpty) {
      if (root == _folder('$home/.sofluffy/ferret')) {
        return null;
      }
    }

    return root;
  }

  @override
  Future<String?> read(String key) async {
    final value = await keychain.read(_scoped(key));
    if (value != null || key != AppLock.pinKey) {
      return value;
    }

    return _adopt(key);
  }

  @override
  Future<void> write(String key, String value) =>
      keychain.write(_scoped(key), value);

  @override
  Future<void> delete(String key) => keychain.delete(_scoped(key));

  String _scoped(String key) => '$key@$root';

  Future<String?> _adopt(String key) async {
    if (await files.read(AppLock.onKey) == null) {
      return null;
    }

    final shared = await keychain.read(key);
    if (shared == null) {
      return null;
    }

    await keychain.write(_scoped(key), shared);
    return shared;
  }

  static String _folder(String path) =>
      Uri.directory(Directory(path).absolute.path).normalizePath().toFilePath();
}
