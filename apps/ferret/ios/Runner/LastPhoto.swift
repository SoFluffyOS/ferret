import Photos
import UniformTypeIdentifiers

/// The newest photo or screenshot in the library, copied out for sending.
enum LastPhoto {
  enum Failure: Error {
    case noAccess
    case none
    case unreadable
  }

  /// Copies the newest photo into `folder` and returns its path. Asks for
  /// access the first time; a photo kept only in iCloud is downloaded.
  static func copy(into folder: URL) async throws -> String {
    guard await hasAccess() else { throw Failure.noAccess }

    let options = PHFetchOptions()
    options.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
    options.fetchLimit = 1
    guard let asset = PHAsset.fetchAssets(with: .image, options: options).firstObject else {
      throw Failure.none
    }

    let image = try await imageData(of: asset)
    let resource = PHAssetResource.assetResources(for: asset).first
    let destination = folder.appendingPathComponent(
      name(original: resource?.originalFilename, type: image.type))
    try image.data.write(to: destination)
    return destination.path
  }

  /// The photo's own name, with the extension of what Photos handed over:
  /// an edited HEIC photo can come back as a JPEG.
  private static func name(original: String?, type: String?) -> String {
    var base = ((original ?? "") as NSString).deletingPathExtension
    if base.isEmpty {
      base = "Photo"
    }
    let fallback = ((original ?? "Photo.jpg") as NSString).pathExtension
    var ext = type.flatMap { UTType($0)?.preferredFilenameExtension } ?? fallback
    if ext.isEmpty {
      ext = "jpg"
    }

    return "\(base).\(ext)"
  }

  private static func hasAccess() async -> Bool {
    switch PHPhotoLibrary.authorizationStatus(for: .readWrite) {
    case .authorized, .limited:
      return true
    case .notDetermined:
      let status = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
      return status == .authorized || status == .limited
    default:
      return false
    }
  }

  private static func imageData(of asset: PHAsset) async throws -> (data: Data, type: String?) {
    let options = PHImageRequestOptions()
    options.isNetworkAccessAllowed = true
    options.deliveryMode = .highQualityFormat
    options.version = .current
    return try await withCheckedThrowingContinuation { continuation in
      PHImageManager.default().requestImageDataAndOrientation(for: asset, options: options) {
        data, type, _, _ in
        guard let data = data else {
          continuation.resume(throwing: Failure.unreadable)
          return
        }

        continuation.resume(returning: (data, type))
      }
    }
  }
}
