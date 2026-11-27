import Flutter
import Foundation
import WidgetKit

/// Carries Shortcuts, widget and control requests to Dart, which answers
/// them with the same commands as `ferret-cli`, and keeps the device list
/// Shortcuts offers and the widgets show.
///
/// Dart is the app's own engine while Ferret has a window. When it doesn't,
/// a request starts `IntentEngine`, which runs without one. Requests that
/// come before Dart is ready wait for it.
final class ShortcutsBridge {
  static let shared = ShortcutsBridge()

  static let channelName = "io.sofluffy.ferret/shortcuts"
  static let devicesKey = "ferret.shortcuts.devices"
  private static let patience: TimeInterval = 20

  private struct Request {
    let arguments: [String: Any]
    let done: ([String: Any]) -> Void
  }

  private var channel: FlutterMethodChannel?
  private var channelIsHeadless = false
  private var ready = false
  private var waiting: [Request] = []
  private var unanswered = 0

  /// Listens to an engine: the app's own, or [headless] `IntentEngine`'s.
  /// The app's own takes over from a running `IntentEngine`.
  func attach(messenger: FlutterBinaryMessenger, headless: Bool = false) {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self, weak channel] call, result in
      self?.handle(call, from: channel, result: result)
    }
    self.channel = channel
    channelIsHeadless = headless
    ready = false
    guard !headless else { return }

    IntentEngine.shared.stopSoon()
  }

  /// Forgets `IntentEngine`'s engine as it stops.
  func detachHeadless() {
    guard channelIsHeadless else { return }

    channel = nil
    channelIsHeadless = false
    ready = false
  }

  /// Answers every waiting request with [error].
  func failWaiting(error: String) {
    let pending = waiting
    waiting.removeAll()
    for request in pending {
      request.done(["ok": false, "error": error])
    }
  }

  /// The paired devices as Dart last listed them: id and name.
  static func devices() -> [(id: String, name: String)] {
    let stored = UserDefaults.standard.array(forKey: devicesKey) as? [[String: String]] ?? []
    return stored.compactMap { entry in
      guard let id = entry["id"], let name = entry["name"] else { return nil }
      return (id: id, name: name)
    }
  }

  /// Asks Dart to run a command and waits for its answer. Starts
  /// `IntentEngine` when Ferret has no engine running.
  func run(_ arguments: [String: Any]) async -> [String: Any] {
    let started = Date()
    let answer: [String: Any] = await withCheckedContinuation { continuation in
      var finished = false
      let finish: ([String: Any]) -> Void = { answer in
        guard !finished else { return }
        finished = true
        continuation.resume(returning: answer)
      }

      DispatchQueue.main.async {
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.patience) {
          finish(["ok": false, "error": "not_ready"])
          self.stopHeadlessWhenIdle()
        }
        let request = Request(arguments: arguments, done: finish)
        guard self.ready, self.channel != nil else {
          self.waiting.append(request)
          guard self.channel == nil else { return }

          IntentEngine.shared.start()
          return
        }

        self.send(request)
      }
    }
    IntentLog.record(arguments: arguments, answer: answer, started: started)
    return answer
  }

  private func handle(
    _ call: FlutterMethodCall, from sender: FlutterMethodChannel?, result: @escaping FlutterResult
  ) {
    switch call.method {
    case "ready":
      guard let sender = sender, sender === channel else {
        result(nil)
        return
      }

      ready = true
      let pending = waiting
      waiting.removeAll()
      for request in pending {
        send(request)
      }
      result(nil)
    case "setDevices":
      let entries = call.arguments as? [[String: Any]] ?? []
      let devices = entries.compactMap { entry -> [String: String]? in
        guard let id = entry["id"] as? String, let name = entry["name"] as? String else { return nil }
        return ["id": id, "name": name]
      }
      UserDefaults.standard.set(devices, forKey: Self.devicesKey)
      WidgetSnapshot.saveDevices(entries.compactMap(WidgetSnapshot.Device.init(entry:)))
      WidgetCenter.shared.reloadAllTimelines()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func send(_ request: Request) {
    guard let channel = channel else {
      waiting.append(request)
      return
    }

    var place = "app"
    if channelIsHeadless {
      place = "background"
    }
    unanswered += 1
    channel.invokeMethod("run", arguments: request.arguments) { answer in
      self.unanswered -= 1
      var result = answer as? [String: Any] ?? ["ok": false, "error": "failed"]
      result["place"] = place
      request.done(result)
      self.stopHeadlessWhenIdle()
    }
  }

  private func stopHeadlessWhenIdle() {
    guard IntentEngine.shared.isRunning, waiting.isEmpty, unanswered == 0 else { return }

    IntentEngine.shared.stopSoon()
  }
}
