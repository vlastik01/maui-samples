// Auto-generated TalkDSL Swift Executable Entry Point
import Foundation
#if canImport(SwiftUI)
import SwiftUI
#endif
#if canImport(AppKit)
import AppKit
#endif

let ssAvailableApps: [String] = ["AbsoluteLayoutDemoPageApp", "ActivityIndicatorDemoPageApp", "BlazorWebViewDemoPageApp", "BorderDemoPageApp", "BoxViewDemoPageApp", "ButtonDemoPageApp", "CarouselViewDemoPageApp", "CheckBoxPageApp", "CollectionViewDemoPageApp", "ContentPageDemoPageApp", "ContentViewDemoPageApp", "DatePickerDemoPageApp", "EditorDemoPageApp", "EllipseDemoPageApp", "EntryDemoPageApp", "FlexLayoutDemoPageApp", "MigratedFlyoutApp", "GraphicsViewDemoPageApp", "GridDemoPageApp", "HorizontalStackLayoutDemoPageApp", "ImageButtonDemoPageApp", "ImageDemoPageApp", "IndicatorViewDemoPageApp", "LabelDemoPageApp", "LineDemoPageApp", "MainPageApp", "NavigationPageDemoPageApp", "PathDemoPageApp", "PickerDemoPageApp", "PolygonDemoPageApp", "PolylineDemoPageApp", "ProgressBarDemoPageApp", "RadioButtonDemoPageApp", "RectangleDemoPageApp", "RefreshViewDemoPageApp", "RelativeLayoutDemoPageApp", "ScrollViewDemoPageApp", "SearchBarDemoPageApp", "SliderDemoPageApp", "StackLayoutDemoPageApp", "StepperDemoPageApp", "SwipeViewDemoPageApp", "SwitchDemoPageApp", "TabbedPageDemoPageApp", "TimePickerDemoPageApp", "VerticalStackLayoutDemoPageApp", "WebViewDemoPageApp", "ControlGalleryApp"]

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "AbsoluteLayoutDemoPageApp": return AbsoluteLayoutDemoPageApp()
    case "ActivityIndicatorDemoPageApp": return ActivityIndicatorDemoPageApp()
    case "BlazorWebViewDemoPageApp": return BlazorWebViewDemoPageApp()
    case "BorderDemoPageApp": return BorderDemoPageApp()
    case "BoxViewDemoPageApp": return BoxViewDemoPageApp()
    case "ButtonDemoPageApp": return ButtonDemoPageApp()
    case "CarouselViewDemoPageApp": return CarouselViewDemoPageApp()
    case "CheckBoxPageApp": return CheckBoxPageApp()
    case "CollectionViewDemoPageApp": return CollectionViewDemoPageApp()
    case "ContentPageDemoPageApp": return ContentPageDemoPageApp()
    case "ContentViewDemoPageApp": return ContentViewDemoPageApp()
    case "DatePickerDemoPageApp": return DatePickerDemoPageApp()
    case "EditorDemoPageApp": return EditorDemoPageApp()
    case "EllipseDemoPageApp": return EllipseDemoPageApp()
    case "EntryDemoPageApp": return EntryDemoPageApp()
    case "FlexLayoutDemoPageApp": return FlexLayoutDemoPageApp()
    case "MigratedFlyoutApp": return MigratedFlyoutApp()
    case "GraphicsViewDemoPageApp": return GraphicsViewDemoPageApp()
    case "GridDemoPageApp": return GridDemoPageApp()
    case "HorizontalStackLayoutDemoPageApp": return HorizontalStackLayoutDemoPageApp()
    case "ImageButtonDemoPageApp": return ImageButtonDemoPageApp()
    case "ImageDemoPageApp": return ImageDemoPageApp()
    case "IndicatorViewDemoPageApp": return IndicatorViewDemoPageApp()
    case "LabelDemoPageApp": return LabelDemoPageApp()
    case "LineDemoPageApp": return LineDemoPageApp()
    case "MainPageApp": return MainPageApp()
    case "NavigationPageDemoPageApp": return NavigationPageDemoPageApp()
    case "PathDemoPageApp": return PathDemoPageApp()
    case "PickerDemoPageApp": return PickerDemoPageApp()
    case "PolygonDemoPageApp": return PolygonDemoPageApp()
    case "PolylineDemoPageApp": return PolylineDemoPageApp()
    case "ProgressBarDemoPageApp": return ProgressBarDemoPageApp()
    case "RadioButtonDemoPageApp": return RadioButtonDemoPageApp()
    case "RectangleDemoPageApp": return RectangleDemoPageApp()
    case "RefreshViewDemoPageApp": return RefreshViewDemoPageApp()
    case "RelativeLayoutDemoPageApp": return RelativeLayoutDemoPageApp()
    case "ScrollViewDemoPageApp": return ScrollViewDemoPageApp()
    case "SearchBarDemoPageApp": return SearchBarDemoPageApp()
    case "SliderDemoPageApp": return SliderDemoPageApp()
    case "StackLayoutDemoPageApp": return StackLayoutDemoPageApp()
    case "StepperDemoPageApp": return StepperDemoPageApp()
    case "SwipeViewDemoPageApp": return SwipeViewDemoPageApp()
    case "SwitchDemoPageApp": return SwitchDemoPageApp()
    case "TabbedPageDemoPageApp": return TabbedPageDemoPageApp()
    case "TimePickerDemoPageApp": return TimePickerDemoPageApp()
    case "VerticalStackLayoutDemoPageApp": return VerticalStackLayoutDemoPageApp()
    case "WebViewDemoPageApp": return WebViewDemoPageApp()
    case "ControlGalleryApp": return ControlGalleryApp()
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
let selectedApp = cliArgs.first(where: { !$0.hasPrefix("--") }) ?? "ControlGalleryApp"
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
            win.title = "ControlGallery — Native SwiftUI (\(selectedApp))"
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
