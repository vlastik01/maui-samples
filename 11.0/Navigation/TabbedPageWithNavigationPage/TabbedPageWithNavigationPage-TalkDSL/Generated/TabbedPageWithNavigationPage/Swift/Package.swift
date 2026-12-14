// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TabbedPageWithNavigationPage",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TabbedPageWithNavigationPage", targets: ["TabbedPageWithNavigationPage"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TabbedPageWithNavigationPage",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TabbedPageWithNavigationPage.swift", "main.swift"]
        )
    ]
)
