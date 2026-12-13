// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FlyoutPageNavigation",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "FlyoutPageNavigation", targets: ["FlyoutPageNavigation"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "FlyoutPageNavigation",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["FlyoutPageNavigation.swift", "main.swift"]
        )
    ]
)
