import Foundation
import os

/// Writes down how long each Shortcuts, widget or control request took, for
/// tuning what runs while Ferret is closed: the command, whether it worked,
/// where it ran, and the time spent starting, connecting and sending.
/// Never what was sent, nor to which device.
///
/// Lines go to the system log (Console.app, subsystem `io.sofluffy.ferret`,
/// category `intents`) and to `Intents/timings.log` in the App Group.
enum IntentLog {
  private static let logger = Logger(subsystem: "io.sofluffy.ferret", category: "intents")
  private static let maxBytes = 64 * 1024

  static func record(arguments: [String: Any], answer: [String: Any], started: Date) {
    let command = arguments["command"] as? String ?? "?"
    let outcome = outcomeOf(answer)
    let place = answer["place"] as? String ?? "-"
    let timings = answer["timings"] as? [String: Any] ?? [:]
    let total = Int(Date().timeIntervalSince(started) * 1000)
    let line =
      "\(ISO8601DateFormatter().string(from: Date())) \(command) \(outcome) place=\(place)"
      + " total_ms=\(total) boot_ms=\(timings["boot_ms"] ?? "-")"
      + " connect_ms=\(timings["connect_ms"] ?? "-") command_ms=\(timings["command_ms"] ?? "-")"
    logger.info("\(line, privacy: .public)")
    append(line)
  }

  private static func outcomeOf(_ answer: [String: Any]) -> String {
    guard answer["ok"] as? Bool == true else {
      return "failed:\(answer["error"] ?? answer["result"] ?? "?")"
    }

    return "ok"
  }

  private static func append(_ line: String) {
    guard
      let group = Bundle.main.object(forInfoDictionaryKey: "FerretShareGroup") as? String,
      let container = FileManager.default.containerURL(
        forSecurityApplicationGroupIdentifier: group)
    else { return }

    let folder = container.appendingPathComponent("Intents", isDirectory: true)
    let file = folder.appendingPathComponent("timings.log")
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    let size = (try? FileManager.default.attributesOfItem(atPath: file.path)[.size] as? Int) ?? 0
    if size > maxBytes {
      try? FileManager.default.removeItem(at: file)
    }

    guard let data = (line + "\n").data(using: .utf8) else { return }
    guard let handle = try? FileHandle(forWritingTo: file) else {
      try? data.write(to: file)
      return
    }

    defer { try? handle.close() }
    _ = try? handle.seekToEnd()
    try? handle.write(contentsOf: data)
  }
}
