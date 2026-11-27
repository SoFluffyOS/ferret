import 'package:flutter/services.dart';

/// The iPhone's side of what runs while Ferret is closed: a shortcut,
/// widget button or control starts a windowless engine (`IntentEngine.swift`)
/// and talks to Dart over [channel]. Only one engine holds Ferret's
/// settings and keys at a time.
abstract final class HeadlessIntents {
  static const channel = MethodChannel('io.sofluffy.ferret/shortcuts');

  /// The most the app waits for a windowless engine to let go.
  static const stopPatience = Duration(seconds: 5);

  /// Waits until no windowless engine runs, so the app doesn't open the
  /// settings and keys while one still has them. Gives up after
  /// [stopPatience], and returns at once where nothing answers.
  static Future<void> awaitStopped() async {
    try {
      await channel
          .invokeMethod<void>('awaitHeadlessStopped')
          .timeout(stopPatience, onTimeout: () {});
    } on MissingPluginException {
      return;
    }
  }

  /// Tells iOS the windowless engine couldn't start, and why, such as
  /// `paused`: the requests waiting for it get that answer.
  static Future<void> reportFailed(String error) async {
    try {
      await channel.invokeMethod<void>('failed', {'error': error});
    } on MissingPluginException {
      return;
    }
  }
}
