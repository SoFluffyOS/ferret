import Cocoa
import CoreVideo
import FlutterMacOS
import sofluffy_texture

/// Shows a mirrored phone screen: H.264 decoded with VideoToolbox into a
/// Flutter texture, the picture on it saved to a file, full screen for the
/// window Flutter is in, and the phone's sound played here. Also lends
/// this Mac's desktop to another device as an extra display.
public class FerretMirroringPlugin: NSObject, FlutterPlugin, MirrorDecoderHostApi {
  private let registrar: FlutterPluginRegistrar
  private let flutterApi: MirrorDecoderFlutterApi
  /// One decoder per texture, so every window plays its own feed.
  private var decoders: [Int64: Decoding] = [:]
  private let audioSink = MirrorAudioSink()
  private var displayCapture: DisplayCapture?

  private struct Decoding {
    let texture: OpaquePointer
    let decoder: H264Decoder
  }

  init(registrar: FlutterPluginRegistrar) {
    self.registrar = registrar
    flutterApi = MirrorDecoderFlutterApi(binaryMessenger: registrar.messenger)
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = FerretMirroringPlugin(registrar: registrar)
    MirrorDecoderHostApiSetup.setUp(binaryMessenger: registrar.messenger, api: instance)
    MirrorAudioHostApiSetup.setUp(binaryMessenger: registrar.messenger, api: instance.audioSink)
    let displayCapture = DisplayCapture(binaryMessenger: registrar.messenger)
    instance.displayCapture = displayCapture
    DisplayCaptureHostApiSetup.setUp(binaryMessenger: registrar.messenger, api: displayCapture)
  }

  func create() throws -> Int64 {
    guard let texture = sft_texture_create(registrar.textures, nil, nil) else {
      throw PigeonError(code: "no_texture", message: "Flutter refused the texture", details: nil)
    }

    let id = sft_texture_id(texture)
    let api = flutterApi
    let decoder = H264Decoder(
      texture: texture,
      onPicture: { width, height, ptsUs in
        Task { @MainActor in
          try? await api.onDecoded(
            textureId: id, ptsUs: ptsUs, width: Int64(width), height: Int64(height))
        }
      },
      onError: { status in
        Task { @MainActor in
          try? await api.onDecodeError(textureId: id, status: Int64(status))
        }
      })
    decoders[id] = Decoding(texture: texture, decoder: decoder)
    return id
  }

  func configure(textureId: Int64, sps: FlutterStandardTypedData, pps: FlutterStandardTypedData)
    throws
  {
    guard let decoder = decoders[textureId]?.decoder else {
      throw PigeonError(code: "no_decoder", message: "Call create first", details: nil)
    }

    let status = decoder.configure(sps: sps.data, pps: pps.data)
    guard status == noErr else {
      throw PigeonError(
        code: "bad_config", message: "VideoToolbox refused the stream (\(status))", details: nil)
    }
  }

  func decode(textureId: Int64, data: FlutterStandardTypedData, ptsUs: Int64, keyframe: Bool)
    throws
  {
    decoders[textureId]?.decoder.decode(data: data.data, ptsUs: ptsUs, keyframe: keyframe)
  }

  func dispose(textureId: Int64) throws {
    guard let decoding = decoders.removeValue(forKey: textureId) else {
      return
    }

    decoding.decoder.invalidate()
    sft_texture_dispose(decoding.texture)
  }

  func savePicture(textureId: Int64, path: String) async throws -> Bool {
    guard let picture = decoders[textureId]?.decoder.picture() else {
      return false
    }

    // Reading the pixels back and packing them takes a moment: not on the
    // thread that draws.
    return await withCheckedContinuation { continuation in
      DispatchQueue.global(qos: .userInitiated).async {
        let saved = PictureFile.writePNG(picture, to: URL(fileURLWithPath: path))
        continuation.resume(returning: saved)
      }
    }
  }

  func canFullScreen() throws -> Bool {
    guard let window = registrar.view?.window else {
      return false
    }

    // The menubar popover is a window too, but one that can't go full screen.
    return window.styleMask.contains(.resizable) && window.styleMask.contains(.titled)
  }

  func isFullScreen() throws -> Bool {
    registrar.view?.window?.styleMask.contains(.fullScreen) ?? false
  }

  func setFullScreen(fullScreen: Bool) throws {
    guard try canFullScreen(), let window = registrar.view?.window else {
      return
    }

    if window.styleMask.contains(.fullScreen) == fullScreen {
      return
    }

    window.collectionBehavior.insert(.fullScreenPrimary)
    window.toggleFullScreen(nil)
  }
}
