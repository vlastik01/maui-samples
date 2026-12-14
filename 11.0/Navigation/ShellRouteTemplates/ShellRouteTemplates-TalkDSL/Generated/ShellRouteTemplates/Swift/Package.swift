// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ShellRouteTemplates",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ShellRouteTemplates", targets: ["ShellRouteTemplates"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ShellRouteTemplates",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ShellRouteTemplates.swift", "main.swift"]
        )
    ]
)
