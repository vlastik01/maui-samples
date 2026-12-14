import SwiftUI

// TabbedPageSVGIcons
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("TabbedPageSVGIconsApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'TabbedPageSVGIconsApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "TabbedPageSVGIconsApp": return TabbedPageSVGIconsApp()
    default: return nil
    }
}
