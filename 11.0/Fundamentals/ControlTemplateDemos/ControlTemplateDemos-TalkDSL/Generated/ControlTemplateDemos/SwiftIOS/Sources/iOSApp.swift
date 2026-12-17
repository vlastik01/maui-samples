import SwiftUI

// ControlTemplateDemos
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ControlTemplateDemosApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ControlTemplateDemosApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ControlTemplateDemosApp": return ControlTemplateDemosApp()
    default: return nil
    }
}
