import ActivityKit
import Foundation

/// Where a background upload to a computer stands.
enum TransferPhase: String, Codable, Hashable {
  case sending
  case sent
  case stopped
  /// Started again while Ferret was in the background, and by the time
  /// iOS sent it the computer no longer waited for it.
  case expired
}

/// A file upload to one of your computers, as its Live Activity shows it.
/// Only names, counts and bytes: never what is in the files. Built into
/// both the app, which starts and updates it, and the widget extension,
/// which draws it.
@available(iOS 16.2, *)
struct TransferActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var phase: TransferPhase
    /// The file on its way, or the last one when everything is sent.
    var fileName: String
    var filesDone: Int
    var fileCount: Int
    var bytesSent: Int64
    var totalBytes: Int64

    var progress: Double {
      if phase == .sent {
        return 1
      }
      guard totalBytes > 0 else { return 0 }
      return min(1, Double(bytesSent) / Double(totalBytes))
    }
  }

  /// The upload session on the computer, to find this activity again after
  /// iOS relaunched the app for the upload.
  var sessionId: String
  var deviceName: String
}
