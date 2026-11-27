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
}
