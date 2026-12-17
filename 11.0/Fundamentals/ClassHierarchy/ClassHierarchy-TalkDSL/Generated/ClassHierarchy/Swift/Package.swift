// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ClassHierarchy",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "ClassHierarchy", targets: ["ClassHierarchy"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "ClassHierarchy",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["ClassHierarchy.swift", "main.swift"]
        )
    ]
)
