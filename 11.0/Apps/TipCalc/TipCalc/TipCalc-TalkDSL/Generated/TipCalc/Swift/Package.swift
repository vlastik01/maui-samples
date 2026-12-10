// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TipCalc",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TipCalc", targets: ["TipCalc"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TipCalc",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TipCalc.swift", "main.swift"]
        )
    ]
)
