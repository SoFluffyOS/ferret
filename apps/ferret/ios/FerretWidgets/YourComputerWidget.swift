import AppIntents
import SwiftUI
import WidgetKit

/// Your computer at a glance: its name, whether it was connected when
/// Ferret last looked, and buttons to send what you copied or ring it.
struct YourComputerWidget: Widget {
  static let kind = "io.sofluffy.ferret.YourComputer"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: Self.kind, provider: YourComputerProvider()) { entry in
      YourComputerView(entry: entry)
        .containerBackground(.fill.tertiary, for: .widget)
    }
    .configurationDisplayName("Your Computer")
    .description("Send what you copied, lock it, or ring it.")
    .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
  }
}

struct YourComputerEntry: TimelineEntry {
  let date: Date
  let computer: WidgetSnapshot.Device?
  let outcome: WidgetSnapshot.Outcome?
}

/// Reads what Ferret last wrote. The app reloads the widget whenever that
/// changes, so the timeline only needs to drop a button's outcome after a
/// minute, and to move "Seen 5 min ago" along while the computer is away.
struct YourComputerProvider: TimelineProvider {
  private static let outcomeShown: TimeInterval = 60
  private static let seenStep: TimeInterval = 15 * 60
  private static let seenSteps = 16

  func placeholder(in context: Context) -> YourComputerEntry {
    YourComputerEntry(date: Date(), computer: nil, outcome: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (YourComputerEntry) -> Void) {
    completion(current(at: Date()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<YourComputerEntry>) -> Void) {
    let now = Date()
    let entry = current(at: now)
    var dates: [Date] = []
    if let outcome = entry.outcome {
      dates.append(outcome.at.addingTimeInterval(Self.outcomeShown))
    }
    let seenShown = entry.computer.map { !$0.connected && $0.seenAt != nil } ?? false
    guard seenShown else {
      let later = dates.map { current(at: $0) }
      completion(Timeline(entries: [entry] + later, policy: .never))
      return
    }

    for step in 1...Self.seenSteps {
      dates.append(now.addingTimeInterval(Self.seenStep * Double(step)))
    }
    let later = dates.sorted().map { current(at: $0) }
    completion(Timeline(entries: [entry] + later, policy: .atEnd))
  }

  private func current(at date: Date) -> YourComputerEntry {
    let outcome = WidgetSnapshot.outcome().flatMap { outcome -> WidgetSnapshot.Outcome? in
      guard date.timeIntervalSince(outcome.at) < Self.outcomeShown else { return nil }

      return outcome
    }
    return YourComputerEntry(date: date, computer: WidgetSnapshot.computer(), outcome: outcome)
  }
}

struct YourComputerView: View {
  let entry: YourComputerEntry

  @Environment(\.widgetFamily) private var family

  var body: some View {
    guard let computer = entry.computer else {
      return AnyView(
        VStack(alignment: .leading, spacing: 4) {
          Image(systemName: "laptopcomputer")
            .font(.title2)
          Text("Pair a computer in Ferret.")
            .font(.footnote)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading))
    }

    guard family != .accessoryRectangular else {
      return AnyView(
        VStack(alignment: .leading) {
          Text(computer.name).font(.headline).lineLimit(1)
          state(of: computer)
        }
        .frame(maxWidth: .infinity, alignment: .leading))
    }

    return AnyView(
      VStack(alignment: .leading, spacing: 8) {
        Image(systemName: "laptopcomputer")
          .font(.title3)
          .foregroundStyle(.tint)
        VStack(alignment: .leading, spacing: 2) {
          Text(computer.name)
            .font(.headline)
            .lineLimit(1)
          state(of: computer)
        }
        Spacer(minLength: 0)
        buttons(for: computer)
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading))
  }

  /// "5 min ago" as of the entry's own time: WidgetKit may draw future
  /// entries ahead of time, so the clock at drawing time would be wrong.
  private static func relative(_ date: Date, to now: Date) -> String {
    let formatter = RelativeDateTimeFormatter()
    formatter.dateTimeStyle = .named
    formatter.unitsStyle = .short
    return formatter.localizedString(for: date, relativeTo: now)
  }

  @ViewBuilder
  private func state(of computer: WidgetSnapshot.Device) -> some View {
    if let outcome = entry.outcome {
      Label(LocalizedStringKey(outcome.message), systemImage: symbol(worked: outcome.worked))
        .font(.caption)
        .foregroundStyle(.secondary)
    } else if computer.connected {
      Text("Connected")
        .font(.caption)
        .foregroundStyle(.secondary)
    } else if let seenAt = computer.seenAt {
      Text("Seen \(Self.relative(seenAt, to: entry.date))")
        .font(.caption)
        .foregroundStyle(.secondary)
    } else {
      Text("Not connected")
        .font(.caption)
        .foregroundStyle(.secondary)
    }
  }

  private func symbol(worked: Bool) -> String {
    guard worked else { return "exclamationmark.circle" }

    return "checkmark.circle"
  }

  @ViewBuilder
  private func buttons(for computer: WidgetSnapshot.Device) -> some View {
    HStack(spacing: 8) {
      Button(intent: WidgetSendClipboardIntent(deviceId: computer.id)) {
        Label("Send", systemImage: "doc.on.clipboard")
          .frame(maxWidth: .infinity)
      }
      if family == .systemMedium {
        Button(intent: WidgetLockIntent(deviceId: computer.id)) {
          Label("Lock", systemImage: "lock")
            .frame(maxWidth: .infinity)
        }
        Button(intent: WidgetRingIntent(deviceId: computer.id)) {
          Label("Ring", systemImage: "bell.and.waves.left.and.right")
            .frame(maxWidth: .infinity)
        }
      }
    }
    .font(.caption.weight(.semibold))
    .buttonStyle(.bordered)
    .tint(Color(red: 0.89, green: 0.60, blue: 0.20))
  }
}
