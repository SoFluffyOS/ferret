import Foundation

/// Where Ferret keeps copies of files a background upload sends: in
/// Application Support, which iOS never clears on its own (unlike tmp),
/// so a long upload still finds its file. `BackgroundUploader` removes a
/// copy once its upload ended, and anything a day old goes at launch.
enum UploadStaging {
  private static let maxAge: TimeInterval = 24 * 60 * 60

  static var root: URL? {
    guard
      let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        .first
    else { return nil }

    return support.appendingPathComponent("Uploads", isDirectory: true)
  }

  /// A new folder for one request's copies.
  static func makeFolder() throws -> URL {
    guard let root = root else { throw CocoaError(.fileNoSuchFile) }

    let folder = root.appendingPathComponent(UUID().uuidString, isDirectory: true)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    var excluded = root
    try? excluded.setResourceValues(values)
    return folder
  }

  /// Removes the copy at `path` and its folder, if Ferret made it.
  static func remove(_ path: String) {
    guard let root = root, path.hasPrefix(root.path + "/") else { return }

    let folder = URL(fileURLWithPath: path).deletingLastPathComponent()
    try? FileManager.default.removeItem(at: folder)
  }

  /// Removes `folder` and the copies in it, if Ferret made it.
  static func removeFolder(_ folder: URL) {
    guard let root = root, folder.standardizedFileURL.path.hasPrefix(root.path + "/") else {
      return
    }

    try? FileManager.default.removeItem(at: folder)
  }

  /// Removes copies a day old, left by an upload that never ended.
  static func sweep() {
    guard let root = root,
      let folders = try? FileManager.default.contentsOfDirectory(
        at: root, includingPropertiesForKeys: [.creationDateKey])
    else { return }

    let cutoff = Date().addingTimeInterval(-maxAge)
    for folder in folders {
      let created = (try? folder.resourceValues(forKeys: [.creationDateKey]).creationDate) ?? .distantPast
      guard created < cutoff else { continue }

      try? FileManager.default.removeItem(at: folder)
    }
  }
}
