// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BugSweeper",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "BugSweeper", targets: ["BugSweeper"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "BugSweeper",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["BugSweeper.swift", "main.swift"]
        )
    ]
)
