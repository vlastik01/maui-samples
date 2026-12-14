// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ModalNavigation",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ModalNavigation", targets: ["ModalNavigation"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ModalNavigation",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ModalNavigation.swift", "main.swift"]
        )
    ]
)
