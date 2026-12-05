import 'dart:io';

import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/services/services.dart';

const _fast = PinHasher(iterations: 10, onIsolate: false);

void main() {
  late MemorySecretStore keychain;

  setUp(() => keychain = MemorySecretStore());

  AppLock lockIn(
    String root,
    MemorySecretStore files,
    SettingsStore settings, {
    String? legacyRoot,
  }) {
    final scoped = RootScopedSecretStore(
      keychain: keychain,
      root: root,
      legacyRoot: legacyRoot,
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

    group('through links', () {
      late Directory temp;
      late String real;
      late String alias;

      setUp(() {
        temp = Directory.systemTemp.createTempSync('ferret_scope');
        real = Directory('${temp.path}/real').path;
        Directory(real).createSync();
        alias = '${temp.path}/alias';
        Link(alias).createSync(real);
      });

      tearDown(() => temp.deleteSync(recursive: true));

      String? scopeOf(String home) => RootScopedSecretStore.lockScopeOf({
        'HOME': '${temp.path}/home',
        'FERRET_HOME': home,
      });

      test('is the same for a link and the folder it points to', () {
        expect(scopeOf(alias), scopeOf(real));
        expect(scopeOf('$alias/new'), scopeOf('$real/new'));
        expect(
          RootScopedSecretStore.legacyScopeOf({'FERRET_HOME': alias}),
          isNot(scopeOf(alias)),
        );
      });

      test('is none for a link to the usual folder', () {
        final usual = Directory('${temp.path}/home/.sofluffy/ferret')
          ..createSync(recursive: true);
        Link('${temp.path}/to_usual').createSync(usual.path);

        expect(scopeOf('${temp.path}/to_usual'), isNull);
      });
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

  test(
    'a folder that moved its PIN off the shared one never takes it back',
    () async {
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
      expect(await apart.changePin('1234', '5678'), isA<UnlockDone>());

      await keychain.delete('${AppLock.pinKey}@/a/');
      final again = lockIn('/a/', files, settings);
      await again.load();

      expect(await again.unlock('1234'), isNot(isA<UnlockDone>()));
      expect(await keychain.read('${AppLock.pinKey}@/a/'), isNull);
    },
  );

  test(
    'a folder\'s record under the name an older Ferret used moves over',
    () async {
      final files = MemorySecretStore();
      final settings = MemorySettingsStore();
      final old = lockIn('/tmp/a/', files, settings);
      await old.load();
      await old.setPin('2222');
      await files.delete(RootScopedSecretStore.ownPinKey);

      final usual = AppLock(
        secrets: keychain,
        settings: MemorySettingsStore(),
        hasher: _fast,
      );
      await usual.load();
      await usual.setPin('1111');

      final moved = lockIn(
        '/private/tmp/a/',
        files,
        settings,
        legacyRoot: '/tmp/a/',
      );
      await moved.load();

      expect(await moved.unlock('1111'), isNot(isA<UnlockDone>()));
      expect(await moved.unlock('2222'), isA<UnlockDone>());
      expect(await keychain.read('${AppLock.pinKey}@/tmp/a/'), isNull);
    },
  );
}
