import SwiftUI

// ShellFlyoutSample
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ShellFlyoutSampleApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ShellFlyoutSampleApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ShellFlyoutSampleApp": return ShellFlyoutSampleApp()
    default: return nil
    }
}
