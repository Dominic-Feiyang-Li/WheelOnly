import AppKit
import ApplicationServices

@MainActor
final class WheelOnlyApp: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private static let name = "WheelOnly"
    private static let enabledKey = "reverseVerticalScroll"
    private let tap = ScrollWheelTap()
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    private let toggleItem = NSMenuItem(
        title: NSLocalizedString("Reverse mouse wheel", comment: "Toggle vertical reversal"),
        action: #selector(toggleReverse), keyEquivalent: ""
    )
    private let permissionItem = NSMenuItem(
        title: NSLocalizedString("Open Accessibility Settings…", comment: "Open system permission settings"),
        action: #selector(openAccessibilitySettings), keyEquivalent: ""
    )
    private let retryItem = NSMenuItem(
        title: NSLocalizedString("Retry enabling reversal", comment: "Retry starting the scroll event tap"),
        action: #selector(retry), keyEquivalent: ""
    )
    private var permissionTimer: Timer?

    private var enabled: Bool {
        UserDefaults.standard.bool(forKey: Self.enabledKey)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        UserDefaults.standard.register(defaults: [Self.enabledKey: true])
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "computermouse", accessibilityDescription: Self.name)
            if button.image == nil { button.title = "↕" }
            button.setAccessibilityLabel(Self.name)
        }

        let menu = NSMenu()
        menu.delegate = self
        for item in [toggleItem, permissionItem, retryItem] {
            item.target = self
            menu.addItem(item)
        }
        menu.addItem(.separator())
        let quitItem = NSMenuItem(
            title: NSLocalizedString("Quit WheelOnly", comment: "Quit menu item"),
            action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"
        )
        quitItem.target = NSApp
        menu.addItem(quitItem)
        statusItem.menu = menu
        refresh()
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        refresh()
    }

    func applicationWillTerminate(_ notification: Notification) {
        permissionTimer?.invalidate()
        tap.stop()
    }

    @objc private func toggleReverse() {
        UserDefaults.standard.set(!enabled, forKey: Self.enabledKey)
        refresh()
    }

    @objc private func retry() {
        refresh()
    }

    private func refresh() {
        toggleItem.state = enabled ? .on : .off
        permissionItem.isHidden = true
        retryItem.isHidden = true

        let status: String
        if !enabled {
            tap.stop()
            status = NSLocalizedString("Paused", comment: "Menu bar tooltip when disabled")
        } else if !AXIsProcessTrusted() {
            tap.stop()
            permissionItem.isHidden = false
            status = NSLocalizedString("Accessibility permission required", comment: "Menu bar tooltip before authorization")
        } else if tap.start() {
            status = NSLocalizedString("Enabled", comment: "Menu bar tooltip when working")
        } else {
            retryItem.isHidden = false
            status = NSLocalizedString("Reversal inactive", comment: "Menu bar tooltip when the event tap cannot start")
        }
        statusItem.button?.toolTip = "\(Self.name) · \(status)"

        if permissionItem.isHidden {
            permissionTimer?.invalidate()
            permissionTimer = nil
        }
    }

    @objc private func openAccessibilitySettings() {
        let settings = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")!
        NSWorkspace.shared.open(settings)

        // Check only while the user is granting permission. When running,
        // the tool wakes up for scroll events and menu actions.
        permissionTimer?.invalidate()
        let deadline = ProcessInfo.processInfo.systemUptime + 120
        permissionTimer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] timer in
            MainActor.assumeIsolated {
                guard let self else {
                    timer.invalidate()
                    return
                }
                self.refresh()
                if ProcessInfo.processInfo.systemUptime >= deadline {
                    timer.invalidate()
                    self.permissionTimer = nil
                }
            }
        }
    }
}

MainActor.assumeIsolated {
    let app = NSApplication.shared
    let delegate = WheelOnlyApp()
    app.setActivationPolicy(.accessory)
    app.delegate = delegate
    withExtendedLifetime(delegate) {
        app.run()
    }
}
