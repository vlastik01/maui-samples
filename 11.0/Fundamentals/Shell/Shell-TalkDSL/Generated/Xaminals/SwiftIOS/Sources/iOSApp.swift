import SwiftUI

// Xaminals
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("XaminalsApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'XaminalsApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "XaminalsApp": return XaminalsApp()
    default: return nil
    }
}
