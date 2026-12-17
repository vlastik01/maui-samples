import SwiftUI

// LocalizationDemo
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("LocalizationDemoApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'LocalizationDemoApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "LocalizationDemoApp": return LocalizationDemoApp()
    default: return nil
    }
}
