import Cocoa
import FlutterMacOS

/// Lets one `FlutterEngine` draw a second view, so the desktop window shows
/// the same running app as the popover instead of a second copy of it.
///
/// The macOS embedder already draws several views per engine, but only
/// hands out view ids past the first once its multi-view switch is on, and
/// its own way in (`enableMultiView`) must run before any view exists. That
/// would take the implicit view away from the popover, and accessibility
/// only reaches the implicit view. So the popover keeps the implicit view
/// and the switch is flipped here, after it. Where a Flutter release no
/// longer has the switch, `isAvailable` is false and there is no window.
enum MultiView {
    private static let switchName = "_multiViewEnabled"

    private static var switchOffset: Int? {
        guard let ivar = class_getInstanceVariable(FlutterEngine.self, switchName),
              let encoding = ivar_getTypeEncoding(ivar),
              ["B", "c"].contains(String(cString: encoding))
        else { return nil }

        return ivar_getOffset(ivar)
    }

    static var isAvailable: Bool { switchOffset != nil }

    /// False once a view was refused: this Flutter won't give a new one,
    /// and nothing should let go of a window in the hope of one. Views
    /// already made go on working.
    static var canMakeView: Bool { isAvailable && stranded == nil }

    /// Returns false when this Flutter can't draw a second view.
    static func enable(on engine: FlutterEngine) -> Bool {
        guard let offset = switchOffset else { return false }

        flag(of: engine, at: offset).pointee = true
        return isOn(engine)
    }

    /// A view of its own on [engine], or nil when it wouldn't get one.
    ///
    /// With the switch off, the engine gives a new view the main view's id
    /// (0) without taking it in, and what this window draws would land in
    /// the main window. So the switch is read back first, and a view that
    /// still comes back as 0 is refused.
    static func newViewController(on engine: FlutterEngine) -> FlutterViewController? {
        guard stranded == nil, isOn(engine) else { return nil }

        let viewController = FlutterViewController(engine: engine, nibName: nil, bundle: nil)
        guard viewController.viewIdentifier != mainViewId else {
            // Let go, it would take the main view out of the engine with it
            // (`removeViewController` goes by id): it stays, unused. This
            // Flutter won't give a view of its own: no more are asked for,
            // so only that one is kept.
            stranded = viewController
            return nil
        }

        return viewController
    }

    /// The implicit view's id, the one the main window draws.
    private static let mainViewId: Int64 = 0

    /// The one view refused, kept until Ferret quits.
    private static var stranded: FlutterViewController?

    private static func isOn(_ engine: FlutterEngine) -> Bool {
        guard let offset = switchOffset else { return false }

        return flag(of: engine, at: offset).pointee.boolValue
    }

    private static func flag(of engine: FlutterEngine, at offset: Int) -> UnsafeMutablePointer<ObjCBool> {
        Unmanaged.passUnretained(engine).toOpaque()
            .advanced(by: offset)
            .assumingMemoryBound(to: ObjCBool.self)
    }
}
