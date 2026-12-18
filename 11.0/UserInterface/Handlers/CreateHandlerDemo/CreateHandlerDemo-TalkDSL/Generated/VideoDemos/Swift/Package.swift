// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VideoDemos",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "VideoDemos", targets: ["VideoDemos"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "VideoDemos",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["VideoDemos.swift", "main.swift"]
        )
    ]
)
