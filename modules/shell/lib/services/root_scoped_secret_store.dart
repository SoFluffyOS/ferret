import 'dart:io';

import 'package:core/core.dart';
import 'package:shell/services/app_lock.dart';

/// The Ferret PIN's items in the login keychain for a data folder set with
/// `FERRET_HOME`: each key ends in [root], so two data folders never share
/// a PIN. The usual folder keeps the plain names it always had.
///
/// Before Ferret kept them apart, every folder used the plain record. A
/// folder whose own [files] mark its lock as on, but that has never had a
/// record of its own ([ownPinKey]), takes a copy of that one, once.
class RootScopedSecretStore implements SecretStore {
  const RootScopedSecretStore({
    required this.keychain,
    required this.root,
    required this.files,
    this.legacyRoot,
  });

  /// Set in [files] once the folder has a PIN record of its own. A record
  /// missing after that stays missing, so the lock asks for recovery
  /// instead of taking an old PIN back.
  static const ownPinKey = 'app_lock.own_pin';

  final SecretStore keychain;

  /// The data folder, as [lockScopeOf] gives it.
  final String root;

  /// The folder as an older Ferret wrote it, with its links unresolved
  /// ([legacyScopeOf]). Its record moves to [root] when [root] has none.
  final String? legacyRoot;

  /// The folder's own secrets, which keep its mark that the lock is on.
  final SecretStore files;

  /// The data folder in [environment] whose PIN is kept apart, or null for
  /// the usual one.
  static String? lockScopeOf(Map<String, String> environment) {
    final custom = environment[FerretPaths.homeVariable];
    if (custom == null || custom.isEmpty) {
      return null;
    }

    final root = _canonical(custom);
    if (environment['HOME'] case final home? when home.isNotEmpty) {
      if (root == _canonical('$home/.sofluffy/ferret')) {
        return null;
      }
    }

    return root;
  }

  /// How an older Ferret named the folder in [environment], before it
  /// resolved links: where its record may still be.
  static String? legacyScopeOf(Map<String, String> environment) {
    final custom = environment[FerretPaths.homeVariable];
    if (custom == null || custom.isEmpty) {
      return null;
    }

    return _folder(custom);
  }

  @override
  Future<String?> read(String key) async {
    final value = await keychain.read(_scoped(key));
    if (key != AppLock.pinKey) {
      return value;
    }

    if (value != null) {
      await _markOwn(checkFirst: true);
      return value;
    }

    if (await files.read(ownPinKey) != null) {
      return null;
    }

    return await _moveLegacy(key) ?? await _adopt(key);
  }

  @override
  Future<void> write(String key, String value) async {
    await keychain.write(_scoped(key), value);
    if (key == AppLock.pinKey) {
      await _markOwn();
    }
  }

  @override
  Future<void> delete(String key) => keychain.delete(_scoped(key));

  String _scoped(String key) => '$key@$root';

  Future<void> _markOwn({bool checkFirst = false}) async {
    try {
      if (checkFirst && await files.read(ownPinKey) != null) {
        return;
      }

      await files.write(ownPinKey, '1');
    } on Object catch (error) {
      printWarning(
        'The PIN record could not be marked as this folder\'s own',
        error,
      );
    }
  }

  Future<String?> _moveLegacy(String key) async {
    final legacy = legacyRoot;
    if (legacy == null || legacy == root) {
      return null;
    }

    final old = '$key@$legacy';
    final value = await keychain.read(old);
    if (value == null) {
      return null;
    }

    await write(key, value);
    await keychain.delete(old);
    return value;
  }

  Future<String?> _adopt(String key) async {
    if (await files.read(AppLock.onKey) == null) {
      return null;
    }

    final shared = await keychain.read(key);
    if (shared == null) {
      return null;
    }

    await write(key, shared);
    return shared;
  }

  static String _folder(String path) =>
      Uri.directory(Directory(path).absolute.path).normalizePath().toFilePath();

  /// [path] with every link in it resolved, so each name for one folder
  /// keeps one record. The part that doesn't exist yet stays as written.
  static String _canonical(String path) {
    final lexical = _folder(path);
    final segments = Uri.directory(
      lexical,
    ).pathSegments.where((segment) => segment.isNotEmpty).toList();
    for (var kept = segments.length; kept >= 0; kept--) {
      final existing = Directory(
        Uri(pathSegments: ['', ...segments.take(kept), '']).toFilePath(),
      );
      if (!existing.existsSync()) {
        continue;
      }

      try {
        final resolved = Uri.directory(existing.resolveSymbolicLinksSync());
        return _folder(
          resolved
              .resolveUri(Uri(pathSegments: [...segments.skip(kept), '']))
              .toFilePath(),
        );
      } on FileSystemException {
        return lexical;
      }
    }

    return lexical;
  }
}
