import SwiftUI

// SimpleChatClient
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("SimpleChatClientApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'SimpleChatClientApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "SimpleChatClientApp": return SimpleChatClientApp()
    default: return nil
    }
}
