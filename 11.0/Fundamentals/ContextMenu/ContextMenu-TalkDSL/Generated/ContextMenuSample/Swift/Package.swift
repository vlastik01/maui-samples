// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ContextMenuSample",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ContextMenuSample", targets: ["ContextMenuSample"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ContextMenuSample",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ContextMenuSample.swift", "main.swift"]
        )
    ]
)
