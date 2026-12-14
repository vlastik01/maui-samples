// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WorkingWithPopups",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WorkingWithPopups", targets: ["WorkingWithPopups"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WorkingWithPopups",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WorkingWithPopups.swift", "main.swift"]
        )
    ]
)
