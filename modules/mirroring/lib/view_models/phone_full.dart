import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:mirroring/l10n/l10n.dart';

/// A phone that sends as many apps at once as its encoder can, so the app
/// [appName] got no window. Its words are looked up when the window shows
/// them, in the language on screen.
class PhoneFull implements ExplainedFailure {
  const PhoneFull({required this.deviceName, required this.appName});

  final String deviceName;
  final String appName;

  @override
  String get title => platformMirroringL10n().desktopLimitTitle(deviceName);

  @override
  String get detail => platformMirroringL10n().desktopLimitBody(appName);

  @override
  String toString() => 'PhoneFull($appName)';
}
