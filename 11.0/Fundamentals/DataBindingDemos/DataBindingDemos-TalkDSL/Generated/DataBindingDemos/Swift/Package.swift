// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DataBindingDemos",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "DataBindingDemos", targets: ["DataBindingDemos"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "DataBindingDemos",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["DataBindingDemos.swift", "main.swift"]
        )
    ]
)
