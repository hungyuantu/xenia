import AppKit
import ServiceManagement

@main final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuItemValidation {
  private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

  static func main() {
    // Create the app before the delegate, whose status item needs it.
    let app = NSApplication.shared
    let delegate = AppDelegate()
    app.delegate = delegate
    withExtendedLifetime(delegate) { app.run() }
  }

  func applicationDidFinishLaunching(_: Notification) {
    Task { await Event.start() }
    let menu = NSMenu()
    menu.addItem(withTitle: "Open at Login", action: #selector(toggle), keyEquivalent: "")
    menu.addItem(.separator())
    menu.addItem(withTitle: "Quit Xenia", action: #selector(NSApp.terminate), keyEquivalent: "q")
    statusItem.menu = menu
    if let image = Bundle.main.image(forResource: "door") {
      image.size = NSSize(width: 16 * image.size.width / image.size.height, height: 16)
      image.isTemplate = true
      statusItem.button?.image = image
    }
  }

  func validateMenuItem(_ item: NSMenuItem) -> Bool {
    if item.action == #selector(toggle) {
      item.state = SMAppService.mainApp.status == .enabled ? .on : .off
    }
    return true
  }

  @objc func toggle() {
    let service = SMAppService.mainApp
    try? service.status == .enabled ? service.unregister() : service.register()
    if service.status == .requiresApproval { SMAppService.openSystemSettingsLoginItems() }
  }
}
