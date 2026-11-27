import AppIntents

// The buttons of Ferret's widgets and Control Center controls. These files
// are in both the app and the widget extension, as iOS requires, and each
// target has its own `WidgetActions`. A `LiveActivityIntent` or
// `AudioPlaybackIntent` runs in the app's process, not the extension's, and
// so does an intent that opens the app: there Ferret can start its engine
// and reach the network.
//
// Lock and Ring are `LiveActivityIntent`s although they start no Live
// Activity: it's the one kind of intent that runs in the app's process
// without opening it. App Review may question that.

/// Sends what you copied to a device, or to every connected one. iOS
/// doesn't hand the clipboard to an app in the background, so this opens
/// Ferret for a moment and sends from there. It needs the phone unlocked:
/// what you copied may be private.
@available(iOS 17.0, *)
struct WidgetSendClipboardIntent: AppIntent {
  static var title: LocalizedStringResource = "Send Clipboard"
  static var isDiscoverable = false
  static var openAppWhenRun = true
  static var authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication

  @Parameter(title: "Device")
  var deviceId: String?

  init() {}

  init(deviceId: String?) {
    self.deviceId = deviceId
  }

  @MainActor
  func perform() async throws -> some IntentResult {
    await WidgetActions.sendClipboard(to: deviceId)
    return .result()
  }
}

/// Rings a device, even on silent. Works from the lock screen: ringing your
/// own device gives nothing away.
@available(iOS 17.0, *)
struct WidgetRingIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Ring Device"
  static var isDiscoverable = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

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

/// Locks a computer: the one given, else the one the widgets show. Works
/// from the lock screen: locking can only make the computer safer.
@available(iOS 17.0, *)
struct WidgetLockIntent: LiveActivityIntent {
  static var title: LocalizedStringResource = "Lock Computer"
  static var isDiscoverable = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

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
/// show. Works from the lock screen, like the system's own play button.
@available(iOS 17.0, *)
struct WidgetPlayPauseIntent: AudioPlaybackIntent {
  static var title: LocalizedStringResource = "Play or Pause"
  static var isDiscoverable = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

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
