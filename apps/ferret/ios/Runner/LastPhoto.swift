import Photos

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

    let data = try await imageData(of: asset)
    let resource = PHAssetResource.assetResources(for: asset).first
    let name = resource?.originalFilename ?? "Photo.jpg"
    let destination = folder.appendingPathComponent(name)
    try data.write(to: destination)
    return destination.path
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

  private static func imageData(of asset: PHAsset) async throws -> Data {
    let options = PHImageRequestOptions()
    options.isNetworkAccessAllowed = true
    options.deliveryMode = .highQualityFormat
    options.version = .current
    return try await withCheckedThrowingContinuation { continuation in
      PHImageManager.default().requestImageDataAndOrientation(for: asset, options: options) {
        data, _, _, _ in
        guard let data = data else {
          continuation.resume(throwing: Failure.unreadable)
          return
        }

        continuation.resume(returning: data)
      }
    }
  }
}
