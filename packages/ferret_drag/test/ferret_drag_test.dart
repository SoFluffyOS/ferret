import 'package:ferret_drag/ferret_drag.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(FerretDrag.channelName);
  const codec = StandardMethodCodec();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late List<MethodCall> calls;
  late bool starts;

  setUp(() {
    calls = [];
    starts = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'watch' || 'setDropAllowed' => null,
        _ => starts,
      };
    });
  });

  /// Calls Dart the way the platform code does, and gives its answer.
  Future<Object?> fromPlatform(
    String method,
    Map<String, Object?> arguments,
  ) async {
    Object? answer;
    await messenger.handlePlatformMessage(
      FerretDrag.channelName,
      codec.encodeMethodCall(MethodCall(method, arguments)),
      (reply) {
        if (reply != null) {
          answer = codec.decodeEnvelope(reply);
        }
      },
    );

    return answer;
  }

  test('a drag over a view says where, how much and from where', () async {
    final drag = FerretDrag(supported: true);
    final events = <DragEvent>[];
    drag.events.listen(events.add);

    await fromPlatform('entered', {
      'view': 3,
      'x': 10.0,
      'y': 20.0,
      'count': 2,
      'content': 'files',
      'fromApp': true,
    });
    await fromPlatform('moved', {'view': 3, 'x': 11.0, 'y': 21.0});
    await fromPlatform('files', {
      'view': 3,
      'x': 12.0,
      'y': 22.0,
      'paths': ['/a', '/b'],
    });
    await fromPlatform('text', {
      'view': 0,
      'x': 1.0,
      'y': 2.0,
      'text': 'https://example.com',
      'isLink': true,
    });
    await fromPlatform('exited', {'view': 0});

    final entered = events[0] as DragEntered;
    expect((entered.viewId, entered.position), (3, const Offset(10, 20)));
    expect(
      (entered.count, entered.content, entered.fromApp),
      (
        2,
        DragContent.files,
        true,
      ),
    );
    expect((events[1] as DragMoved).position, const Offset(11, 21));
    expect((events[2] as FilesDropped).paths, ['/a', '/b']);
    expect((events[3] as TextDropped).isLink, isTrue);
    expect((events[4] as DragExited).viewId, 0);
  });

  test('a promised file is fetched when it is wanted, once', () async {
    final drag = FerretDrag(supported: true);
    var fetches = 0;
    final started = await drag.startPromisedFiles(0, [
      PromisedDrag(
        name: 'IMG_1.jpg',
        fetch: () async {
          fetches++;
          return '/tmp/IMG_1.jpg';
        },
      ),
    ]);

    expect(started, isTrue);
    expect(fetches, 0);
    final files = (calls.single.arguments as Map)['files'] as List;
    final id = (files.single as Map)['id'];
    expect(await fromPlatform('fetch', {'id': id}), '/tmp/IMG_1.jpg');
    expect(await fromPlatform('fetch', {'id': id}), isNull);
    expect(fetches, 1);
  });

  test(
    'a fetch that fails, or whose drag never started, has no file',
    () async {
      final drag = FerretDrag(supported: true);
      await drag.startPromisedFiles(0, [
        PromisedDrag(name: 'a', fetch: () async => throw StateError('gone')),
      ]);
      final files = (calls.single.arguments as Map)['files'] as List;
      final id = (files.single as Map)['id'];
      expect(await fromPlatform('fetch', {'id': id}), isNull);

      starts = false;
      final started = await drag.startPromisedFiles(0, [
        PromisedDrag(name: 'b', fetch: () async => '/b'),
      ]);
      expect(started, isFalse);
      final later = (calls.last.arguments as Map)['files'] as List;
      expect(
        await fromPlatform('fetch', {'id': (later.single as Map)['id']}),
        isNull,
      );
    },
  );

  test('every file of a big selection can still be fetched', () async {
    final drag = FerretDrag(supported: true);
    await drag.startPromisedFiles(0, [
      for (var index = 0; index < 300; index++)
        PromisedDrag(name: '$index', fetch: () async => '/$index'),
    ]);
    starts = false;
    await drag.startPromisedFiles(0, [
      PromisedDrag(name: 'refused', fetch: () async => '/refused'),
    ]);

    final files = (calls.first.arguments as Map)['files'] as List;
    final fetched = [
      for (final file in files)
        await fromPlatform('fetch', {'id': (file as Map)['id']}),
    ];
    expect(fetched, [for (var index = 0; index < 300; index++) '/$index']);
  });

  test('drags from long ago let their files go', () async {
    final drag = FerretDrag(supported: true);
    for (var index = 0; index < 9; index++) {
      await drag.startPromisedFiles(0, [
        PromisedDrag(name: '$index', fetch: () async => '/$index'),
      ]);
    }

    Object? idOf(MethodCall call) =>
        (((call.arguments as Map)['files'] as List).single as Map)['id'];
    expect(await fromPlatform('fetch', {'id': idOf(calls.first)}), isNull);
    expect(await fromPlatform('fetch', {'id': idOf(calls[1])}), '/1');
  });

  test('nothing to drag, or another system, starts nothing', () async {
    final drag = FerretDrag(supported: true);
    expect(await drag.startFiles(0, []), isFalse);
    expect(await drag.startText(0, ''), isFalse);

    final elsewhere = FerretDrag(supported: false);
    await elsewhere.watch(0);
    expect(await elsewhere.startFiles(0, ['/a']), isFalse);
    expect(calls, isEmpty);
  });
}
