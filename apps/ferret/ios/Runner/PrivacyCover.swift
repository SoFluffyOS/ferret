import Flutter
import UIKit

/// While Ferret has a PIN (Dart's `SwitcherPrivacy` says so), the app
/// switcher shows Ferret's launch screen instead of what was on screen: the
/// cover goes on as the scene stops being active, before iOS takes its
/// picture, and comes off when it is active again.
final class PrivacyCover {
  static let shared = PrivacyCover()
  static let channelName = "io.sofluffy.ferret/privacy"

  private var channel: FlutterMethodChannel?
  private var isOn = false
  private var observers: [NSObjectProtocol] = []
  private var covers: [ObjectIdentifier: UIView] = [:]

  private init() {}

  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self, call.method == "setPrivate" else {
        result(FlutterMethodNotImplemented)
        return
      }

      let arguments = call.arguments as? [String: Any]
      self.isOn = arguments?["private"] as? Bool ?? false
      if self.isOn {
        // The scene may already have gone inactive, before this call came,
        // and iOS may not have taken its picture yet.
        self.coverInactiveScenes()
      } else {
        self.uncoverAll()
      }
      result(nil)
    }
    self.channel = channel
    observeScenes()
  }

  // The scene delegate's own lifecycle methods belong to Flutter's
  // FlutterSceneDelegate, which forwards them to plugins; notifications
  // leave those untouched.
  private func observeScenes() {
    guard observers.isEmpty else { return }

    let center = NotificationCenter.default
    observers = [
      center.addObserver(forName: UIScene.willDeactivateNotification, object: nil, queue: .main) {
        [weak self] notification in
        guard let scene = notification.object as? UIWindowScene else { return }
        self?.cover(scene)
      },
      center.addObserver(forName: UIScene.didActivateNotification, object: nil, queue: .main) {
        [weak self] notification in
        guard let scene = notification.object as? UIWindowScene else { return }
        self?.uncover(scene)
      },
    ]
  }

  private func cover(_ scene: UIWindowScene) {
    let key = ObjectIdentifier(scene)
    guard isOn, covers[key] == nil else { return }
    guard let window = scene.windows.first(where: \.isKeyWindow) ?? scene.windows.first else { return }

    let view = Self.coverView()
    view.frame = window.bounds
    view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(view)
    covers[key] = view
  }

  private func coverInactiveScenes() {
    for case let scene as UIWindowScene in UIApplication.shared.connectedScenes
    where scene.activationState != .foregroundActive {
      cover(scene)
    }
  }

  private func uncover(_ scene: UIWindowScene) {
    covers.removeValue(forKey: ObjectIdentifier(scene))?.removeFromSuperview()
  }

  private func uncoverAll() {
    for view in covers.values {
      view.removeFromSuperview()
    }
    covers.removeAll()
  }

  private static func coverView() -> UIView {
    let launch = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
    if let view = launch?.view {
      return view
    }

    return UIVisualEffectView(effect: UIBlurEffect(style: .systemThickMaterial))
  }
}
