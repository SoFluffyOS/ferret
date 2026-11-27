/// The extension's side of `WidgetActions`. The intents that call it are
/// `LiveActivityIntent`s, which iOS runs in the app's process, so these
/// never run here; they exist so the shared intents compile in both.
enum WidgetActions {
  static func sendClipboard(to deviceId: String?) async {}

  static func ring(_ deviceId: String) async {}

  static func lock(_ deviceId: String?) async {}

  static func playPause(_ deviceId: String?) async {}
}
