// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PassingData",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "PassingData", targets: ["PassingData"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "PassingData",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["PassingData.swift", "main.swift"]
        )
    ]
)
