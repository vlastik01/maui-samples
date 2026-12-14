import SwiftUI

// ShellTabBarSample
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ShellTabBarSampleApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ShellTabBarSampleApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ShellTabBarSampleApp": return ShellTabBarSampleApp()
    default: return nil
    }
}
