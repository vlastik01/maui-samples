import SwiftUI

// ClassHierarchy
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ClassHierarchyApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ClassHierarchyApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ClassHierarchyApp": return ClassHierarchyApp()
    default: return nil
    }
}
