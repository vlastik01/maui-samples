import Foundation
#if canImport(SwiftUI)
import SwiftUI
#endif
#if canImport(AppKit)
import AppKit
#endif

let ssAvailableApps: [String] = ["ClassHierarchyApp"]

func ssCreateMvuApp(_ name: String) -> MvuApp? {
    switch name {
    case "ClassHierarchyApp": return ClassHierarchyApp()
    default: return nil
    }
}

func ssFindLastButton(_ node: Widget?) -> Widget? {
    guard let node else { return nil }
    var found: Widget? = node.kind == "Button" ? node : nil
    for child in node.children {
        if let b = ssFindLastButton(child) { found = b }
    }
    return found
}

func ssRunSmokeTest(_ appName: String) {
    if let app = ssCreateMvuApp(appName) {
        var (model, _) = ModelTransition.unwrap(app.initModel())
        let dispatch: (Any?) -> Any? = { msg in
            let (nextModel, _) = ModelTransition.unwrap(app.update(msg, model: model))
            model = nextModel
            return nil
        }
        let tree = app.view(model, dispatch: dispatch) as? Widget
        print("[Swift:\(appName)] init=\(ssAsString(model)) root=\(ssAsString(tree))")
        if let btn = ssFindLastButton(tree) {
            _ = ssCallBlock(btn.props["onTap"] ?? nil)
            print("[Swift:\(appName)] after tap=\(ssAsString(model))")
        }
    }
}

let cliArgs = Array(CommandLine.arguments.dropFirst())
let selectedApp = cliArgs.first(where: { !$0.hasPrefix("--") }) ?? "ClassHierarchyApp"
let smokeTest = cliArgs.contains("--smoke-test") || cliArgs.contains("--headless")

if smokeTest || ssCreateMvuApp(selectedApp) == nil {
    ssRunSmokeTest(selectedApp)
} else {
#if canImport(AppKit) && canImport(SwiftUI)
    struct LauncherView: View {
        @State private var currentName: String
        init(initial: String) { _currentName = State(initialValue: initial) }
        var body: some View {
            Group {
                if let app = ssCreateMvuApp(currentName) {
                    MVUHostView(app: app).id(currentName)
                }
            }
            .frame(minWidth: 960, minHeight: 640)
        }
    }

    final class HostAppDelegate: NSObject, NSApplicationDelegate {
        var window: NSWindow?
        func applicationDidFinishLaunching(_ notification: Notification) {
            let win = NSWindow(
                contentRect: NSRect(x: 0, y: 0, width: 1100, height: 760),
                styleMask: [.titled, .closable, .miniaturizable, .resizable],
                backing: .buffered,
                defer: false)
            win.title = "ClassHierarchy — Native SwiftUI (\(selectedApp))"
            win.contentView = NSHostingView(rootView: LauncherView(initial: selectedApp))
            win.center()
            win.makeKeyAndOrderFront(nil)
            self.window = win
            NSApp.activate(ignoringOtherApps: true)
        }
        func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
    }

    let app = NSApplication.shared
    let delegate = HostAppDelegate()
    app.setActivationPolicy(.regular)
    app.delegate = delegate
    app.run()
#else
    ssRunSmokeTest(selectedApp)
#endif
}
