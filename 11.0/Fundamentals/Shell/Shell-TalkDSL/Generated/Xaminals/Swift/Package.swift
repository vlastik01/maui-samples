// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Xaminals",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "Xaminals", targets: ["Xaminals"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "Xaminals",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["Xaminals.swift", "main.swift"]
        )
    ]
)
