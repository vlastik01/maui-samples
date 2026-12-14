import SwiftUI

// ModalNavigation
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ModalNavigationApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ModalNavigationApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ModalNavigationApp": return ModalNavigationApp()
    default: return nil
    }
}
