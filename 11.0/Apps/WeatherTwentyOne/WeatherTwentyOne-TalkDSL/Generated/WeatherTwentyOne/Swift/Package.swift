// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WeatherTwentyOne",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WeatherTwentyOne", targets: ["WeatherTwentyOne"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WeatherTwentyOne",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WeatherTwentyOne.swift", "main.swift"]
        )
    ]
)
