// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TabbedPageDemo",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TabbedPageDemo", targets: ["TabbedPageDemo"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TabbedPageDemo",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TabbedPageDemo.swift", "main.swift"]
        )
    ]
)
