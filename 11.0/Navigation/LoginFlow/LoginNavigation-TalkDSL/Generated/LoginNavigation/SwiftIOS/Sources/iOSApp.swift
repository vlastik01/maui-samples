import SwiftUI

// LoginNavigation
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("LoginNavigationApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'LoginNavigationApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "LoginNavigationApp": return LoginNavigationApp()
    default: return nil
    }
}
