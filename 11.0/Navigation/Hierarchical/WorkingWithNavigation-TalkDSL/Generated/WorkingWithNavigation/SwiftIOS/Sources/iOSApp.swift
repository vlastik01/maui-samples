import SwiftUI

// WorkingWithNavigation
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("Page1XamlApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'Page1XamlApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "Page1XamlApp": return Page1XamlApp()
    default: return nil
    }
}
