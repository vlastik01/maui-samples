// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GameOfLife",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "GameOfLife", targets: ["GameOfLife"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "GameOfLife",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["GameOfLife.swift", "main.swift"]
        )
    ]
)
