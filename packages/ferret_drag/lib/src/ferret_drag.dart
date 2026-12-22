import 'dart:async';
import 'dart:io';

import 'package:ferret_drag/src/drag_event.dart';
import 'package:ferret_drag/src/promised_drag.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Drags between this app's views and other apps, on Windows and Linux.
/// Elsewhere it does nothing. Make one per app: a second takes over the
/// first one's events.
class FerretDrag {
  FerretDrag({MethodChannel? channel, bool? supported})
    : _channel = channel ?? const MethodChannel(channelName),
      isSupported = supported ?? (Platform.isWindows || Platform.isLinux) {
    if (isSupported) {
      _channel.setMethodCallHandler(_onCall);
    }
  }

  @visibleForTesting
  static const channelName = 'io.sofluffy.ferret/drag';

  static const _keptDrags = 8;

  final MethodChannel _channel;
  final bool isSupported;
  final StreamController<DragEvent> _events = .broadcast();

  /// How each promised file still out on a drag is fetched, by its id.
  final Map<String, Future<String?> Function()> _promises = {};
  int _promiseCount = 0;

  /// The promises of each drag that started, oldest first. An app may ask
  /// after its drag ended, and one cancelled before it landed never does.
  final List<List<String>> _drags = [];

  /// Drags over the views given to [watch].
  Stream<DragEvent> get events => _events.stream;

  /// Takes drags over the view [viewId] from now on, until its window
  /// closes.
  Future<void> watch(int viewId) => _invoke('watch', {'view': viewId});

  /// Says whether a drop where the pointer is now, over the view [viewId],
  /// would be taken.
  Future<void> setDropAllowed(int viewId, {required bool allowed}) =>
      _invoke('setDropAllowed', {'view': viewId, 'allowed': allowed});

  /// Drags the files at [paths] out of the view [viewId], from the mouse
  /// press under way there. False when no drag could start.
  Future<bool> startFiles(int viewId, List<String> paths) async {
    if (paths.isEmpty) {
      return false;
    }

    return _start('startFiles', {'view': viewId, 'paths': paths});
  }

  /// Drags files that aren't here yet, like [startFiles]. Each is fetched
  /// once an app it is dragged to asks for it.
  Future<bool> startPromisedFiles(int viewId, List<PromisedDrag> files) async {
    if (!isSupported || files.isEmpty) {
      return false;
    }

    final ids = [for (final file in files) _promise(file.fetch)];
    final started = await _start('startPromisedFiles', {
      'view': viewId,
      'files': [
        for (final (index, file) in files.indexed)
          {'id': ids[index], 'name': file.name, 'image': file.image},
      ],
    });
    if (!started) {
      ids.forEach(_promises.remove);
      return false;
    }

    _drags.add(ids);
    if (_drags.length > _keptDrags) {
      _drags.removeAt(0).forEach(_promises.remove);
    }

    return true;
  }

  /// Drags [text] like [startFiles]; a link goes as a web address too.
  Future<bool> startText(
    int viewId,
    String text, {
    bool isLink = false,
  }) async {
    if (text.isEmpty) {
      return false;
    }

    return _start('startText', {
      'view': viewId,
      'text': text,
      'isLink': isLink,
    });
  }

  Future<bool> _start(String method, Map<String, Object?> arguments) async {
    if (!isSupported) {
      return false;
    }

    return await _channel.invokeMethod<bool>(method, arguments) ?? false;
  }

  Future<void> _invoke(String method, Map<String, Object?> arguments) async {
    if (!isSupported) {
      return;
    }

    await _channel.invokeMethod<void>(method, arguments);
  }

  String _promise(Future<String?> Function() fetch) {
    final id = 'promise.${++_promiseCount}';
    _promises[id] = fetch;
    return id;
  }

  Future<Object?> _onCall(MethodCall call) async {
    final arguments = call.arguments as Map<Object?, Object?>;
    if (call.method == 'fetch') {
      return _fetch(arguments['id'] as String);
    }

    final event = _eventOf(call.method, arguments);
    if (event != null) {
      _events.add(event);
    }

    return null;
  }

  DragEvent? _eventOf(String method, Map<Object?, Object?> arguments) {
    final viewId = arguments['view'] as int;
    final position = Offset(
      arguments['x'] as double? ?? 0,
      arguments['y'] as double? ?? 0,
    );

    return switch (method) {
      'entered' => DragEntered(
        viewId,
        position,
        count: arguments['count'] as int,
        content: DragContent.values.byName(arguments['content'] as String),
        fromApp: arguments['fromApp'] as bool,
      ),
      'moved' => DragMoved(viewId, position),
      'exited' => DragExited(viewId),
      'files' => FilesDropped(
        viewId,
        (arguments['paths'] as List<Object?>).cast<String>(),
        position,
      ),
      'text' => TextDropped(
        viewId,
        arguments['text'] as String,
        position,
        isLink: arguments['isLink'] as bool,
      ),
      _ => null,
    };
  }

  Future<String?> _fetch(String id) async {
    final fetch = _promises.remove(id);
    if (fetch == null) {
      return null;
    }

    try {
      return await fetch();
    } on Object {
      return null;
    }
  }
}
