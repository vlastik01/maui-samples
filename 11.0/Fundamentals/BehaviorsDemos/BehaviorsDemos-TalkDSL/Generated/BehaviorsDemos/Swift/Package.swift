// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BehaviorsDemos",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "BehaviorsDemos", targets: ["BehaviorsDemos"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "BehaviorsDemos",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["BehaviorsDemos.swift", "main.swift"]
        )
    ]
)
