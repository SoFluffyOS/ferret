import AppKit
import Carbon.HIToolbox
import CoreGraphics

/// Takes this Mac's own keyboard and mouse away from it while they are used
/// on another computer: a session event tap holds every key and mouse event
/// back and hands it to Dart, and the pointer stays frozen and hidden while
/// its moves still arrive as deltas. ⌃⌥⎋ is caught right here, so it brings
/// everything back even when Dart is busy.
final class InputCapture {
  static let escapeKey: Int64 = 0x35
  static let rightArrowKey: Int64 = 0x7C

  /// How long moves and scrolls add up before they go to Dart.
  private static let flushDelay: TimeInterval = 0.004

  var onEvents: (([NativeCapturedEvent]) -> Void)?
  var onSwitchKey: ((NativeSwitchKey) -> Void)?
  var onEnded: ((NativeCaptureEnd) -> Void)?

  private var tap: CFMachPort?
  private var source: CFRunLoopSource?
  private var secureInputTimer: Timer?
  private var cursorHidden = false

  /// Where the pointer stays while captured.
  private var frozenAt: CGPoint?
  private var warpedAt: TimeInterval = 0

  /// The motion event right after a warp can carry the warp's own jump in
  /// its deltas, which would reach the other screen as a move back.
  private var skipsNextMotion = false

  /// At most one warp back in this long, whatever the mouse does.
  private static let warpGap: TimeInterval = 0.05

  /// macOS's own hold-back of hardware events after a warp, put back when
  /// capture ends.
  private static let defaultSuppression: CFTimeInterval = 0.25

  /// The session-wide source, whose setting Barrier and Synergy turn off
  /// so a warp doesn't hold the mouse back.
  private let sessionSource = CGEventSource(stateID: .combinedSessionState)

  /// Counts captures, so a late end meant for one never ends the next.
  private var generation = 0
  private var queued: [NativeCapturedEvent] = []
  private var moveX = 0.0
  private var moveY = 0.0
  private var scrollX = 0.0
  private var scrollY = 0.0
  private var flushScheduled = false

  /// Switch keys held back on the way down, so their key up is too.
  private var swallowedKeys: Set<Int64> = []

  var isCapturing: Bool { tap != nil }

  static var access: NativeCaptureAccess {
    NativeCaptureAccess(
      inputMonitoring: CGPreflightListenEventAccess(), accessibility: AXIsProcessTrusted())
  }

  /// Shows each system prompt the first time; returns whether both are on.
  static func requestAccess() -> Bool {
    let listen = CGRequestListenEventAccess()
    let prompt = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
    let trusted = AXIsProcessTrustedWithOptions([prompt: true] as CFDictionary)
    return listen && trusted
  }

  static var secureInputOn: Bool {
    IsSecureEventInputEnabled()
  }

  /// The modifier bits held now, or -1 when the tap couldn't be made.
  func start() -> Int64 {
    let held = Self.bits(of: CGEventSource.flagsState(.combinedSessionState))
    if let tap {
      CGEvent.tapEnable(tap: tap, enable: true)
      hold()
      return held
    }

    guard !Self.secureInputOn else { return -1 }

    let types: [CGEventType] = [
      .mouseMoved, .leftMouseDown, .leftMouseUp, .leftMouseDragged, .rightMouseDown,
      .rightMouseUp, .rightMouseDragged, .otherMouseDown, .otherMouseUp, .otherMouseDragged,
      .scrollWheel, .keyDown, .keyUp, .flagsChanged,
    ]
    let mask = types.reduce(CGEventMask(0)) { $0 | (CGEventMask(1) << $1.rawValue) }
    let me = Unmanaged.passUnretained(self).toOpaque()
    guard
      let tap = CGEvent.tapCreate(
        tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
        eventsOfInterest: mask,
        callback: { _, type, event, userInfo in
          guard let userInfo else { return Unmanaged.passUnretained(event) }

          let capture = Unmanaged<InputCapture>.fromOpaque(userInfo).takeUnretainedValue()
          return capture.handle(type, event)
        }, userInfo: me)
    else {
      return -1
    }

    let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
    CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
    CGEvent.tapEnable(tap: tap, enable: true)
    self.tap = tap
    self.source = source
    swallowedKeys.removeAll()
    queued.removeAll()
    (moveX, moveY, scrollX, scrollY) = (0, 0, 0, 0)

    generation += 1
    frozenAt = CGEvent(source: nil)?.location
    warpedAt = 0
    skipsNextMotion = false
    sessionSource?.localEventsSuppressionInterval = 0
    hold()

    secureInputTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) {
      [weak self] _ in
      guard Self.secureInputOn else { return }

      self?.end(.secureInput)
    }
    return held
  }

  /// Hands everything waiting to Dart, then gives the keyboard and mouse
  /// back. The pointer comes back even when the tap is already gone, so no
  /// path leaves it frozen or hidden.
  func stop() {
    if let tap {
      flush()
      CGEvent.tapEnable(tap: tap, enable: false)
      if let source {
        CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes)
      }

      CFMachPortInvalidate(tap)
    }

    if frozenAt != nil {
      sessionSource?.localEventsSuppressionInterval = Self.defaultSuppression
    }

    tap = nil
    source = nil
    frozenAt = nil
    secureInputTimer?.invalidate()
    secureInputTimer = nil
    swallowedKeys.removeAll()
    CGAssociateMouseAndMouseCursorPosition(1)
    if cursorHidden {
      CGDisplayShowCursor(CGMainDisplayID())
      cursorHidden = false
    }
  }

  private func hold() {
    CGAssociateMouseAndMouseCursorPosition(0)
    BackgroundCursor.allow()
    if !cursorHidden, CGDisplayHideCursor(CGMainDisplayID()) == .success {
      cursorHidden = true
    }
  }

  /// Apple keeps the pointer detached and hidden reliably only for the app
  /// in front, so it can drift while Ferret is behind. A warp also holds
  /// back hardware moves for a moment, so it happens only after a drift.
  private func pin(_ event: CGEvent) {
    guard let frozenAt else { return }

    // Where the pointer really is: behind other apps, the event's own
    // location can stay put while the pointer drifts on screen.
    let location = CGEvent(source: nil)?.location ?? event.location
    guard abs(location.x - frozenAt.x) >= 1 || abs(location.y - frozenAt.y) >= 1 else { return }

    let now = ProcessInfo.processInfo.systemUptime
    guard now - warpedAt >= Self.warpGap else { return }

    warpedAt = now
    CGWarpMouseCursorPosition(frozenAt)
    skipsNextMotion = true
    // Attaching right after a warp also ends its hold-back, as SDL does.
    CGAssociateMouseAndMouseCursorPosition(1)
    hold()
  }

  func end(_ reason: NativeCaptureEnd) {
    guard isCapturing else { return }

    stop()
    onEnded?(reason)
  }

  private func handle(_ type: CGEventType, _ event: CGEvent) -> Unmanaged<CGEvent>? {
    switch type {
    case .tapDisabledByTimeout:
      reenable()
      return Unmanaged.passUnretained(event)
    case .tapDisabledByUserInput:
      endLater(.tapFailed)
      return Unmanaged.passUnretained(event)
    case .keyDown, .keyUp:
      return key(event, pressed: type == .keyDown)
    case .flagsChanged:
      queue(.modifiers, modifiers: Self.bits(of: event.flags))
    case .mouseMoved, .leftMouseDragged, .rightMouseDragged, .otherMouseDragged:
      if skipsNextMotion {
        skipsNextMotion = false
      } else {
        moveX += event.getDoubleValueField(.mouseEventDeltaX)
        moveY += event.getDoubleValueField(.mouseEventDeltaY)
      }
      pin(event)
    case .leftMouseDown, .leftMouseUp:
      queue(.button, code: 0, pressed: type == .leftMouseDown)
    case .rightMouseDown, .rightMouseUp:
      queue(.button, code: 1, pressed: type == .rightMouseDown)
    case .otherMouseDown, .otherMouseUp:
      guard event.getIntegerValueField(.mouseEventButtonNumber) == 2 else { return nil }

      queue(.button, code: 2, pressed: type == .otherMouseDown)
    case .scrollWheel:
      scrollX += event.getDoubleValueField(.scrollWheelEventPointDeltaAxis2)
      scrollY += event.getDoubleValueField(.scrollWheelEventPointDeltaAxis1)
    default:
      return Unmanaged.passUnretained(event)
    }

    scheduleFlush()
    return nil
  }

  /// ⌃⌥⎋ and ⌃⌥→ act here and never reach the other computer.
  private func key(_ event: CGEvent, pressed: Bool) -> Unmanaged<CGEvent>? {
    let code = event.getIntegerValueField(.keyboardEventKeycode)
    let flags = event.flags
    let isSwitch =
      flags.contains(.maskControl) && flags.contains(.maskAlternate)
      && !flags.contains(.maskCommand)
    if pressed, isSwitch, code == Self.escapeKey {
      swallowedKeys.insert(code)
      endLater(.homeKey)
      return nil
    }

    if pressed, isSwitch, code == Self.rightArrowKey {
      swallowedKeys.insert(code)
      flush()
      DispatchQueue.main.async { [weak self] in self?.onSwitchKey?(.next) }
      return nil
    }

    if swallowedKeys.contains(code) {
      if !pressed {
        swallowedKeys.remove(code)
      }

      return nil
    }

    var length = 0
    var characters = [UniChar](repeating: 0, count: 8)
    event.keyboardGetUnicodeString(
      maxStringLength: characters.count, actualStringLength: &length,
      unicodeString: &characters)
    queue(
      .key, code: code, pressed: pressed, modifiers: Self.bits(of: flags),
      isRepeat: event.getIntegerValueField(.keyboardEventAutorepeat) != 0,
      text: String(utf16CodeUnits: characters, count: length))
    scheduleFlush()
    return nil
  }

  /// macOS turns a tap off when it was slow; take it back, or give up and
  /// hand the keyboard and mouse back.
  private func reenable() {
    guard let tap else { return }

    CGEvent.tapEnable(tap: tap, enable: true)
    guard !CGEvent.tapIsEnabled(tap: tap) else {
      hold()
      return
    }

    endLater(.tapFailed)
  }

  private func endLater(_ reason: NativeCaptureEnd) {
    let generation = generation
    DispatchQueue.main.async { [weak self] in
      guard let self, self.generation == generation else { return }

      self.end(reason)
    }
  }

  private func queue(
    _ kind: NativeCaptureKind, code: Int64 = 0, pressed: Bool = false, modifiers: Int64 = 0,
    isRepeat: Bool = false, text: String? = nil
  ) {
    takeMotion()
    queued.append(
      NativeCapturedEvent(
        kind: kind, x: 0, y: 0, code: code, pressed: pressed, modifiers: modifiers,
        isRepeat: isRepeat, text: text))
  }

  /// Moves and scrolls that added up go before what comes next.
  private func takeMotion() {
    if moveX != 0 || moveY != 0 {
      queued.append(
        NativeCapturedEvent(
          kind: .move, x: moveX, y: moveY, code: 0, pressed: false, modifiers: 0,
          isRepeat: false))
      (moveX, moveY) = (0, 0)
    }

    if scrollX != 0 || scrollY != 0 {
      queued.append(
        NativeCapturedEvent(
          kind: .scroll, x: scrollX, y: scrollY, code: 0, pressed: false, modifiers: 0,
          isRepeat: false))
      (scrollX, scrollY) = (0, 0)
    }
  }

  private func scheduleFlush() {
    guard !flushScheduled else { return }

    flushScheduled = true
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.flushDelay) { [weak self] in
      self?.flush()
    }
  }

  private func flush() {
    flushScheduled = false
    takeMotion()
    guard !queued.isEmpty else { return }

    let events = queued
    queued.removeAll()
    onEvents?(events)
  }

  /// Bits: 1 shift, 2 control, 4 Option, 8 Command, as in `NativeInputEvent`.
  private static func bits(of flags: CGEventFlags) -> Int64 {
    var bits: Int64 = 0
    if flags.contains(.maskShift) {
      bits |= 1
    }

    if flags.contains(.maskControl) {
      bits |= 2
    }

    if flags.contains(.maskAlternate) {
      bits |= 4
    }

    if flags.contains(.maskCommand) {
      bits |= 8
    }

    return bits
  }
}

/// macOS hides the pointer only for the app in front. Ferret captures
/// from behind other apps, so it asks the window server, the way Deskflow,
/// Barrier and lan-mouse do, to let it hide the pointer from the
/// background. A private call, looked up at run time: where it is missing,
/// nothing happens and the pointer may stay visible.
private enum BackgroundCursor {
  private typealias DefaultConnection = @convention(c) () -> Int32
  private typealias SetProperty = @convention(c) (Int32, Int32, CFString, CFTypeRef) -> Int32

  private static var allowed = false

  static func allow() {
    guard !allowed else { return }

    allowed = true
    guard let handle = dlopen(nil, RTLD_LAZY),
      let connectionSymbol = dlsym(handle, "_CGSDefaultConnection"),
      let setSymbol = dlsym(handle, "CGSSetConnectionProperty")
    else { return }

    let connection = unsafeBitCast(connectionSymbol, to: DefaultConnection.self)()
    let setProperty = unsafeBitCast(setSymbol, to: SetProperty.self)
    _ = setProperty(connection, connection, "SetsCursorInBackground" as CFString, kCFBooleanTrue)
  }
}
