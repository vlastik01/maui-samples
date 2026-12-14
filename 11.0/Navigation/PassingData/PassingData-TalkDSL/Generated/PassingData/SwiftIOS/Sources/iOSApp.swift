import SwiftUI

// PassingData
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("PassingDataApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'PassingDataApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "PassingDataApp": return PassingDataApp()
    default: return nil
    }
}
