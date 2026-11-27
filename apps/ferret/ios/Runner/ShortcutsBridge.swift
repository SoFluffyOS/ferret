import Flutter
import UIKit
import WidgetKit

/// Carries Shortcuts, widget and control requests to Dart, which answers
/// them with the same commands as `ferret-cli`, and keeps the device list
/// Shortcuts offers and the widgets show.
///
/// Dart is the app's own engine while Ferret has a window. When it doesn't,
/// a request starts `IntentEngine`, which runs without one. Requests that
/// come before Dart is ready wait for it.
///
/// What Dart can call on the channel:
/// - `ready`: it answers requests from now on.
/// - `failed` `{error}`: the windowless engine couldn't start; `paused`
///   when the person paused Ferret.
/// - `setDevices` `[{id, name, connected, computer, seen_at}]`: the paired
///   devices.
/// - `awaitHeadlessStopped`: answers once no windowless engine runs, so the
///   app opens Ferret's settings and keys only after it let go.
final class ShortcutsBridge {
  static let shared = ShortcutsBridge()

  static let channelName = "io.sofluffy.ferret/shortcuts"
  static let devicesKey = "ferret.shortcuts.devices"
  private static let patience: TimeInterval = 20

  private struct Request {
    let id: Int
    let arguments: [String: Any]
    let done: ([String: Any]) -> Void
  }

  private var channel: FlutterMethodChannel?
  private var channelIsHeadless = false
  private var ready = false
  private var waiting: [Request] = []
  private var inFlight: [Int: Request] = [:]
  private var nextId = 0

  /// Listens to an engine: the app's own, or [headless] `IntentEngine`'s.
  /// The app's own takes over from a running `IntentEngine`, which stops
  /// right away.
  func attach(messenger: FlutterBinaryMessenger, headless: Bool = false) {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self, weak channel] call, result in
      self?.handle(call, from: channel, result: result)
    }
    failInFlight()
    self.channel = channel
    channelIsHeadless = headless
    ready = false
    guard !headless else { return }

    IntentEngine.shared.stop()
  }

  /// Forgets `IntentEngine`'s engine as it stops. What it was still
  /// answering gets `not_ready`.
  func detachHeadless() {
    guard channelIsHeadless else { return }

    failInFlight()
    channel = nil
    channelIsHeadless = false
    ready = false
  }

  /// `IntentEngine` has shut down: requests that came meanwhile start a
  /// new one.
  func headlessStopped() {
    guard !waiting.isEmpty else { return }

    startHeadlessIfNeeded()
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
        let request = Request(id: self.nextId, arguments: arguments, done: finish)
        self.nextId += 1
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.patience) {
          self.forget(request.id)
          finish(["ok": false, "error": "not_ready"])
          self.stopHeadlessWhenIdle()
        }
        guard self.ready, self.channel != nil else {
          self.waiting.append(request)
          self.startHeadlessIfNeeded()
          return
        }

        self.send(request)
      }
    }
    IntentLog.record(arguments: arguments, answer: answer, started: started)
    return answer
  }

  /// Starts `IntentEngine` when no engine listens. Not while Ferret is on
  /// the screen, as when a control opened it: its own engine is about to
  /// attach and take the waiting requests.
  private func startHeadlessIfNeeded() {
    guard channel == nil, UIApplication.shared.applicationState == .background else { return }

    IntentEngine.shared.start()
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
      if channelIsHeadless {
        IntentEngine.shared.markReady()
      }
      let pending = waiting
      waiting.removeAll()
      for request in pending {
        send(request)
      }
      result(nil)
    case "failed":
      guard let sender = sender, sender === channel, channelIsHeadless else {
        result(nil)
        return
      }

      var error = "not_ready"
      if (call.arguments as? [String: Any])?["error"] as? String == "paused" {
        error = "paused"
      }
      failWaiting(error: error)
      IntentEngine.shared.stop()
      result(nil)
    case "awaitHeadlessStopped":
      IntentEngine.shared.whenStopped { result(nil) }
    case "setDevices":
      guard let sender = sender, sender === channel else {
        result(nil)
        return
      }

      saveDevices(call.arguments as? [[String: Any]] ?? [])
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func saveDevices(_ entries: [[String: Any]]) {
    let devices = entries.compactMap { entry -> [String: String]? in
      guard let id = entry["id"] as? String, let name = entry["name"] as? String else { return nil }
      return ["id": id, "name": name]
    }
    UserDefaults.standard.set(devices, forKey: Self.devicesKey)
    let changed = WidgetSnapshot.saveDevices(entries.compactMap(WidgetSnapshot.Device.init(entry:)))
    guard changed else { return }

    WidgetCenter.shared.reloadAllTimelines()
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
    inFlight[request.id] = request
    channel.invokeMethod("run", arguments: request.arguments) { [weak self] answer in
      guard let self = self, self.inFlight.removeValue(forKey: request.id) != nil else { return }

      var result = answer as? [String: Any] ?? ["ok": false, "error": "failed"]
      result["place"] = place
      request.done(result)
      self.stopHeadlessWhenIdle()
    }
  }

  private func forget(_ id: Int) {
    waiting.removeAll { $0.id == id }
    inFlight[id] = nil
  }

  private func failInFlight() {
    let pending = inFlight.values
    inFlight.removeAll()
    for request in pending {
      request.done(["ok": false, "error": "not_ready"])
    }
  }

  private func stopHeadlessWhenIdle() {
    guard IntentEngine.shared.isRunning, channelIsHeadless, waiting.isEmpty, inFlight.isEmpty
    else { return }

    IntentEngine.shared.stopSoon()
  }
}
