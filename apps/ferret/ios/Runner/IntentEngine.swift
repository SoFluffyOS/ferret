import Flutter
import UIKit

/// A Flutter engine with no window, for a shortcut, widget button or
/// Control Center control that runs while Ferret is closed.
///
/// It runs `intentMain` (`lib/intent_main.dart`): Ferret's engine with only
/// the features a request needs, dialing paired devices at their last
/// address. Requests reach it through `ShortcutsBridge`, and it stops a
/// moment after the last answer, so nothing stays connected in the
/// background.
final class IntentEngine {
  static let shared = IntentEngine()

  private static let linger: TimeInterval = 2
  private static let shutdownPatience: TimeInterval = 3

  private var engine: FlutterEngine?
  private var control: FlutterMethodChannel?
  private var stopping: DispatchWorkItem?
  private var backgroundTask: UIBackgroundTaskIdentifier = .invalid

  var isRunning: Bool {
    return engine != nil
  }

  /// Starts the engine unless it runs already. Main thread only.
  func start() {
    stopping?.cancel()
    stopping = nil
    guard engine == nil else { return }

    let engine = FlutterEngine(name: "intents", project: nil, allowHeadlessExecution: true)
    guard engine.run(withEntrypoint: "intentMain", libraryURI: "package:ferret/intent_main.dart")
    else {
      ShortcutsBridge.shared.failWaiting(error: "not_ready")
      return
    }

    GeneratedPluginRegistrant.register(with: engine)
    guard let registrar = engine.registrar(forPlugin: "FerretShortcuts") else {
      engine.destroyContext()
      ShortcutsBridge.shared.failWaiting(error: "not_ready")
      return
    }

    self.engine = engine
    control = FlutterMethodChannel(
      name: ShortcutsBridge.channelName, binaryMessenger: registrar.messenger())
    ShortcutsBridge.shared.attach(messenger: registrar.messenger(), headless: true)
  }

  /// Stops the engine after a short wait, unless another request comes.
  /// iOS gets asked for the time to finish, since the request that started
  /// Ferret has usually ended by then.
  func stopSoon() {
    guard engine != nil else { return }

    stopping?.cancel()
    beginBackgroundTask()
    let work = DispatchWorkItem { [weak self] in
      self?.stop()
    }
    stopping = work
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.linger, execute: work)
  }

  /// Asks Dart to say goodbye to the connected devices, then stops.
  func stop() {
    stopping?.cancel()
    stopping = nil
    guard let engine = engine else {
      endBackgroundTask()
      return
    }

    self.engine = nil
    let control = self.control
    self.control = nil
    ShortcutsBridge.shared.detachHeadless()

    var finished = false
    let finish = { [weak self] in
      guard !finished else { return }
      finished = true
      engine.destroyContext()
      self?.endBackgroundTask()
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.shutdownPatience) { finish() }
    guard let control = control else {
      finish()
      return
    }

    control.invokeMethod("shutdown", arguments: nil) { _ in finish() }
  }

  private func beginBackgroundTask() {
    guard backgroundTask == .invalid else { return }

    backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "Ferret request") {
      [weak self] in
      self?.stop()
    }
  }

  private func endBackgroundTask() {
    guard backgroundTask != .invalid else { return }

    UIApplication.shared.endBackgroundTask(backgroundTask)
    backgroundTask = .invalid
  }
}
