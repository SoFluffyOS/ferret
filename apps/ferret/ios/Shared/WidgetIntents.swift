import AppIntents

// The buttons of Ferret's widgets and Control Center controls. These files
// are in both the app and the widget extension, as iOS requires, and each
// target has its own `WidgetActions`. A `LiveActivityIntent` runs in the
// app's process, not the extension's: there Ferret can start its engine
// and reach the network.

/// Sends what you copied to a device, or to every connected one.
@available(iOS 17.0, *)
struct WidgetSendClipboardIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Send Clipboard"
  static var isDiscoverable = false

  @Parameter(title: "Device")
  var deviceId: String?

  init() {}

  init(deviceId: String?) {
    self.deviceId = deviceId
  }

  func perform() async throws -> some IntentResult {
    await WidgetActions.sendClipboard(to: deviceId)
    return .result()
  }
}

/// Rings a device, even on silent.
@available(iOS 17.0, *)
struct WidgetRingIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Ring Device"
  static var isDiscoverable = false

  @Parameter(title: "Device")
  var deviceId: String

  init() {
    deviceId = ""
  }

  init(deviceId: String) {
    self.deviceId = deviceId
  }

  func perform() async throws -> some IntentResult {
    await WidgetActions.ring(deviceId)
    return .result()
  }
}

/// Locks a computer: the one given, else the one the widgets show.
@available(iOS 17.0, *)
struct WidgetLockIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Lock Computer"
  static var isDiscoverable = false

  @Parameter(title: "Device")
  var deviceId: String?

  init() {}

  init(deviceId: String?) {
    self.deviceId = deviceId
  }

  func perform() async throws -> some IntentResult {
    await WidgetActions.lock(deviceId)
    return .result()
  }
}

/// Plays or pauses on a computer: the one given, else the one the widgets
/// show.
@available(iOS 17.0, *)
struct WidgetPlayPauseIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Play or Pause"
  static var isDiscoverable = false

  @Parameter(title: "Device")
  var deviceId: String?

  init() {}

  init(deviceId: String?) {
    self.deviceId = deviceId
  }

  func perform() async throws -> some IntentResult {
    await WidgetActions.playPause(deviceId)
    return .result()
  }
}
