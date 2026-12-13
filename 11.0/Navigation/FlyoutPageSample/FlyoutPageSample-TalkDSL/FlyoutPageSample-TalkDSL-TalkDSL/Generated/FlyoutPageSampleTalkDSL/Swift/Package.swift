// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FlyoutPageSampleTalkDSL",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "FlyoutPageSampleTalkDSL", targets: ["FlyoutPageSampleTalkDSL"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "FlyoutPageSampleTalkDSL",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["FlyoutPageSampleTalkDSL.swift", "main.swift"]
        )
    ]
)
