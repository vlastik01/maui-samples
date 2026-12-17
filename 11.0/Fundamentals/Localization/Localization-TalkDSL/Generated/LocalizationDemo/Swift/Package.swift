// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LocalizationDemo",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "LocalizationDemo", targets: ["LocalizationDemo"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "LocalizationDemo",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["LocalizationDemo.swift", "main.swift"]
        )
    ]
)
