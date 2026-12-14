import SwiftUI

// TabbedPage
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("AppTabbedPageApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'AppTabbedPageApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "AppTabbedPageApp": return AppTabbedPageApp()
    default: return nil
    }
}
