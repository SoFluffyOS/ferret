import 'package:scripting/l10n/l10n.dart';
import 'package:scripting/models/models.dart';

/// What the notice says when a Tasker or widget request didn't work.
abstract final class FailureNoticeText {
  /// "Ferret couldn't reach {device}" only when a widget's device wasn't
  /// connected; anything else Ferret did reach.
  static String title(
    ScriptingLocalizations l10n,
    ScriptRequestFailure failure,
  ) => switch ((failure.request.source, failure.error)) {
    (.tasker, _) => l10n.failureTitle('Tasker'),
    (.shortcuts, _) => l10n.failureTitle('Shortcuts'),
    (.widget, 'not_connected') => l10n.failureWidgetTitle(failure.deviceName),
    (.widget, _) => l10n.failureTitle('Ferret'),
  };

  static String body(
    ScriptingLocalizations l10n,
    ScriptRequestFailure failure,
  ) {
    final device = failure.deviceName;
    return switch ((failure.error, failure.request.command)) {
      ('not_connected', _) => l10n.failureNotConnected(device),
      ('unknown_device', _) => l10n.failureUnknownDevice(device),
      ('ambiguous_device', _) => l10n.failureAmbiguous(device),
      ('not_allowed', _) => l10n.failureNotAllowed(device),
      ('unknown_action', _) => l10n.failureUnknownAction(device),
      ('nothing_playing', _) => l10n.failureNothingPlaying(device),
      ('denied', 'lock') => l10n.failureLockOff(device),
      ('busy', _) => l10n.failureBusy(device),
      ('paused', _) => l10n.failurePaused,
      ('not_supported', _) => l10n.failureNotSupported(device),
      _ => l10n.failureOther,
    };
  }
}
