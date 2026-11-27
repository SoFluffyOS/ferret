import 'package:core/core.dart';
import 'package:flutter/foundation.dart';

/// Keeps a release build's log short and free of private details: it goes
/// to the system log (logcat, Console.app), which other tools can read.
/// Debug lines name devices and addresses, and an error's text can hold a
/// path or a link. Does nothing in a debug build.
void installReleaseLogging() {
  if (!kReleaseMode) {
    return;
  }

  Log.minimum = .info;
  Log.redactErrors = true;
  // Uncaught errors would otherwise reach the system log whole.
  FlutterError.onError = (details) =>
      printError('Uncaught Flutter error', details.exception, details.stack);
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    printError('Uncaught error', error, stackTrace);
    return true;
  };
}
