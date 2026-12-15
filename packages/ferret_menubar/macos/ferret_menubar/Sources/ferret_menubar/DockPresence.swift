import Cocoa

/// Decides whether the app shows in the Dock and the app switcher: while
/// one of its windows is open, or always.
final class DockPresence {
    var mode: MenubarDockMode = .whenWindowOpen {
        didSet { apply() }
    }

    var isWindowOpen = false {
        didSet { apply() }
    }

    var isPictureWindowOpen = false {
        didSet { apply() }
    }

    /// How many windows are open next to the others, such as phone apps.
    var alongsideWindows = 0 {
        didSet { apply() }
    }

    private func apply() {
        let shows =
            mode == .always || isWindowOpen || isPictureWindowOpen || alongsideWindows > 0
        let policy: NSApplication.ActivationPolicy = shows ? .regular : .accessory
        guard NSApp.activationPolicy() != policy else { return }

        NSApp.setActivationPolicy(policy)
    }
}
