// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WordPuzzle",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WordPuzzle", targets: ["WordPuzzle"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WordPuzzle",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WordPuzzle.swift", "main.swift"]
        )
    ]
)
