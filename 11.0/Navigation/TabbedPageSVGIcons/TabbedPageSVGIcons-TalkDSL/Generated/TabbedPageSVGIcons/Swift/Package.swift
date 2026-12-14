// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TabbedPageSVGIcons",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "TabbedPageSVGIcons", targets: ["TabbedPageSVGIcons"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "TabbedPageSVGIcons",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["TabbedPageSVGIcons.swift", "main.swift"]
        )
    ]
)
