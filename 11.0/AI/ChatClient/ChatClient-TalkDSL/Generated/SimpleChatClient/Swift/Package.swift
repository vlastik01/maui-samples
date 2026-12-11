// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SimpleChatClient",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "SimpleChatClient", targets: ["SimpleChatClient"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "SimpleChatClient",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["SimpleChatClient.swift", "main.swift"]
        )
    ]
)
