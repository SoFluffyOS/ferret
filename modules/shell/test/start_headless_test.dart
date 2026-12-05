import 'dart:convert';
import 'dart:io';

import 'package:core/core.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory folder;

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('ferret_headless_');
    AppPaths.use(FerretPaths(folder.path));
  });

  tearDown(() => folder.delete(recursive: true));

  test('refuses to start while Ferret is paused', () async {
    final paths = FerretPaths(folder.path);
    final settings = await paths.create(paths.settings);
    await File('${settings.path}/settings.json').writeAsString(
      jsonEncode({PauseController.pausedKey: true}),
    );

    await expectLater(
      startHeadless(features: const []),
      throwsA(isA<FerretPaused>()),
    );
  });

  test('with a PIN on, a headless run counts as locked', () async {
    final paths = FerretPaths(folder.path);
    final settings = await paths.create(paths.settings);
    await File(
      '${settings.path}/settings.json',
    ).writeAsString(jsonEncode({AppLock.onKey: true}));
    AppLockStatus? heard;

    try {
      final engine = await startHeadless(
        features: const [],
        onLock: (lock) => heard = lock,
      );
      await engine.shutdown();
    } on Object {
      // Only what the lock said matters here.
    }

    expect(heard?.isLocked, isTrue);
  });

  test('a PIN record without its marks counts as locked too', () async {
    final paths = FerretPaths(folder.path);
    final secrets = await paths.create(paths.secrets);
    await FileSecretStore(secrets.path).write(AppLock.pinKey, '{}');
    AppLockStatus? heard;

    try {
      final engine = await startHeadless(
        features: const [],
        onLock: (lock) => heard = lock,
      );
      await engine.shutdown();
    } on Object {
      // Only what the lock said matters here.
    }

    expect(heard?.isLocked, isTrue);
  });
}
