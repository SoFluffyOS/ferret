import 'package:actions/actions.dart';
import 'package:clipboard/clipboard.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:find/find.dart';
import 'package:handoff/handoff.dart';
import 'package:media/media.dart';
import 'package:shell/shell.dart';
import 'package:wake/wake.dart';

/// Where iOS starts Ferret for a shortcut, widget button or control while
/// Ferret is closed: `IntentEngine.swift` runs this in an engine with no
/// window, and stops it once the request is answered.
@pragma('vm:entry-point')
Future<void> intentMain() async {
  final boot = Stopwatch()..start();
  final engine = await startHeadless(
    features: [
      ActionsFeatureUi().feature,
      ClipboardFeatureUi().feature,
      FindFeatureUi().feature,
      HandoffFeatureUi().feature,
      MediaFeatureUi().feature,
      WakeFeatureUi().feature,
    ],
    appVersion: ferretVersion,
  );
  ScriptRequests.attach(engine, headless: true, bootTime: boot.elapsed);
}
