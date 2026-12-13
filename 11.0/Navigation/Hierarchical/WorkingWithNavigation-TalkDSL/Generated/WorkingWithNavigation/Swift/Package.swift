// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WorkingWithNavigation",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WorkingWithNavigation", targets: ["WorkingWithNavigation"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WorkingWithNavigation",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WorkingWithNavigation.swift", "main.swift"]
        )
    ]
)
