// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WorkingWithTriggers",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WorkingWithTriggers", targets: ["WorkingWithTriggers"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WorkingWithTriggers",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WorkingWithTriggers.swift", "main.swift"]
        )
    ]
)
