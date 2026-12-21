/// The packages with a launcher icon, as Android's package manager lists
/// the activities that open from a launcher. Cheap: it shows whether an
/// app was installed or removed since the apps were last listed.
abstract final class LauncherPackages {
  /// What is asked of the phone, over adb's shell.
  static const command = [
    'cmd',
    'package',
    'query-activities',
    '--brief',
    '-a',
    'android.intent.action.MAIN',
    '-c',
    'android.intent.category.LAUNCHER',
  ];

  static final _activity = RegExp(r'^([A-Za-z][\w.]*)/[\w.$]+$');

  /// The packages [output], of [command], names.
  static Set<String> parse(String output) => {
    for (final line in output.split('\n'))
      ?_activity.firstMatch(line.trim())?.group(1),
  };
}
