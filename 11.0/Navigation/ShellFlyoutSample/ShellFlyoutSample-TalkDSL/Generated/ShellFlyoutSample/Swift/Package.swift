// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ShellFlyoutSample",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ShellFlyoutSample", targets: ["ShellFlyoutSample"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ShellFlyoutSample",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ShellFlyoutSample.swift", "main.swift"]
        )
    ]
)
