// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AgeSignals",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "AgeSignals", targets: ["AgeSignals"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "AgeSignals",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["AgeSignals.swift", "main.swift"]
        )
    ]
)
