import SwiftUI

// DataBindingDemos
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("DataBindingDemosApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'DataBindingDemosApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "DataBindingDemosApp": return DataBindingDemosApp()
    default: return nil
    }
}
