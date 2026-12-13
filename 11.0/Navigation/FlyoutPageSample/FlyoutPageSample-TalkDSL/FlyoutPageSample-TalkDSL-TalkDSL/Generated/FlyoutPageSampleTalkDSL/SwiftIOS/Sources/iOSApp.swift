import SwiftUI

// FlyoutPageSampleTalkDSL
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("FlyoutPageSampleTalkDSLApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'FlyoutPageSampleTalkDSLApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "FlyoutPageSampleTalkDSLApp": return FlyoutPageSampleTalkDSLApp()
    default: return nil
    }
}
