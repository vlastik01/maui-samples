// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ControlTemplateDemos",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ControlTemplateDemos", targets: ["ControlTemplateDemos"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ControlTemplateDemos",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ControlTemplateDemos.swift", "main.swift"]
        )
    ]
)
