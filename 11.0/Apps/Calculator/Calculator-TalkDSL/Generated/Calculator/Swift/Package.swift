// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Calculator",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "Calculator", targets: ["Calculator"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "Calculator",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["Calculator.swift", "main.swift"]
        )
    ]
)
