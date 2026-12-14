// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ControlGallery",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ControlGallery", targets: ["ControlGallery"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ControlGallery",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ControlGallery.swift", "main.swift"]
        )
    ]
)
