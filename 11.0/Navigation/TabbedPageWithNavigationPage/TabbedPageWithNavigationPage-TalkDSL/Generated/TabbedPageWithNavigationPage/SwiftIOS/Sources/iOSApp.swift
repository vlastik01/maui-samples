import SwiftUI

// TabbedPageWithNavigationPage
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("TabbedPageWithNavigationPageApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'TabbedPageWithNavigationPageApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "TabbedPageWithNavigationPageApp": return TabbedPageWithNavigationPageApp()
    default: return nil
    }
}
