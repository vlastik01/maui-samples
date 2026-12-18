import SwiftUI

// VideoDemos
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("VideoDemosApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'VideoDemosApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "VideoDemosApp": return VideoDemosApp()
    default: return nil
    }
}
