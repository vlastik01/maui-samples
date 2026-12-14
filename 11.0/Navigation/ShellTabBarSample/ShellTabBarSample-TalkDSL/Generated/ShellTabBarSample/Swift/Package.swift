// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ShellTabBarSample",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ShellTabBarSample", targets: ["ShellTabBarSample"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ShellTabBarSample",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ShellTabBarSample.swift", "main.swift"]
        )
    ]
)
