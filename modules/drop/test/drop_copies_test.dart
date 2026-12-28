import 'dart:io';

import 'package:drop/drop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  late DropCopies copies;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_copies');
    copies = DropCopies(root: root, supported: true);
  });

  tearDown(() => root.delete(recursive: true));

  Future<File> fileAt(List<String> parts) async {
    final file = File(p.joinAll([root.path, ...parts]));
    await file.parent.create(recursive: true);
    return file.writeAsString('x');
  }

  test('only files in the folders made for drops are copies', () {
    String at(List<String> parts) => p.joinAll([root.path, ...parts]);

    expect(
      copies.areCopies([
        at(['ferret-drops', 'id', 'a.txt']),
      ]),
      isTrue,
    );
    expect(
      copies.areCopies([
        at(['ferret-drops-x1', 'a.png']),
      ]),
      isTrue,
    );
    expect(
      copies.areCopies([
        at(['a.txt']),
      ]),
      isFalse,
    );
    expect(
      copies.areCopies([
        at(['ferret-drops', 'a.txt']),
      ]),
      isFalse,
    );
    expect(
      copies.areCopies([
        at(['mine', 'ferret-drops', 'a.txt']),
      ]),
      isFalse,
    );
    expect(
      copies.areCopies([
        p.join(p.dirname(root.path), 'ferret-drops', 'i', 'a'),
      ]),
      isFalse,
    );
    expect(
      copies.areCopies([
        at(['ferret-drops', 'id', 'a.txt']),
        at(['a.txt']),
      ]),
      isFalse,
    );
    expect(copies.areCopies([]), isFalse);
    expect(
      DropCopies(
        root: root,
        supported: false,
      ).areCopies([
        at(['ferret-drops', 'id', 'a.txt']),
      ]),
      isFalse,
    );
  });

  test(
    'a sweep deletes copies left for over eight days, and nothing else',
    () async {
      final windows = await fileAt(['ferret-drops', 'id', 'Trip', 'a.txt']);
      final linux = await fileAt(['ferret-drops-x1', 'Image.png']);
      final other = await fileAt(['other', 'a.txt']);

      await copies.sweep();
      expect(windows.existsSync() && linux.existsSync(), isTrue);

      // A transfer that stopped can still go on, and needs them.
      await copies.sweep(now: DateTime.now().add(TransferJournal.keptFor));
      expect(windows.existsSync() && linux.existsSync(), isTrue);

      await copies.sweep(now: DateTime.now().add(const Duration(days: 9)));
      expect(windows.existsSync() || linux.existsSync(), isFalse);
      expect(other.existsSync(), isTrue);
    },
  );

  test('a sweep with nothing there is quiet', () async {
    await DropCopies(
      root: Directory(p.join(root.path, 'gone')),
      supported: true,
    ).sweep();
  });
}
