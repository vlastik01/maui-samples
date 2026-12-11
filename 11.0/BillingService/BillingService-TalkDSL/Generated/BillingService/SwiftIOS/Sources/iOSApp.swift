import SwiftUI

// BillingService
@main
struct TalkDSLIOSApp: App {
    var body: some Scene {
        WindowGroup {
            if let app = ssCreateMvuApp("ProductsPageApp") {
                TalkDSLMVUHostView(app: app)
            } else {
                Text("No MVU app named 'ProductsPageApp'")
            }
        }
    }
}

func ssCreateMvuApp(_ name: String) -> TalkDSLMVUApp? {
    switch name {
    case "ProductsPageApp": return ProductsPageApp()
    default: return nil
    }
}
