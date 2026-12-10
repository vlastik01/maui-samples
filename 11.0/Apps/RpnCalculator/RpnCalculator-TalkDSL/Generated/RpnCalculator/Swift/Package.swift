// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RpnCalculator",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "RpnCalculator", targets: ["RpnCalculator"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "RpnCalculator",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["RpnCalculator.swift", "main.swift"]
        )
    ]
)
