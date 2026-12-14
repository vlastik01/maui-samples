import SwiftUI

// TabbedPageDemo
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("TabbedPageDemoPageApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'TabbedPageDemoPageApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "TabbedPageDemoPageApp": return TabbedPageDemoPageApp()
    default: return nil
    }
}
