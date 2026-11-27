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
