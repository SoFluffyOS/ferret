import UIKit
import WidgetKit

/// What the widgets' and controls' buttons do, in the app's process. The
/// widget extension has its own `WidgetActions`, which iOS never calls.
enum WidgetActions {
  /// Runs with Ferret on the screen, which opened for it: only there does
  /// iOS hand over what you copied.
  @MainActor
  static func sendClipboard(to deviceId: String?) async {
    guard let text = UIPasteboard.general.string, !text.isEmpty else {
      var message = "Nothing copied"
      if UIPasteboard.general.hasStrings {
        message = "Paste not allowed"
      }
      record(worked: false, message: message)
      IntentLog.record(
        arguments: ["command": "clipboard_send"],
        answer: ["ok": false, "error": "clipboard_unreadable", "place": "widget"],
        started: Date())
      return
    }

    var arguments: [String: Any] = ["command": "clipboard_send", "value": text]
    if let deviceId = deviceId {
      arguments["device"] = deviceId
    }
    let answer = await ShortcutsBridge.shared.run(arguments)
    record(answer, success: "Sent")
  }

  static func ring(_ deviceId: String) async {
    let answer = await ShortcutsBridge.shared.run(["command": "ring", "device": deviceId])
    record(answer, success: "Ringing")
  }

  static func lock(_ deviceId: String?) async {
    guard let device = deviceId ?? WidgetSnapshot.computer()?.id else {
      record(worked: false, message: "Not paired")
      return
    }

    let answer = await ShortcutsBridge.shared.run(["command": "lock", "device": device])
    record(answer, success: "Locked")
  }

  static func playPause(_ deviceId: String?) async {
    guard let device = deviceId ?? WidgetSnapshot.computer()?.id else {
      record(worked: false, message: "Not paired")
      return
    }

    let answer = await ShortcutsBridge.shared.run(
      ["command": "media", "device": device, "value": "toggle"])
    record(answer, success: "Done")
  }

  private static func record(_ answer: [String: Any], success: String) {
    guard answer["ok"] as? Bool == true else {
      record(worked: false, message: messageFor(answer["error"] ?? answer["result"]))
      return
    }

    record(worked: true, message: success)
  }

  private static func record(worked: Bool, message: String) {
    WidgetSnapshot.saveOutcome(.init(at: Date(), worked: worked, message: message))
    WidgetCenter.shared.reloadAllTimelines()
  }

  /// A few words for the widget, which looks them up in its own strings.
  private static func messageFor(_ error: Any?) -> String {
    switch error as? String {
    case "not_connected", "notConnected", "notLocal":
      return "Not connected"
    case "not_ready":
      return "Try again"
    case "paused":
      return "Paused"
    case "nothing_playing":
      return "Nothing playing"
    case "turned_off":
      return "Actions off there"
    case "denied":
      return "Turned off there"
    case "busy":
      return "Try again"
    case "unknown_device":
      return "Not paired"
    case "not_supported":
      return "Update Ferret there"
    default:
      return "Didn't work"
    }
  }
}
