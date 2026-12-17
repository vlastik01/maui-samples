import SwiftUI

// WorkingWithTriggers
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("WorkingWithTriggersApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'WorkingWithTriggersApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "WorkingWithTriggersApp": return WorkingWithTriggersApp()
    default: return nil
    }
}
