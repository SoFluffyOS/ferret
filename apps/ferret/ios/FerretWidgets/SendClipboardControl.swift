import AppIntents
import SwiftUI
import WidgetKit

/// Control Center, the lock screen and the Action Button: sends what you
/// copied to every connected device.
struct SendClipboardControl: ControlWidget {
  static let kind = "io.sofluffy.ferret.SendClipboard"

  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: Self.kind) {
      ControlWidgetButton(action: WidgetSendClipboardIntent()) {
        Label("Send Clipboard", systemImage: "doc.on.clipboard")
      }
    }
    .displayName("Send Clipboard")
    .description("Sends what you copied to your connected devices.")
  }
}

/// Locks the computer the widgets show.
struct LockComputerControl: ControlWidget {
  static let kind = "io.sofluffy.ferret.LockComputer"

  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: Self.kind) {
      ControlWidgetButton(action: WidgetLockIntent()) {
        Label("Lock Computer", systemImage: "lock.laptopcomputer")
      }
    }
    .displayName("Lock Computer")
    .description("Locks your computer's screen.")
  }
}

/// Plays or pauses on the computer the widgets show.
struct PlayPauseControl: ControlWidget {
  static let kind = "io.sofluffy.ferret.PlayPause"

  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: Self.kind) {
      ControlWidgetButton(action: WidgetPlayPauseIntent()) {
        Label("Play or Pause", systemImage: "playpause")
      }
    }
    .displayName("Play or Pause")
    .description("Plays or pauses music or video on your computer.")
  }
}
