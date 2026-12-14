import SwiftUI

// ShellRouteTemplates
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ShellRouteTemplatesApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ShellRouteTemplatesApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ShellRouteTemplatesApp": return ShellRouteTemplatesApp()
    default: return nil
    }
}
