// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Weather",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "Weather", targets: ["Weather"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "Weather",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["Weather.swift", "main.swift"]
        )
    ]
)
