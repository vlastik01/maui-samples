// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LoginNavigation",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "LoginNavigation", targets: ["LoginNavigation"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "LoginNavigation",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["LoginNavigation.swift", "main.swift"]
        )
    ]
)
