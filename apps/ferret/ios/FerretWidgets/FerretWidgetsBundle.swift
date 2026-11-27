import SwiftUI
import WidgetKit

@main
struct FerretWidgetsBundle: WidgetBundle {
  var body: some Widget {
    YourComputerWidget()
    SendClipboardControl()
    LockComputerControl()
    PlayPauseControl()
    TransferLiveActivity()
  }
}
