// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PointOfSale",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "PointOfSale", targets: ["PointOfSale"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "PointOfSale",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["PointOfSale.swift", "main.swift"]
        )
    ]
)
