// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TodoSQLite",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TodoSQLite", targets: ["TodoSQLite"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TodoSQLite",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TodoSQLite.swift", "main.swift"]
        )
    ]
)
