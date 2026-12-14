// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ShellMixedSample",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ShellMixedSample", targets: ["ShellMixedSample"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ShellMixedSample",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ShellMixedSample.swift", "main.swift"]
        )
    ]
)
