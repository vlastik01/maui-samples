// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DataTemplates",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "DataTemplates", targets: ["DataTemplates"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "DataTemplates",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["DataTemplates.swift", "main.swift"]
        )
    ]
)
