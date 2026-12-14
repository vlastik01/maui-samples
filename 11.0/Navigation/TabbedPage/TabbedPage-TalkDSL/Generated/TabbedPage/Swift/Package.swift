// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TabbedPage",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TabbedPage", targets: ["TabbedPage"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TabbedPage",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TabbedPage.swift", "main.swift"]
        )
    ]
)
