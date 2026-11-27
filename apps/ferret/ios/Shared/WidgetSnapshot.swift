import Foundation

/// What the widgets and controls know, as Ferret last wrote it to the App
/// Group: the paired devices, whether each was connected, and how the last
/// button press went. Names and states only, never anything that was sent.
enum WidgetSnapshot {
  /// One paired device.
  struct Device: Codable, Identifiable {
    let id: String
    let name: String
    let connected: Bool
    let computer: Bool
    let seenAt: Date?

    /// Reads one entry of the list Dart shares with `setDevices`.
    init?(entry: [String: Any]) {
      guard let id = entry["id"] as? String, let name = entry["name"] as? String else {
        return nil
      }

      self.id = id
      self.name = name
      connected = entry["connected"] as? Bool ?? false
      computer = entry["computer"] as? Bool ?? false
      seenAt = (entry["seen_at"] as? NSNumber).map {
        Date(timeIntervalSince1970: $0.doubleValue / 1000)
      }
    }
  }

  /// How the last widget or control press went.
  struct Outcome: Codable {
    let at: Date
    let worked: Bool

    /// A few words for the widget, such as "Sent" or "Not connected".
    let message: String
  }

  static let devicesKey = "ferret.widgets.devices"
  static let outcomeKey = "ferret.widgets.outcome"

  private static var defaults: UserDefaults? {
    guard let group = Bundle.main.object(forInfoDictionaryKey: "FerretShareGroup") as? String
    else { return nil }

    return UserDefaults(suiteName: group)
  }

  /// Keeps `devices` for the widgets. Returns whether that changed what
  /// they show, so they reload only then.
  @discardableResult
  static func saveDevices(_ devices: [Device]) -> Bool {
    let encoder = JSONEncoder()
    encoder.outputFormatting = .sortedKeys
    guard let data = try? encoder.encode(devices) else { return false }
    guard defaults?.data(forKey: devicesKey) != data else { return false }

    defaults?.set(data, forKey: devicesKey)
    return true
  }

  static func devices() -> [Device] {
    guard let data = defaults?.data(forKey: devicesKey),
      let devices = try? JSONDecoder().decode([Device].self, from: data)
    else { return [] }

    return devices
  }

  static func saveOutcome(_ outcome: Outcome) {
    guard let data = try? JSONEncoder().encode(outcome) else { return }

    defaults?.set(data, forKey: outcomeKey)
  }

  static func outcome() -> Outcome? {
    guard let data = defaults?.data(forKey: outcomeKey) else { return nil }

    return try? JSONDecoder().decode(Outcome.self, from: data)
  }

  /// The computer a widget shows: a connected one first, then the one seen
  /// last.
  static func computer() -> Device? {
    let computers = devices().filter { $0.computer }
    if let connected = computers.first(where: { $0.connected }) {
      return connected
    }

    return computers.max { ($0.seenAt ?? .distantPast) < ($1.seenAt ?? .distantPast) }
  }
}
