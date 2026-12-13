import SwiftUI

// FlyoutPageNavigation
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("MigratedFlyoutApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'MigratedFlyoutApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "MigratedFlyoutApp": return MigratedFlyoutApp()
    default: return nil
    }
}
