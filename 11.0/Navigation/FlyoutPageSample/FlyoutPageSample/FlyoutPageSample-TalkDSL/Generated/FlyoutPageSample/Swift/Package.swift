// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FlyoutPageSample",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "FlyoutPageSample", targets: ["FlyoutPageSample"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "FlyoutPageSample",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["FlyoutPageSample.swift", "main.swift"]
        )
    ]
)
