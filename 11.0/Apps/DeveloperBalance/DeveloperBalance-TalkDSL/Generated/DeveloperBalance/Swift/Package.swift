// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DeveloperBalance",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "DeveloperBalance", targets: ["DeveloperBalance"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "DeveloperBalance",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["DeveloperBalance.swift", "main.swift"]
        )
    ]
)
