import SwiftUI

// ContextMenuSample
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ContextMenuSampleApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ContextMenuSampleApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ContextMenuSampleApp": return ContextMenuSampleApp()
    default: return nil
    }
}
