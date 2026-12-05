import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

const _fast = PinHasher(iterations: 10, onIsolate: false);

void main() {
  late MemorySecretStore keychain;

  setUp(() => keychain = MemorySecretStore());

  AppLock lockIn(String root, MemorySecretStore files, SettingsStore settings) {
    final scoped = RootScopedSecretStore(
      keychain: keychain,
      root: root,
      files: files,
    );
    return AppLock(
      secrets: scoped,
      markerSecrets: files,
      settings: settings,
      hasher: _fast,
    );
  }

  group('the folder whose PIN is kept apart', () {
    test('is none without FERRET_HOME or when it names the usual one', () {
      expect(RootScopedSecretStore.lockScopeOf({'HOME': '/Users/me'}), isNull);
      expect(
        RootScopedSecretStore.lockScopeOf({
          'HOME': '/Users/me',
          'FERRET_HOME': '/Users/me/.sofluffy/ferret/',
        }),
        isNull,
      );
    });

    test('is the one FERRET_HOME names, however it is written', () {
      final plain = RootScopedSecretStore.lockScopeOf({
        'HOME': '/Users/me',
        'FERRET_HOME': '/tmp/ferret',
      });

      expect(plain, isNotNull);
      expect(
        RootScopedSecretStore.lockScopeOf({
          'HOME': '/Users/me',
          'FERRET_HOME': '/tmp/other/../ferret/',
        }),
        plain,
      );
    });
  });

  test('two data folders never share a PIN', () async {
    final first = lockIn('/a/', MemorySecretStore(), MemorySettingsStore());
    await first.load();
    await first.setPin('1234');

    final second = lockIn('/b/', MemorySecretStore(), MemorySettingsStore());
    await second.load();

    expect(second.isEnabled, isFalse);
    expect(await keychain.read(AppLock.pinKey), isNull);
  });

  test('a folder whose lock was on keeps the PIN it shared before', () async {
    final files = MemorySecretStore();
    final settings = MemorySettingsStore();
    final shared = AppLock(
      secrets: keychain,
      markerSecrets: files,
      settings: settings,
      hasher: _fast,
    );
    await shared.load();
    await shared.setPin('1234');

    final apart = lockIn('/a/', files, settings);
    await apart.load();
    expect(apart.isLocked, isTrue);
    expect(await apart.unlock('1234'), isA<UnlockDone>());

    expect(await apart.changePin('1234', '5678'), isA<UnlockDone>());
    final usual = AppLock(secrets: keychain, settings: settings, hasher: _fast);
    await usual.load();
    expect(await usual.unlock('1234'), isA<UnlockDone>());
  });

  test('a folder whose lock was never on doesn\'t take it', () async {
    final usual = AppLock(
      secrets: keychain,
      settings: MemorySettingsStore(),
      hasher: _fast,
    );
    await usual.load();
    await usual.setPin('1234');

    final apart = lockIn('/a/', MemorySecretStore(), MemorySettingsStore());
    await apart.load();

    expect(apart.isEnabled, isFalse);
  });
}
