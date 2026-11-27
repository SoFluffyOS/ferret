import ActivityKit
import SwiftUI
import WidgetKit

/// The Lock Screen and Dynamic Island while files go to a computer in the
/// background: which file, how many, and how far along.
@available(iOS 16.2, *)
struct TransferLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: TransferActivityAttributes.self) { context in
      TransferLockScreenView(attributes: context.attributes, state: context.state)
        .padding(16)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) {
          TransferSymbol(phase: context.state.phase)
            .font(.title2)
        }
        DynamicIslandExpandedRegion(.trailing) {
          TransferPercent(state: context.state)
            .font(.headline)
        }
        DynamicIslandExpandedRegion(.bottom) {
          VStack(alignment: .leading, spacing: 6) {
            TransferTitle(attributes: context.attributes, state: context.state)
            ProgressView(value: context.state.progress)
          }
        }
      } compactLeading: {
        TransferSymbol(phase: context.state.phase)
      } compactTrailing: {
        TransferPercent(state: context.state)
      } minimal: {
        ProgressView(value: context.state.progress)
          .progressViewStyle(.circular)
      }
    }
  }
}

@available(iOS 16.2, *)
private struct TransferLockScreenView: View {
  let attributes: TransferActivityAttributes
  let state: TransferActivityAttributes.ContentState

  var body: some View {
    HStack(spacing: 12) {
      TransferSymbol(phase: state.phase)
        .font(.title2)
      VStack(alignment: .leading, spacing: 6) {
        TransferTitle(attributes: attributes, state: state)
        ProgressView(value: state.progress)
        TransferDetail(state: state)
          .font(.caption)
          .foregroundStyle(.secondary)
      }
    }
  }
}

@available(iOS 16.2, *)
private struct TransferTitle: View {
  let attributes: TransferActivityAttributes
  let state: TransferActivityAttributes.ContentState

  var body: some View {
    VStack(alignment: .leading, spacing: 2) {
      switch state.phase {
      case .sending:
        Text("Sending to \(attributes.deviceName)")
          .font(.headline)
      case .sent:
        Text("Sent to \(attributes.deviceName)")
          .font(.headline)
      case .stopped, .expired:
        Text("Not sent to \(attributes.deviceName)")
          .font(.headline)
      }
      Text(state.fileName)
        .font(.subheadline)
        .lineLimit(1)
        .truncationMode(.middle)
        .privacySensitive()
    }
  }
}

/// How many files are done, or why the rest won't go.
@available(iOS 16.2, *)
private struct TransferDetail: View {
  let state: TransferActivityAttributes.ContentState

  var body: some View {
    switch state.phase {
    case .expired:
      Text("Waited too long. Send it again.")
    case .sending, .sent, .stopped:
      Text("\(state.filesDone) of \(state.fileCount) files")
    }
  }
}

@available(iOS 16.2, *)
private struct TransferPercent: View {
  let state: TransferActivityAttributes.ContentState

  var body: some View {
    Text(state.progress, format: .percent.precision(.fractionLength(0)))
      .monospacedDigit()
  }
}

@available(iOS 16.2, *)
private struct TransferSymbol: View {
  let phase: TransferPhase

  var body: some View {
    switch phase {
    case .sending:
      Image(systemName: "arrow.up.circle")
    case .sent:
      Image(systemName: "checkmark.circle")
    case .stopped, .expired:
      Image(systemName: "exclamationmark.circle")
    }
  }
}
