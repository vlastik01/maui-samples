// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NavigationPageTitleView",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "NavigationPageTitleView", targets: ["NavigationPageTitleView"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "NavigationPageTitleView",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["NavigationPageTitleView.swift", "main.swift"]
        )
    ]
)
