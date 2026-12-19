import Cocoa
import FlutterMacOS

/// Owns the windows that open next to the others, one per id, such as one
/// app of a phone each: one more Flutter view on the popover's engine per
/// window. Unlike the picture window, they resize freely, and the system
/// keeps each one's size and place under its id.
///
/// With a bar, the Flutter view also runs under the transparent title bar:
/// the top `bar` points hold the traffic lights and Flutter's controls.
final class AlongsideWindowController: NSObject, NSWindowDelegate {
    private let engine: FlutterEngine
    private let dock: DockPresence
    private var windows: [String: PictureWindow] = [:]

    /// Each window's drop target, by its Flutter view's id.
    private var dragViews: [Int64: DragDestinationView] = [:]
    private lazy var canAddViews = MultiView.enable(on: engine)

    private static let autosavePrefix = "FerretAlongsideWindow."

    /// A window closed: its id and the id of its Flutter view, now gone.
    var onClosed: ((String, Int64) -> Void)?

    /// A window went into full screen, or came out, however it was asked.
    var onFullScreenChanged: ((String, Bool) -> Void)?

    /// Files and text dragged onto a window, by its Flutter view's id.
    var onDragEntered: ((Int64, NSPoint, Int, MenubarDragKind, Bool) -> Void)?
    var onDragUpdated: ((Int64, NSPoint) -> Void)?
    var onDragExited: ((Int64) -> Void)?
    var onDragPerformed: ((Int64, [String], NSPoint) -> Void)?
    var onTextDropped: ((Int64, String, Bool, NSPoint) -> Void)?

    init(engine: FlutterEngine, dock: DockPresence) {
        self.engine = engine
        self.dock = dock
        super.init()
    }

    /// Opens the window for `id`, or brings it to the front when it is
    /// open. Returns the id of its Flutter view, or nil when this Flutter
    /// can't draw one more.
    func open(
        id: String, title: String, size: NSSize, minimum: NSSize, bar: CGFloat
    ) -> Int64? {
        if let window = windows[id], let viewController = window.contentViewController as? FlutterViewController {
            window.title = title
            bringToFront(window)
            return viewController.viewIdentifier
        }

        guard canAddViews, size.width > 0, size.height > 0,
              let viewController = MultiView.newViewController(on: engine)
        else { return nil }

        var style: NSWindow.StyleMask = [.titled, .closable, .miniaturizable, .resizable]
        if bar > 0 {
            style.insert(.fullSizeContentView)
        }
        let window = PictureWindow(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: style,
            backing: .buffered,
            defer: true)
        // The title stays set: VoiceOver, the Window menu and Mission
        // Control read it.
        window.title = title
        window.identifier = NSUserInterfaceItemIdentifier(id)
        if bar > 0 {
            window.titleVisibility = .hidden
            window.titlebarAppearsTransparent = true
        }
        window.isReleasedWhenClosed = false
        window.tabbingMode = .disallowed
        window.collectionBehavior = [.fullScreenPrimary]
        window.backgroundColor = .black
        window.contentMinSize = minimum
        window.delegate = self

        viewController.backgroundColor = .black
        window.contentViewController = viewController
        window.setContentSize(size)
        window.center()
        // Only after the first size: a saved frame wins over it.
        window.setFrameAutosaveName(Self.autosavePrefix + id)
        windows[id] = window
        addDragView(over: viewController.view, viewId: viewController.viewIdentifier)

        dock.alongsideWindows = windows.count
        bringToFront(window)
        return viewController.viewIdentifier
    }

    /// Whether the window showing the Flutter view [viewId] takes what is
    /// dragged over it now. False for a view that isn't one of these.
    @discardableResult
    func setDropAllowed(viewId: Int64, allowed: Bool) -> Bool {
        guard let dragView = dragViews[viewId] else { return false }

        dragView.dropAllowed = allowed
        return true
    }

    func focus(id: String) {
        guard let window = windows[id] else { return }

        bringToFront(window)
    }

    /// Moves the window with the pointer, from a press Flutter saw on the
    /// bar. Flutter's view takes every click there, so it asks.
    /// Above other apps' windows, as a floating panel is, or back among
    /// them.
    func setOnTop(id: String, onTop: Bool) {
        windows[id]?.level = onTop ? .floating : .normal
    }

    func setFullScreen(id: String, fullScreen: Bool) {
        guard let window = windows[id],
            window.styleMask.contains(.fullScreen) != fullScreen
        else { return }

        window.toggleFullScreen(nil)
    }

    func drag(id: String) {
        guard let window = windows[id],
            let event = window.currentEvent ?? NSApp.currentEvent,
            event.type == .leftMouseDown || event.type == .leftMouseDragged
        else { return }

        window.performDrag(with: event)
    }

    func close(id: String) {
        windows[id]?.close()
    }

    func closeAll() {
        for window in Array(windows.values) {
            window.close()
        }
    }

    /// Files dragged onto an app's window go to Dart, like on the app's own
    /// window, so the app can take them.
    private func addDragView(over view: NSView, viewId: Int64) {
        let dragView = DragDestinationView(frame: view.bounds)
        dragView.autoresizingMask = [.width, .height]
        dragView.onEntered = { [weak self] point, count, kind, fromApp in
            self?.onDragEntered?(viewId, point, count, kind, fromApp)
        }
        dragView.onUpdated = { [weak self] point in self?.onDragUpdated?(viewId, point) }
        dragView.onExited = { [weak self] in self?.onDragExited?(viewId) }
        dragView.onPerformed = { [weak self] paths, point in
            self?.onDragPerformed?(viewId, paths, point)
        }
        dragView.onTextPerformed = { [weak self] text, isLink, point in
            self?.onTextDropped?(viewId, text, isLink, point)
        }
        view.addSubview(dragView)
        dragViews[viewId] = dragView
    }

    private func bringToFront(_ window: NSWindow) {
        if window.isMiniaturized {
            window.deminiaturize(nil)
        }

        NSApp.activate(ignoringOtherApps: true)
        window.makeKeyAndOrderFront(nil)
    }

    // MARK: - NSWindowDelegate

    func windowDidEnterFullScreen(_ notification: Notification) {
        fullScreenChanged(notification, true)
    }

    func windowDidExitFullScreen(_ notification: Notification) {
        fullScreenChanged(notification, false)
    }

    private func fullScreenChanged(_ notification: Notification, _ fullScreen: Bool) {
        guard let window = notification.object as? PictureWindow,
            let id = window.identifier?.rawValue
        else { return }

        onFullScreenChanged?(id, fullScreen)
    }

    /// Letting go of the view controller is what removes its view from the
    /// engine, and Dart hears that through `PlatformDispatcher`.
    func windowWillClose(_ notification: Notification) {
        guard let window = notification.object as? PictureWindow,
            let id = window.identifier?.rawValue,
            let viewController = window.contentViewController as? FlutterViewController
        else { return }

        let viewId = viewController.viewIdentifier
        dragViews[viewId] = nil
        window.delegate = nil
        window.contentViewController = nil
        window.contentView = NSView()
        windows[id] = nil

        dock.alongsideWindows = windows.count
        onClosed?(id, viewId)
    }
}
