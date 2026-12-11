// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BillingService",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "BillingService", targets: ["BillingService"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "BillingService",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["BillingService.swift", "main.swift"]
        )
    ]
)
