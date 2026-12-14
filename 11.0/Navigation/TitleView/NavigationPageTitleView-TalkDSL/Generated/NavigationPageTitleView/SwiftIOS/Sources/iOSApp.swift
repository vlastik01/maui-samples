import SwiftUI

// NavigationPageTitleView
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("NavigationPageTitleViewApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'NavigationPageTitleViewApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "NavigationPageTitleViewApp": return NavigationPageTitleViewApp()
    default: return nil
    }
}
