// Auto-generated TalkDSL Swift Executable Entry Point
import Foundation
#if canImport(SwiftUI)
import SwiftUI
#endif
#if canImport(AppKit)
import AppKit
#endif

let ssAvailableApps: [String] = ["AlternativeCodeBindingPageApp", "AlternativeXamlBindingPageApp", "BasicCodeBindingPageApp", "BasicXamlBindingPageApp", "BetterColorSelectorPageApp", "BindingContextInheritancePageApp", "CompiledColorListPageApp", "CompiledColorSelectorPageApp", "DecimalKeypadPageApp", "EnableButtonsPageApp", "MainPageApp", "MixedBindingsPageApp", "MonkeyDetailsPageApp", "MonkeysPageApp", "MultiBindingConverterPageApp", "MultiBindingFallbackValuePageApp", "MultiBindingStringFormatPageApp", "NestedMultiBindingPageApp", "PathVariationsPageApp", "PersonEntryPageApp", "RelativeSourceFindAncestorPageApp", "RelativeSourceMultiBindingPageApp", "RelativeSourceSelfPageApp", "RelativeSourceTemplatedParentPageApp", "ReverseBindingPageApp", "RgbColorSelectorPageApp", "SimpleColorSelectorPageApp", "StringFormattingPageApp", "SwitchIndicatorsPageApp", "DataBindingDemosApp"]

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "AlternativeCodeBindingPageApp": return AlternativeCodeBindingPageApp()
    case "AlternativeXamlBindingPageApp": return AlternativeXamlBindingPageApp()
    case "BasicCodeBindingPageApp": return BasicCodeBindingPageApp()
    case "BasicXamlBindingPageApp": return BasicXamlBindingPageApp()
    case "BetterColorSelectorPageApp": return BetterColorSelectorPageApp()
    case "BindingContextInheritancePageApp": return BindingContextInheritancePageApp()
    case "CompiledColorListPageApp": return CompiledColorListPageApp()
    case "CompiledColorSelectorPageApp": return CompiledColorSelectorPageApp()
    case "DecimalKeypadPageApp": return DecimalKeypadPageApp()
    case "EnableButtonsPageApp": return EnableButtonsPageApp()
    case "MainPageApp": return MainPageApp()
    case "MixedBindingsPageApp": return MixedBindingsPageApp()
    case "MonkeyDetailsPageApp": return MonkeyDetailsPageApp()
    case "MonkeysPageApp": return MonkeysPageApp()
    case "MultiBindingConverterPageApp": return MultiBindingConverterPageApp()
    case "MultiBindingFallbackValuePageApp": return MultiBindingFallbackValuePageApp()
    case "MultiBindingStringFormatPageApp": return MultiBindingStringFormatPageApp()
    case "NestedMultiBindingPageApp": return NestedMultiBindingPageApp()
    case "PathVariationsPageApp": return PathVariationsPageApp()
    case "PersonEntryPageApp": return PersonEntryPageApp()
    case "RelativeSourceFindAncestorPageApp": return RelativeSourceFindAncestorPageApp()
    case "RelativeSourceMultiBindingPageApp": return RelativeSourceMultiBindingPageApp()
    case "RelativeSourceSelfPageApp": return RelativeSourceSelfPageApp()
    case "RelativeSourceTemplatedParentPageApp": return RelativeSourceTemplatedParentPageApp()
    case "ReverseBindingPageApp": return ReverseBindingPageApp()
    case "RgbColorSelectorPageApp": return RgbColorSelectorPageApp()
    case "SimpleColorSelectorPageApp": return SimpleColorSelectorPageApp()
    case "StringFormattingPageApp": return StringFormattingPageApp()
    case "SwitchIndicatorsPageApp": return SwitchIndicatorsPageApp()
    case "DataBindingDemosApp": return DataBindingDemosApp()
    default: return nil
    }
}

func ssFindLastButton(_ node: TalkDSLWidget?) -> TalkDSLWidget? {
    guard let node else { return nil }
    var found: TalkDSLWidget? = node.kind == "Button" ? node : nil
    for child in node.children {
        if let b = ssFindLastButton(child) { found = b }
    }
    return found
}

func ssRunSmokeTest(_ appName: String) {
    if let app = ssCreateMvuApp(appName) {
        var (model, _) = TalkDSLTransition.unwrap(app.initModel())
        let dispatch: (Any?) -> Any? = { msg in
            let (nextModel, _) = TalkDSLTransition.unwrap(app.update(msg, model: model))
            model = nextModel
            return nil
        }
        let tree = app.view(model, dispatch: dispatch) as? TalkDSLWidget
        print("[Swift:\(appName)] init=\(ssAsString(model)) root=\(ssAsString(tree))")
        if let btn = ssFindLastButton(tree) {
            _ = ssCallBlock(btn.props["onTap"] ?? nil)
            print("[Swift:\(appName)] after tap=\(ssAsString(model))")
        }
    }
}

let cliArgs = Array(CommandLine.arguments.dropFirst())
let selectedApp = cliArgs.first(where: { !$0.hasPrefix("--") }) ?? "DataBindingDemosApp"
let smokeTest = cliArgs.contains("--smoke-test") || cliArgs.contains("--headless")

if smokeTest || ssCreateMvuApp(selectedApp) == nil {
    ssRunSmokeTest(selectedApp)
} else {
#if canImport(AppKit) && canImport(SwiftUI)
    struct TalkDSLLauncherView: View {
        @State private var currentName: String
        init(initial: String) { _currentName = State(initialValue: initial) }
        var body: some View {
            Group {
                if let app = ssCreateMvuApp(currentName) {
                    TalkDSLMVUHostView(app: app).id(currentName)
                }
            }
            .frame(minWidth: 960, minHeight: 640)
        }
    }

    final class TalkDSLAppDelegate: NSObject, NSApplicationDelegate {
        var window: NSWindow?
        func applicationDidFinishLaunching(_ notification: Notification) {
            let win = NSWindow(
                contentRect: NSRect(x: 0, y: 0, width: 1100, height: 760),
                styleMask: [.titled, .closable, .miniaturizable, .resizable],
                backing: .buffered,
                defer: false)
            win.title = "DataBindingDemos — Native SwiftUI (\(selectedApp))"
            win.contentView = NSHostingView(rootView: TalkDSLLauncherView(initial: selectedApp))
            win.center()
            win.makeKeyAndOrderFront(nil)
            self.window = win
            NSApp.activate(ignoringOtherApps: true)
        }
        func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
    }

    let app = NSApplication.shared
    let delegate = TalkDSLAppDelegate()
    app.setActivationPolicy(.regular)
    app.delegate = delegate
    app.run()
#else
    ssRunSmokeTest(selectedApp)
#endif
}
