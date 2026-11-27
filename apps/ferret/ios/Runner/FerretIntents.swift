import AppIntents
import UIKit

/// One of your paired devices, as Shortcuts offers it.
@available(iOS 16.0, *)
struct FerretDeviceEntity: AppEntity {
  static var typeDisplayRepresentation: TypeDisplayRepresentation = "Device"
  static var defaultQuery = FerretDeviceQuery()

  var id: String
  var name: String

  var displayRepresentation: DisplayRepresentation { DisplayRepresentation(title: "\(name)") }
}

/// Offers the paired devices, but not while the phone is locked: Siri
/// would read their names to whoever holds it.
@available(iOS 16.0, *)
struct FerretDeviceQuery: EntityQuery {
  func entities(for identifiers: [String]) async throws -> [FerretDeviceEntity] {
    ShortcutsBridge.devices()
      .filter { identifiers.contains($0.id) }
      .map { FerretDeviceEntity(id: $0.id, name: $0.name) }
  }

  func suggestedEntities() async throws -> [FerretDeviceEntity] {
    guard await phoneIsUnlocked() else { return [] }

    return ShortcutsBridge.devices().map { FerretDeviceEntity(id: $0.id, name: $0.name) }
  }
}

/// One of your paired computers, as Lock Computer offers it. While the
/// phone is locked, the only one offered is "Your computer": the one the
/// widgets show when it runs.
@available(iOS 16.0, *)
struct FerretComputerEntity: AppEntity {
  static var typeDisplayRepresentation: TypeDisplayRepresentation = "Computer"
  static var defaultQuery = FerretComputerQuery()
  static let yours = "ferret.your-computer"

  var id: String
  var name: String

  var displayRepresentation: DisplayRepresentation { DisplayRepresentation(title: "\(name)") }

  static var yourComputer: FerretComputerEntity {
    FerretComputerEntity(id: yours, name: String(localized: "Your computer"))
  }

  /// The device to run on: for "Your computer", the one the widgets show.
  var deviceId: String? {
    guard id == Self.yours else { return id }

    return WidgetSnapshot.computer()?.id ?? ShortcutsBridge.devices().first { $0.computer }?.id
  }
}

@available(iOS 16.0, *)
struct FerretComputerQuery: EntityQuery {
  func entities(for identifiers: [String]) async throws -> [FerretComputerEntity] {
    var found = ShortcutsBridge.devices()
      .filter { $0.computer && identifiers.contains($0.id) }
      .map { FerretComputerEntity(id: $0.id, name: $0.name) }
    if identifiers.contains(FerretComputerEntity.yours) {
      found.append(.yourComputer)
    }
    return found
  }

  func suggestedEntities() async throws -> [FerretComputerEntity] {
    let computers = ShortcutsBridge.devices().filter { $0.computer }
    guard !computers.isEmpty else { return [] }
    guard await phoneIsUnlocked() else { return [.yourComputer] }

    return computers.map { FerretComputerEntity(id: $0.id, name: $0.name) }
  }
}

private func phoneIsUnlocked() async -> Bool {
  await MainActor.run { UIApplication.shared.isProtectedDataAvailable }
}

/// What Ferret answered, as Shortcuts shows it when it didn't work.
@available(iOS 16.0, *)
struct FerretIntentError: Error, CustomLocalizedStringResourceConvertible {
  let answer: [String: Any]

  var localizedStringResource: LocalizedStringResource {
    let device = answer["device"] as? String ?? String(localized: "That device")
    // A lock's refusal comes as its result; an upload ticket's as an error.
    let refusedAction = (answer["error"] as? String) == nil
    switch answer["error"] as? String ?? answer["result"] as? String {
    case "not_connected", "notConnected":
      return "\(device) isn't reachable. Check that it's on and on the same Wi-Fi."
    case "unknown_device":
      return "That device isn't paired any more. Open Ferret to update the list."
    case "not_ready":
      return "Ferret didn't start in time. Try again."
    case "paused":
      return "Ferret is paused."
    case "nothing_to_send":
      return "There is nothing to send."
    case "declined":
      return "\(device) said no."
    case "busy" where refusedAction:
      return "\(device) is busy. Try again in a moment."
    case "busy":
      return "\(device) is receiving something else. Try again in a moment."
    case "denied":
      return "\(device) doesn't let this iPhone lock it. Turn it on there."
    case "notLocal":
      return "\(device) isn't on this Wi-Fi."
    case "nothing_playing":
      return "Nothing is playing on \(device)."
    case "turned_off":
      return "Computer actions are off on \(device). Turn them on there."
    case "ambiguous_device":
      return "Several devices have that name. Pick one."
    case "no_photo":
      return "There is no photo to send."
    case "photo_unreadable":
      return "Couldn't get that photo. Try again."
    case "no_photo_access":
      return "Ferret can't see your photos. Allow it in Settings → Ferret → Photos."
    case "not_supported":
      return "Ferret on \(device) can't do that. Update it there."
    default:
      return "It didn't work."
    }
  }
}

@available(iOS 16.0, *)
private func runInFerret(_ arguments: [String: Any]) async throws -> String {
  let answer = await ShortcutsBridge.shared.run(arguments)
  guard answer["ok"] as? Bool == true else {
    throw FerretIntentError(answer: answer)
  }

  return answer["device"] as? String ?? ""
}

/// Sends what you copied to one of your devices, or to all of them,
/// without opening Ferret. When iOS keeps the clipboard from a request in
/// the background, it asks to open Ferret for a moment and sends from there.
/// It needs the phone unlocked: what you copied may be private.
@available(iOS 16.0, *)
struct SendClipboardIntent: AppIntent {
  static var title: LocalizedStringResource = "Send Clipboard"
  static var description = IntentDescription("Sends what you copied to one of your devices, or to every connected one.")
  static var openAppWhenRun = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication

  @Parameter(title: "Device")
  var device: FerretDeviceEntity?

  @MainActor
  func perform() async throws -> some IntentResult & ProvidesDialog {
    var text = UIPasteboard.general.string ?? ""
    if text.isEmpty, UIPasteboard.general.hasStrings, #available(iOS 17.0, *) {
      try await requestToContinueInForeground("Open Ferret to send what you copied?")
      text = UIPasteboard.general.string ?? ""
    }

    var arguments: [String: Any] = ["command": "clipboard_send", "value": text]
    if let device {
      arguments["device"] = device.id
    }

    _ = try await runInFerret(arguments)
    return .result(dialog: "Sent.")
  }
}

@available(iOS 17.0, *)
extension SendClipboardIntent: ForegroundContinuableIntent {}

/// Rings one of your devices, even when it's on silent, without opening
/// Ferret. Works from the lock screen: ringing your own device gives
/// nothing away.
@available(iOS 16.0, *)
struct RingDeviceIntent: AppIntent {
  static var title: LocalizedStringResource = "Ring Device"
  static var description = IntentDescription("Rings one of your devices so you can find it.")
  static var openAppWhenRun = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

  @Parameter(title: "Device")
  var device: FerretDeviceEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    let name = try await runInFerret(["command": "ring", "device": device.id])
    return .result(dialog: "\(name) is ringing.")
  }
}

/// Sends a file to one of your devices.
@available(iOS 16.0, *)
struct SendFileIntent: AppIntent {
  static var title: LocalizedStringResource = "Send File"
  static var description = IntentDescription("Sends a file to one of your devices. It keeps going after you leave Ferret.")
  static var openAppWhenRun = true
  static var authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication

  @Parameter(title: "File")
  var file: IntentFile

  @Parameter(title: "Device")
  var device: FerretDeviceEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    let folder = try UploadStaging.makeFolder()
    var name = (file.filename as NSString).lastPathComponent
    if name.isEmpty {
      name = "File"
    }
    let destination = folder.appendingPathComponent(name)
    do {
      try stage(file, at: destination)
    } catch {
      UploadStaging.removeFolder(folder)
      throw error
    }

    return .result(dialog: try await sendFiles([destination.path], from: folder, to: device))
  }

  /// Copies the file without reading it into memory, which a big video
  /// wouldn't fit. Only a file Shortcuts holds in memory is written out.
  private func stage(_ file: IntentFile, at destination: URL) throws {
    guard let url = file.fileURL else {
      try file.data.write(to: destination)
      return
    }

    let scoped = url.startAccessingSecurityScopedResource()
    defer {
      if scoped {
        url.stopAccessingSecurityScopedResource()
      }
    }
    try FileManager.default.copyItem(at: url, to: destination)
  }
}

/// Sends files copied into `folder` in a background upload, or the usual
/// way when the computer's Ferret can't take one. Returns what Shortcuts
/// says. The copies go once nothing needs them any more: a background
/// upload removes its own when it ends.
@available(iOS 16.0, *)
private func sendFiles(
  _ paths: [String], from folder: URL, to device: FerretDeviceEntity
) async throws -> IntentDialog {
  switch await BackgroundUploads.send(device: device.id, paths: paths) {
  case .started:
    return "Sending to \(device.name). It keeps going after you leave Ferret."
  case .refused(let error):
    UploadStaging.removeFolder(folder)
    throw FerretIntentError(answer: ["error": error, "device": device.name])
  case .unsupported:
    break
  }

  defer { UploadStaging.removeFolder(folder) }
  let deviceName = try await runInFerret([
    "command": "send_files",
    "device": device.id,
    "paths": paths,
  ])
  return "Sending to \(deviceName)."
}

/// Sends the newest photo or screenshot to one of your devices.
@available(iOS 16.0, *)
struct SendLastPhotoIntent: AppIntent {
  static var title: LocalizedStringResource = "Send Last Photo"
  static var description = IntentDescription("Sends your newest photo or screenshot to one of your devices.")
  static var openAppWhenRun = true
  static var authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication

  @Parameter(title: "Device")
  var device: FerretDeviceEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    let folder = try UploadStaging.makeFolder()
    let path: String
    do {
      path = try await LastPhoto.copy(into: folder)
    } catch {
      UploadStaging.removeFolder(folder)
      throw FerretIntentError(answer: ["error": Self.reason(error)])
    }

    return .result(dialog: try await sendFiles([path], from: folder, to: device))
  }

  private static func reason(_ error: Error) -> String {
    switch error {
    case LastPhoto.Failure.noAccess:
      return "no_photo_access"
    case LastPhoto.Failure.none:
      return "no_photo"
    default:
      return "photo_unreadable"
    }
  }
}

/// Locks one of your computers, without opening Ferret. Works from the
/// lock screen: locking can only make the computer safer.
@available(iOS 16.0, *)
struct LockComputerIntent: AppIntent {
  static var title: LocalizedStringResource = "Lock Computer"
  static var description = IntentDescription("Locks the screen of one of your computers.")
  static var openAppWhenRun = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

  @Parameter(title: "Computer")
  var device: FerretComputerEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    guard let deviceId = device.deviceId else {
      throw FerretIntentError(answer: ["error": "unknown_device"])
    }

    let name = try await runInFerret(["command": "lock", "device": deviceId])
    return .result(dialog: "\(name) is locked.")
  }
}

/// Plays or pauses what plays on one of your devices, without opening
/// Ferret. Works from the lock screen, like the system's own play button.
@available(iOS 16.0, *)
struct PlayPauseIntent: AppIntent {
  static var title: LocalizedStringResource = "Play or Pause on Device"
  static var description = IntentDescription("Plays or pauses music or video on one of your devices.")
  static var openAppWhenRun = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .alwaysAllowed

  @Parameter(title: "Device")
  var device: FerretDeviceEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    let name = try await runInFerret(["command": "media", "device": device.id, "value": "toggle"])
    return .result(dialog: "Play or pause sent to \(name).")
  }
}

/// Hands files to `BackgroundUploader` once the computer gave an upload
/// ticket, so they keep going after Ferret leaves the screen. Ferret has
/// only just opened for the intent, so it waits a few seconds for the
/// computer to connect.
enum BackgroundUploads {
  enum Outcome {
    case started
    case refused(String)

    /// The computer's Ferret can't take a ticket: send the usual way.
    case unsupported
  }

  private static let retryable: Set<String> = ["notConnected", "not_ready", "failed"]
  private static let attempts = 10

  static func send(device: String, paths: [String]) async -> Outcome {
    var last = "failed"
    for _ in 0..<attempts {
      let error: String? = await withCheckedContinuation { continuation in
        DispatchQueue.main.async {
          BackgroundUploader.shared.send(device: device, paths: paths) { continuation.resume(returning: $0) }
        }
      }
      guard let error else { return .started }
      guard error != "unsupported" else { return .unsupported }
      guard retryable.contains(error) else { return .refused(error) }

      last = error
      try? await Task.sleep(nanoseconds: 1_000_000_000)
    }
    return .refused(last)
  }
}

/// Opens a web page on one of your devices, without opening Ferret. It
/// needs the phone unlocked: a link can be anything.
@available(iOS 16.0, *)
struct OpenLinkIntent: AppIntent {
  static var title: LocalizedStringResource = "Open Link on Device"
  static var description = IntentDescription("Opens a web page or a map link on one of your devices.")
  static var openAppWhenRun = false
  static var authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication

  @Parameter(title: "Link")
  var link: URL

  @Parameter(title: "Device")
  var device: FerretDeviceEntity

  func perform() async throws -> some IntentResult & ProvidesDialog {
    let name = try await runInFerret([
      "command": "open",
      "device": device.id,
      "value": link.absoluteString,
    ])
    return .result(dialog: "Opened on \(name).")
  }
}

@available(iOS 16.0, *)
struct FerretShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: SendClipboardIntent(),
      phrases: ["Send clipboard with \(.applicationName)"]
    )
    AppShortcut(
      intent: RingDeviceIntent(),
      phrases: ["Ring my device with \(.applicationName)"]
    )
    AppShortcut(
      intent: LockComputerIntent(),
      phrases: ["Lock my computer with \(.applicationName)"]
    )
    AppShortcut(
      intent: PlayPauseIntent(),
      phrases: ["Play or pause music with \(.applicationName)"]
    )
    AppShortcut(
      intent: SendLastPhotoIntent(),
      phrases: ["Send my last photo with \(.applicationName)"]
    )
  }
}
