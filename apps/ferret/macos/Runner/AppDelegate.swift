import Cocoa
import FlutterMacOS
import ferret_menubar

@main
class AppDelegate: FlutterAppDelegate {
  // A menubar app: closing the popover or the window must not quit.
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return false
  }

  // A click on the Dock icon brings Ferret's open windows to the front,
  // and opens the main window only when none is open.
  override func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
    FerretMenubarPlugin.reopen()
    return false
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
