import SwiftUI

// WorkingWithPopups
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("WorkingWithPopupsApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'WorkingWithPopupsApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "WorkingWithPopupsApp": return WorkingWithPopupsApp()
    default: return nil
    }
}
