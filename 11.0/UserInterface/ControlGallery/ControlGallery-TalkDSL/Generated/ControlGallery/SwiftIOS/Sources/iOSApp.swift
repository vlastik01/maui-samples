import SwiftUI

// ControlGallery
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ControlGalleryApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ControlGalleryApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ControlGalleryApp": return ControlGalleryApp()
    default: return nil
    }
}
