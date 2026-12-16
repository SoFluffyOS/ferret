import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mirroring/mirroring.dart';

void main() {
  late Directory downloads;

  setUp(() async {
    downloads = await Directory.systemTemp.createTemp('ferret_downloads');
  });

  tearDown(() => downloads.delete(recursive: true));

  final at = DateTime(2026, 12, 16, 9, 5, 7);

  test('two screenshots in the same second get two files', () {
    final store = ScreenshotStore(downloads: downloads.path);

    final first = store.pathFor('Pixel 9 Chrome', at);
    final second = store.pathFor('Pixel 9 Chrome', at);

    expect(first, endsWith('Pixel 9 Chrome 2026-12-16 at 09.05.07.png'));
    expect(second, endsWith('Pixel 9 Chrome 2026-12-16 at 09.05.07 2.png'));
  });

  test('a file already there is never written over', () async {
    final taken = ScreenshotStore(downloads: downloads.path).pathFor(
      'Pixel 9',
      at,
    );
    await File(taken).create(recursive: true);

    final next = ScreenshotStore(downloads: downloads.path).pathFor(
      'Pixel 9',
      at,
    );

    expect(next, isNot(taken));
    expect(next, endsWith('Pixel 9 2026-12-16 at 09.05.07 2.png'));
  });
}
