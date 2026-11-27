import Flutter
import UIKit

/// A Flutter engine with no window, for a shortcut, widget button or
/// Control Center control that runs while Ferret is closed.
///
/// It runs `intentMain` (`lib/intent_main.dart`): Ferret's engine with only
/// the features a request needs. Requests reach it through
/// `ShortcutsBridge`, and it stops a moment after the last answer, so
/// nothing stays connected in the background.
///
/// Only one engine holds Ferret's settings and keys at a time: a new one
/// waits until the last has shut down, and the app's own engine waits
/// (`whenStopped`) until this one is gone. When the app's engine comes,
/// this one first finishes what it was answering (`handOver`).
final class IntentEngine {
  static let shared = IntentEngine()

  private static let linger: TimeInterval = 2
  private static let shutdownPatience: TimeInterval = 3
  private static let readyPatience: TimeInterval = 10

  /// How long a hand-over may take from start to gone. The app waits at
  /// most 5 s (`HeadlessIntents.stopPatience`) before it opens the settings
  /// and keys anyway.
  private static let handOverPatience: TimeInterval = 4.5

  /// How much of `handOverPatience` the requests still answered here get.
  private static let answerPatience: TimeInterval = 2.5
  private static let leastShutdownPatience: TimeInterval = 0.5

  private var engine: FlutterEngine?
  private var control: FlutterMethodChannel?
  private var stopping: DispatchWorkItem?
  private var readyTimeout: DispatchWorkItem?
  private var finishShutdown: (() -> Void)?
  private var handOverBy: Date?
  private var stoppedWaiters: [() -> Void] = []
  private var backgroundTask: UIBackgroundTaskIdentifier = .invalid

  var isRunning: Bool {
    return engine != nil
  }

  private var isShuttingDown: Bool {
    return finishShutdown != nil
  }

  /// Starts the engine unless it runs already. While the last one still
  /// shuts down, `ShortcutsBridge` starts a new one once it's gone. Main
  /// thread only.
  func start() {
    stopping?.cancel()
    stopping = nil
    guard engine == nil, !isShuttingDown else { return }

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
    waitForReady()
  }

  /// Dart said it's ready.
  func markReady() {
    readyTimeout?.cancel()
    readyTimeout = nil
  }

  /// Calls `done` once no engine runs or shuts down here: right away when
  /// none does.
  func whenStopped(_ done: @escaping () -> Void) {
    guard engine != nil || isShuttingDown else {
      done()
      return
    }

    stoppedWaiters.append(done)
  }

  /// A request came while the engine lingers: it stays until that one is
  /// answered too. A hand-over keeps its deadline.
  func cancelStop() {
    guard handOverBy == nil else { return }

    stopping?.cancel()
    stopping = nil
  }

  /// The app's own engine took over. Requests this engine still answers
  /// ([busy]) get to finish, then it stops, all within `handOverPatience`:
  /// `ShortcutsBridge` calls `stop` once they're answered.
  func handOver(busy: Bool) {
    guard engine != nil else { return }

    readyTimeout?.cancel()
    readyTimeout = nil
    handOverBy = Date().addingTimeInterval(Self.handOverPatience)
    guard busy else {
      stop()
      return
    }

    stopping?.cancel()
    beginBackgroundTask()
    let work = DispatchWorkItem { [weak self] in
      self?.stop()
    }
    stopping = work
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.answerPatience, execute: work)
  }

  /// Stops the engine after a short wait, unless another request comes.
  /// iOS gets asked for the time to finish, since the request that started
  /// Ferret has usually ended by then.
  func stopSoon() {
    guard engine != nil, handOverBy == nil else { return }

    stopping?.cancel()
    beginBackgroundTask()
    let work = DispatchWorkItem { [weak self] in
      self?.stop()
    }
    stopping = work
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.linger, execute: work)
  }

  /// Asks Dart to say goodbye to the connected devices, then stops.
  /// Requests the engine was still answering get `not_ready`. Dart's last
  /// device list, which comes before its goodbye, still reaches the
  /// widgets.
  func stop() {
    stopping?.cancel()
    stopping = nil
    readyTimeout?.cancel()
    readyTimeout = nil
    guard let engine = engine else { return }

    self.engine = nil
    let control = self.control
    self.control = nil
    var patience = Self.shutdownPatience
    if let handOverBy = handOverBy {
      patience = min(patience, max(handOverBy.timeIntervalSinceNow, Self.leastShutdownPatience))
    }
    handOverBy = nil
    beginBackgroundTask()

    var finished = false
    let finish = { [weak self] in
      guard !finished else { return }
      finished = true
      engine.destroyContext()
      self?.didStop()
    }
    finishShutdown = finish
    ShortcutsBridge.shared.detachHeadless()
    DispatchQueue.main.asyncAfter(deadline: .now() + patience) { finish() }
    guard let control = control else {
      finish()
      return
    }

    control.invokeMethod("shutdown", arguments: nil) { _ in finish() }
  }

  private func didStop() {
    finishShutdown = nil
    endBackgroundTask()
    let waiters = stoppedWaiters
    stoppedWaiters.removeAll()
    for waiter in waiters {
      waiter()
    }
    ShortcutsBridge.shared.headlessStopped()
  }

  /// Gives up on an engine whose Dart never said it was ready.
  private func waitForReady() {
    let work = DispatchWorkItem { [weak self] in
      guard let self = self, self.engine != nil else { return }

      self.readyTimeout = nil
      ShortcutsBridge.shared.failWaiting(error: "not_ready")
      self.stop()
    }
    readyTimeout = work
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.readyPatience, execute: work)
  }

  private func beginBackgroundTask() {
    guard backgroundTask == .invalid else { return }

    backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "Ferret request") {
      [weak self] in
      self?.expire()
    }
  }

  /// iOS wants its time back: the engine goes at once, without waiting for
  /// Dart's goodbye, and the task ends before this returns.
  private func expire() {
    ShortcutsBridge.shared.failWaiting(error: "not_ready")
    stop()
    finishShutdown?()
    endBackgroundTask()
  }

  private func endBackgroundTask() {
    guard backgroundTask != .invalid else { return }

    UIApplication.shared.endBackgroundTask(backgroundTask)
    backgroundTask = .invalid
  }
}
