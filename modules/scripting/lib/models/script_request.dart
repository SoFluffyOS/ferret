/// A request from Tasker, Shortcuts or a home screen widget, in the words
/// of `ferret-cli`:
/// [command] is `clipboard_send`, `ring`, `open`, `action_run`, `lock`,
/// `media`, `notify` or `send_files`.
class ScriptRequest {
  const ScriptRequest({
    required this.source,
    required this.command,
    this.device = '',
    this.value = '',
    this.body = '',
    this.paths = const [],
    this.deviceName = '',
  });

  /// Reads what Tasker, Shortcuts or a widget sent. Null when it names no
  /// command. A request that says it came from a widget counts as one:
  /// on Android only Ferret's own widgets make those, since Tasker's
  /// requests are rebuilt from fixed keys first.
  static ScriptRequest? fromMap(
    ScriptSource source,
    Map<Object?, Object?> map,
  ) {
    final command = map['command'];
    if (command is! String || command.isEmpty) {
      return null;
    }

    String text(String key) => switch (map[key]) {
      final String value => value,
      _ => '',
    };

    return ScriptRequest(
      source: switch (map['source']) {
        'widget' => ScriptSource.widget,
        _ => source,
      },
      command: command,
      device: text('device').trim(),
      deviceName: text('device_name').trim(),
      value: text('value'),
      body: text('body'),
      paths: switch (map['paths']) {
        final List<Object?> list => [
          for (final path in list)
            if (path case final String text when text.isNotEmpty) text,
        ],
        _ => const [],
      },
    );
  }

  final ScriptSource source;
  final String command;

  /// The device's name or id. Empty for every connected device, where the
  /// command allows it.
  final String device;

  /// What the request calls [device] when that is an id, as a widget
  /// knows it, for saying it couldn't be reached. Often empty.
  final String deviceName;

  /// The text, link, action, media action (`toggle`, `next`, `previous`)
  /// or title, depending on [command].
  final String value;
  final String body;
  final List<String> paths;

  /// The arguments the app's command handler takes for [command].
  Map<String, Object?> get arguments => switch (command) {
    'clipboard_send' => {
      'text': value,
      if (device.isNotEmpty) 'device': device,
    },
    'open' => {'device': device, 'link': value},
    'action_run' => {'device': device, 'action': value},
    'media' => {'device': device, 'action': value},
    'notify' => {'device': device, 'title': value, 'body': body},
    'send_files' => {'device': device, 'paths': paths},
    _ => {'device': device},
  };
}

/// Where a [ScriptRequest] came from.
enum ScriptSource {
  tasker,
  shortcuts,

  /// One of Ferret's own home screen widgets on Android.
  widget,
}
