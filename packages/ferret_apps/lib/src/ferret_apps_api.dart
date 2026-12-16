import 'dart:io';

import 'package:ferret_apps/src/messages.g.dart';

/// The apps on an Android device that have a launcher icon, with their
/// names and icons. Only those: the app never sees the full list of
/// installed packages.
///
/// Android only; check [isSupported] first.
class FerretApps {
  FerretApps({AppsHostApi? hostApi}) : _hostApi = hostApi ?? AppsHostApi();

  final AppsHostApi _hostApi;

  static bool get isSupported => Platform.isAndroid;

  /// Every app with a launcher icon but this one, sorted by label.
  Future<List<LauncherApp>> launcherApps() => _hostApi.listLauncherApps();
}
