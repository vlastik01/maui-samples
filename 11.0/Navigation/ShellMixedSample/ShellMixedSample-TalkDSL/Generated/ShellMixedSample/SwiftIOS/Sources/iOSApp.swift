import SwiftUI

// ShellMixedSample
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ShellMixedSampleApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ShellMixedSampleApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ShellMixedSampleApp": return ShellMixedSampleApp()
    default: return nil
    }
}
