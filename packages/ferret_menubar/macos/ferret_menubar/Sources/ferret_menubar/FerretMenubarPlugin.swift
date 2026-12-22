import Cocoa
import FlutterMacOS

/// Runs the app from the menubar. In `MainFlutterWindow.awakeFromNib`, run a
/// `FlutterEngine` yourself (so Dart starts before the popover first opens),
/// register plugins on it, then call `FerretMenubarPlugin.install` with a
/// controller for that engine. Set `LSUIElement` in Info.plist so the app
/// starts without a Dock icon. The same engine also draws the desktop window
/// (`openWindow`), so the popover and the window are one running app.
public class FerretMenubarPlugin: NSObject, FlutterPlugin, MenubarHostApi {
    private static var controller: MenubarController?
    private static var windowController: AppWindowController?
    private static var pictureController: PictureWindowController?
    private static var alongsideController: AlongsideWindowController?
    private static var panelController: FloatingPanelController?
    private static let dragWatcher = DragWatcher()
    private static var popoverViewId: Int64 = 0
    private static let dock = DockPresence()
    private static var flutterApi: MenubarFlutterApi?
    private static let hotKey = GlobalHotKey()
    /// A second combination, for Recent clips.
    private static let clipsHotKey = GlobalHotKey(id: 2)
    private static let recorder = ShortcutRecorder()
    private static let quickLook = QuickLookPreview()
    private static var fileDrags: FileDragSource?
    private static weak var popoverViewController: FlutterViewController?

    public static func register(with registrar: FlutterPluginRegistrar) {
        let instance = FerretMenubarPlugin()
        MenubarHostApiSetup.setUp(binaryMessenger: registrar.messenger, api: instance)
        flutterApi = MenubarFlutterApi(binaryMessenger: registrar.messenger)
    }

    /// Moves [flutterViewController] into a menubar popover and hides [window].
    /// Its engine should already be running, so the popover opens instantly.
    public static func install(
        flutterViewController: FlutterViewController,
        hiding window: NSWindow,
        size: NSSize = NSSize(width: 380, height: 560)
    ) {
        window.contentViewController = nil
        window.orderOut(nil)
        let fileDrags = FileDragSource()
        fileDrags.providePromised = { id in
            (try? await flutterApi?.onPromisedFileWanted(id: id)) ?? nil
        }
        self.fileDrags = fileDrags
        popoverViewController = flutterViewController

        flutterViewController.view.frame = NSRect(origin: .zero, size: size)

        let controller = MenubarController(contentViewController: flutterViewController, size: size)
        controller.onMouseForwarded = { event in fileDrags.note(event) }
        controller.onMenuItemSelected = { id in
            Task { @MainActor in try? await flutterApi?.onMenuItemSelected(id: id) }
        }
        controller.onVisibilityChanged = { shown in
            Task { @MainActor in try? await flutterApi?.onPopoverVisibilityChanged(shown: shown) }
        }
        controller.onFilesDropped = { paths in
            Task { @MainActor in try? await flutterApi?.onFilesDropped(paths: paths) }
        }
        let popoverViewId = flutterViewController.viewIdentifier
        controller.onDragEntered = { point, count, kind, fromApp in
            dragEntered(popoverViewId, point, count, kind, fromApp)
        }
        controller.onDragUpdated = { point in dragUpdated(popoverViewId, point) }
        controller.onDragExited = { dragExited(popoverViewId) }
        controller.onDragPerformed = { paths, point in dragPerformed(popoverViewId, paths, point) }
        controller.onTextDropped = { text, isLink, point in
            textDropped(popoverViewId, text, isLink, point)
        }
        controller.onIconTextDropped = { text, isLink in
            Task { @MainActor in try? await flutterApi?.onIconTextDropped(text: text, isLink: isLink) }
        }
        controller.onNoticeAction = {
            Task { @MainActor in try? await flutterApi?.onIconNoticeAction() }
        }
        self.popoverViewId = popoverViewId
        self.controller = controller

        let windowController = AppWindowController(
            engine: flutterViewController.engine, dock: dock, title: window.title)
        windowController.onOpened = { viewId in
            Task { @MainActor in try? await flutterApi?.onWindowOpened(viewId: viewId) }
        }
        windowController.onFocusChanged = { focused in
            Task { @MainActor in try? await flutterApi?.onWindowFocusChanged(focused: focused) }
        }
        windowController.onClosed = { viewId in
            Task { @MainActor in try? await flutterApi?.onWindowClosed(viewId: viewId) }
        }
        windowController.onDragEntered = dragEntered
        windowController.onDragUpdated = dragUpdated
        windowController.onDragExited = dragExited
        windowController.onDragPerformed = dragPerformed
        windowController.onTextDropped = textDropped
        self.windowController = windowController

        let pictureController = PictureWindowController(
            engine: flutterViewController.engine, dock: dock)
        pictureController.onClosed = { viewId in
            Task { @MainActor in try? await flutterApi?.onPictureWindowClosed(viewId: viewId) }
        }
        pictureController.onDragEntered = dragEntered
        pictureController.onDragUpdated = dragUpdated
        pictureController.onDragExited = dragExited
        pictureController.onDragPerformed = dragPerformed
        pictureController.onTextDropped = textDropped
        self.pictureController = pictureController

        let alongsideController = AlongsideWindowController(
            engine: flutterViewController.engine, dock: dock)
        alongsideController.onClosed = { id, viewId in
            Task { @MainActor in
                try? await flutterApi?.onAlongsideWindowClosed(id: id, viewId: viewId)
            }
        }
        alongsideController.onFullScreenChanged = { id, fullScreen in
            Task { @MainActor in
                try? await flutterApi?.onAlongsideFullScreenChanged(id: id, fullScreen: fullScreen)
            }
        }
        alongsideController.onDragEntered = dragEntered
        alongsideController.onDragUpdated = dragUpdated
        alongsideController.onDragExited = dragExited
        alongsideController.onDragPerformed = dragPerformed
        alongsideController.onTextDropped = textDropped
        self.alongsideController = alongsideController

        let panelController = FloatingPanelController(engine: flutterViewController.engine)
        panelController.onDragEntered = dragEntered
        panelController.onDragUpdated = dragUpdated
        panelController.onDragExited = dragExited
        panelController.onDragPerformed = dragPerformed
        panelController.onTextDropped = textDropped
        self.panelController = panelController
        // One place to drop at a time: the popover wins.
        controller.onSprungOpen = { [weak panelController] in panelController?.hide() }

        dragWatcher.onStarted = { drag in
            Task { @MainActor in try? await flutterApi?.onSystemDragStarted(drag: drag) }
        }
        dragWatcher.onMoved = { point in
            Task { @MainActor in try? await flutterApi?.onSystemDragMoved(point: point) }
        }
        dragWatcher.onEnded = {
            Task { @MainActor in try? await flutterApi?.onSystemDragEnded() }
        }

        // Flutter has one keyboard focus for all its views: it follows the
        // window that takes the keyboard.
        NotificationCenter.default.addObserver(
            forName: NSWindow.didBecomeKeyNotification, object: nil, queue: .main
        ) { [weak flutterViewController] notification in
            guard let window = notification.object as? NSWindow else { return }

            // The popover's own controller sits between its window and
            // Flutter's.
            let popover = flutterViewController.flatMap { $0.view.window === window ? $0 : nil }
            guard let viewController = (window.contentViewController as? FlutterViewController) ?? popover
            else { return }

            let viewId = viewController.viewIdentifier
            Task { @MainActor in try? await flutterApi?.onViewFocused(viewId: viewId) }
        }

        hotKey.onPressed = { [weak controller] in controller?.togglePopover() }
        clipsHotKey.onPressed = {
            Task { @MainActor in try? await flutterApi?.onClipsShortcut() }
        }
    }

    /// Opens the desktop window, or brings it to the front: for the Dock
    /// icon, from `applicationShouldHandleReopen`. False when there is none.
    @discardableResult
    public static func openWindow() -> Bool {
        windowController?.open() != nil
    }

    /// The Dock icon was clicked: brings Ferret's open windows to the
    /// front, such as a phone's screen left open after the main window
    /// was closed. A minimized one comes back when none is showing, and
    /// the main window opens only when there is no window at all.
    public static func reopen() {
        let windows = NSApp.windows.filter { $0 is AppWindow || $0 is PictureWindow }
        if windows.contains(where: { $0.isVisible }) {
            NSApp.activate(ignoringOtherApps: true)
            return
        }

        if let minimized = windows.last(where: { $0.isMiniaturized }) {
            minimized.deminiaturize(nil)
            NSApp.activate(ignoringOtherApps: true)
            return
        }

        openWindow()
    }

    private static func dragEntered(
        _ viewId: Int64, _ point: NSPoint, _ count: Int, _ kind: MenubarDragKind, _ fromApp: Bool
    ) {
        Task { @MainActor in
            try? await flutterApi?.onDragEntered(
                viewId: viewId, x: point.x, y: point.y, fileCount: Int64(count), kind: kind,
                fromApp: fromApp)
        }
    }

    private static func textDropped(
        _ viewId: Int64, _ text: String, _ isLink: Bool, _ point: NSPoint
    ) {
        Task { @MainActor in
            try? await flutterApi?.onTextDropped(
                viewId: viewId, text: text, isLink: isLink, x: point.x, y: point.y)
        }
    }

    private static func dragUpdated(_ viewId: Int64, _ point: NSPoint) {
        Task { @MainActor in
            try? await flutterApi?.onDragUpdated(viewId: viewId, x: point.x, y: point.y)
        }
    }

    private static func dragExited(_ viewId: Int64) {
        Task { @MainActor in try? await flutterApi?.onDragExited(viewId: viewId) }
    }

    private static func dragPerformed(_ viewId: Int64, _ paths: [String], _ point: NSPoint) {
        Task { @MainActor in
            try? await flutterApi?.onDragPerformed(
                viewId: viewId, paths: paths, x: point.x, y: point.y)
        }
    }

    func setIconState(state: MenubarIconState, progress: Double, tooltip: String) throws {
        Self.controller?.setIconState(state, progress: progress, tooltip: tooltip)
    }

    func setPopoverSize(width: Double, height: Double) throws {
        Self.controller?.setPopoverSize(NSSize(width: width, height: height))
    }

    func showPopover() throws {
        Self.controller?.showPopover()
    }

    func hidePopover() throws {
        Self.controller?.hidePopover()
    }

    func isPopoverShown() throws -> Bool {
        Self.controller?.isPopoverShown ?? false
    }

    func setMenu(items: [MenubarMenuItem]) throws {
        Self.controller?.setMenu(items)
    }

    func setDockMode(mode: MenubarDockMode) throws {
        Self.dock.mode = mode
    }

    func isWindowSupported() throws -> Bool {
        Self.windowController?.isSupported ?? false
    }

    func canMakeView() throws -> Bool {
        MultiView.canMakeView
    }

    func openWindow() throws -> Int64 {
        guard let viewId = Self.windowController?.open() else {
            throw PigeonError(
                code: "window-unsupported",
                message: "This Flutter can't draw a second view.",
                details: nil)
        }

        return viewId
    }

    func closeWindow() throws {
        Self.windowController?.close()
    }

    func isWindowOpen() throws -> Bool {
        Self.windowController?.isOpen ?? false
    }

    func setWindowTitle(title: String) throws {
        Self.windowController?.setTitle(title)
    }

    func openPictureWindow(
        id: String, title: String, width: Double, height: Double, barHeight: Double,
        fullScreen: Bool
    ) throws -> Int64 {
        let picture = NSSize(width: width, height: height)
        guard
            let viewId = Self.pictureController?.open(
                id: id, title: title, picture: picture, bar: CGFloat(barHeight),
                fullScreen: fullScreen)
        else {
            throw PigeonError(
                code: "window-unsupported",
                message: "This Flutter can't draw one more view.",
                details: nil)
        }

        return viewId
    }

    func setPictureWindowSize(width: Double, height: Double) throws {
        Self.pictureController?.setPicture(NSSize(width: width, height: height))
    }

    func pickFilesInPictureWindow() async throws -> [String] {
        await withCheckedContinuation { continuation in
            DispatchQueue.main.async {
                guard let controller = Self.pictureController else {
                    continuation.resume(returning: [])
                    return
                }

                controller.pickFiles { paths in continuation.resume(returning: paths) }
            }
        }
    }

    func focusPictureWindow() throws {
        Self.pictureController?.focus()
    }

    func dragPictureWindow() throws {
        Self.pictureController?.drag()
    }

    func closePictureWindow() throws {
        Self.pictureController?.close()
    }

    func setPictureWindowFullScreen(fullScreen: Bool) throws {
        Self.pictureController?.setFullScreen(fullScreen)
    }

    func isPictureWindowFullScreen() throws -> Bool {
        Self.pictureController?.isFullScreen ?? false
    }

    func openAlongsideWindow(
        id: String, title: String, width: Double, height: Double, minWidth: Double,
        minHeight: Double, barHeight: Double
    ) throws -> Int64 {
        guard
            let viewId = Self.alongsideController?.open(
                id: id, title: title, size: NSSize(width: width, height: height),
                minimum: NSSize(width: minWidth, height: minHeight), bar: CGFloat(barHeight))
        else {
            throw PigeonError(
                code: "window-unsupported",
                message: "This Flutter can't draw one more view.",
                details: nil)
        }

        return viewId
    }

    func focusAlongsideWindow(id: String) throws {
        Self.alongsideController?.focus(id: id)
    }

    func dragAlongsideWindow(id: String) throws {
        Self.alongsideController?.drag(id: id)
    }

    func setAlongsideOnTop(id: String, onTop: Bool) throws {
        Self.alongsideController?.setOnTop(id: id, onTop: onTop)
    }

    func setAlongsideFullScreen(id: String, fullScreen: Bool) throws {
        Self.alongsideController?.setFullScreen(id: id, fullScreen: fullScreen)
    }

    func closeAlongsideWindow(id: String) throws {
        Self.alongsideController?.close(id: id)
    }

    func closeAllAlongsideWindows() throws {
        Self.alongsideController?.closeAll()
    }

    func setDropAllowed(viewId: Int64, allowed: Bool) throws {
        if viewId == Self.popoverViewId {
            Self.controller?.setDropAllowed(allowed)
            return
        }

        if viewId == Self.panelController?.viewId {
            Self.panelController?.setDropAllowed(allowed)
            return
        }

        if viewId == Self.pictureController?.viewId {
            Self.pictureController?.setDropAllowed(allowed)
            return
        }

        if Self.alongsideController?.setDropAllowed(viewId: viewId, allowed: allowed) == true {
            return
        }

        guard viewId == Self.windowController?.viewId else { return }

        Self.windowController?.setDropAllowed(allowed)
    }

    func closeIfOpenedByDrag() throws {
        Self.controller?.closeIfOpenedByDrag()
    }

    func setGlobalShortcut(shortcut: MenubarShortcut?) throws -> Bool {
        Self.hotKey.register(shortcut)
    }

    func setClipsShortcut(shortcut: MenubarShortcut?) throws -> Bool {
        Self.clipsHotKey.register(shortcut)
    }

    func recordShortcut() async throws -> MenubarShortcut? {
        await withCheckedContinuation { continuation in
            DispatchQueue.main.async {
                Self.hotKey.pause()
                Self.clipsHotKey.pause()
                Self.recorder.record { shortcut in
                    Self.hotKey.resume()
                    Self.clipsHotKey.resume()
                    continuation.resume(returning: shortcut)
                }
            }
        }
    }

    func cancelRecording() throws {
        Self.recorder.cancel()
    }

    func startFileDrag(viewId: Int64, paths: [String]) throws -> Bool {
        guard let controller = Self.dragController(viewId), let fileDrags = Self.fileDrags
        else { return false }

        return fileDrags.start(paths: paths, in: controller)
    }

    func startPromisedFileDrag(viewId: Int64, files: [MenubarPromisedFile]) throws -> Bool {
        guard let controller = Self.dragController(viewId), let fileDrags = Self.fileDrags
        else { return false }

        return fileDrags.startPromised(files: files, in: controller)
    }

    func startTextDrag(viewId: Int64, text: String, isLink: Bool) throws -> Bool {
        guard let controller = Self.dragController(viewId), let fileDrags = Self.fileDrags
        else { return false }

        return fileDrags.startText(text, isLink: isLink, in: controller)
    }

    /// The view a drag out can start from: the popover's or the window's.
    private static func dragController(_ viewId: Int64) -> FlutterViewController? {
        switch viewId {
        case popoverViewId: popoverViewController
        case windowController?.viewId: windowController?.flutterViewController
        case panelController?.viewId: panelController?.flutterViewController
        default: nil
        }
    }

    func toggleQuickLook(paths: [String]) throws {
        Self.quickLook.toggle(paths: paths)
    }

    func closeQuickLook() throws {
        Self.quickLook.close()
    }

    func watchSystemDrags(on: Bool) throws {
        if on {
            Self.dragWatcher.start()
        } else {
            Self.dragWatcher.stop()
        }
    }

    func setIconDragBehavior(springOnHover: Bool, opensAtOnce: Bool) throws {
        Self.controller?.setIconDragBehavior(springOnHover: springOnHover, opensAtOnce: opensAtOnce)
    }

    func setIconDropLabels(files: String?, text: String?) throws {
        Self.controller?.setIconDropLabels(files: files, text: text)
    }

    func showIconNotice(text: String, action: String?, seconds: Double) throws {
        Self.controller?.showNotice(text, action: action, seconds: seconds)
    }

    func hideIconNotice() throws {
        Self.controller?.hideNotice()
    }

    func showFloatingPanel(
        x: Double, y: Double, width: Double, height: Double, radius: Double,
        motion: MenubarPanelMotion
    ) throws -> Int64 {
        let frame = NSRect(x: x, y: y, width: width, height: height)
        guard
            let viewId = Self.panelController?.show(
                frame: frame, radius: CGFloat(radius), motion: motion)
        else {
            throw PigeonError(
                code: "window-unsupported",
                message: "This Flutter can't draw one more view.",
                details: nil)
        }

        return viewId
    }

    func hideFloatingPanel() throws {
        Self.panelController?.hide()
    }

    func runningApps() throws -> [MenubarApp] {
        let ownId = Bundle.main.bundleIdentifier
        var seen = Set<String>()
        return NSWorkspace.shared.runningApplications.compactMap { app in
            guard app.activationPolicy == .regular,
                  let bundleId = app.bundleIdentifier, bundleId != ownId,
                  seen.insert(bundleId).inserted
            else { return nil }

            return MenubarApp(bundleId: bundleId, name: app.localizedName ?? bundleId)
        }
        .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    func setDetachable(detachable: Bool) throws {
        Self.controller?.setDetachable(detachable)
    }

    func setHeldOpen(heldOpen: Bool) throws {
        Self.controller?.setHeldOpen(heldOpen)
    }
}
