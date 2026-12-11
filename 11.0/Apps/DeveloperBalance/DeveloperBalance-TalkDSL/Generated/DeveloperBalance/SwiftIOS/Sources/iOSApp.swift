import SwiftUI

// DeveloperBalance
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("DeveloperBalanceApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'DeveloperBalanceApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "DeveloperBalanceApp": return DeveloperBalanceApp()
    default: return nil
    }
}
