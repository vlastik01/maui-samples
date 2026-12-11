import SwiftUI

// BehaviorsDemos
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("BehaviorsDemosApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'BehaviorsDemosApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "BehaviorsDemosApp": return BehaviorsDemosApp()
    default: return nil
    }
}
