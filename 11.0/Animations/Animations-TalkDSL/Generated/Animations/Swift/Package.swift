// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Animations",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "Animations", targets: ["Animations"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "Animations",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["Animations.swift", "main.swift"]
        )
    ]
)
