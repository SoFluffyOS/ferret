import 'package:actions/actions.dart';
import 'package:clipboard/clipboard.dart';
import 'package:core/core.dart';
import 'package:engine/engine.dart';
import 'package:feature_kit/feature_kit.dart';
import 'package:ferret/wiring/wiring.dart';
import 'package:find/find.dart';
import 'package:handoff/handoff.dart';
import 'package:media/media.dart';
import 'package:shell/shell.dart';
import 'package:wake/wake.dart';

/// Where iOS starts Ferret for a shortcut, widget button or control while
/// Ferret is closed: `IntentEngine.swift` runs this in an engine with no
/// window, and stops it once the request is answered. When Ferret can't
/// start, such as while it is paused, iOS hears why and answers the request.
@pragma('vm:entry-point')
Future<void> intentMain() async {
  final boot = Stopwatch()..start();
  final FerretEngine engine;
  AppLockStatus? lock;
  final clipboard = ClipboardFeatureUi().feature;
  final handoff = HandoffFeatureUi().feature;
  try {
    engine = await startHeadless(
      features: [
        ActionsFeatureUi().feature,
        clipboard,
        FindFeatureUi().feature,
        handoff,
        MediaFeatureUi().feature,
        WakeFeatureUi().feature,
      ],
      appVersion: ferretVersion,
      // No app starts the features here, so they hear the lock from this.
      onLock: (headlessLock) {
        lock = headlessLock;
        clipboard.holdsReceived = () => headlessLock.isLocked;
        handoff.holdsOpens = () => headlessLock.isLocked;
      },
    );
  } on FerretPaused {
    await HeadlessIntents.reportFailed('paused');
    return;
  } on Object catch (error, stackTrace) {
    printError('Ferret did not start for a request', error, stackTrace);
    await HeadlessIntents.reportFailed('failed');
    return;
  }

  ScriptRequests.attach(
    engine,
    lock: lock,
    headless: true,
    bootTime: boot.elapsed,
  );
}
