import 'package:pigeon/pigeon.dart';

// Regenerate with `dart run pigeon --input pigeon/messages.dart` from the
// package folder. Android only.
@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'ferret_apps',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut: 'android/src/main/kotlin/io/sofluffy/ferret_apps/Messages.g.kt',
    kotlinOptions: KotlinOptions(package: 'io.sofluffy.ferret_apps'),
  ),
)
/// An app with an icon in the launcher.
class LauncherApp {
  LauncherApp({required this.packageName, required this.label, this.icon});

  String packageName;

  /// The name under its icon.
  String label;

  /// Its icon as a PNG, 72 pixels square. Null when it couldn't be drawn.
  Uint8List? icon;
}

@HostApi()
abstract class AppsHostApi {
  /// Every app with a launcher icon but this one, sorted by label.
  @async
  List<LauncherApp> listLauncherApps();
}
