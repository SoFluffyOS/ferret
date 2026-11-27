import Foundation
import WidgetKit

/// The extension's side of `WidgetActions`. iOS runs the intents that call
/// it in the app's process, so these should never run. If iOS ever runs
/// one here, the widget says to open Ferret instead of doing nothing.
enum WidgetActions {
  static func sendClipboard(to deviceId: String?) async {
    openFerret()
  }

  static func ring(_ deviceId: String) async {
    openFerret()
  }

  static func lock(_ deviceId: String?) async {
    openFerret()
  }

  static func playPause(_ deviceId: String?) async {
    openFerret()
  }

  private static func openFerret() {
    WidgetSnapshot.saveOutcome(.init(at: Date(), worked: false, message: "Open Ferret"))
    WidgetCenter.shared.reloadAllTimelines()
  }
}
