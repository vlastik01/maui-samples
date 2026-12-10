// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SolitaireEncryption",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "SolitaireEncryption", targets: ["SolitaireEncryption"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "SolitaireEncryption",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["SolitaireEncryption.swift", "main.swift"]
        )
    ]
)
