// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WhatToEat",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "WhatToEat", targets: ["WhatToEat"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "WhatToEat",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["WhatToEat.swift", "main.swift"]
        )
    ]
)
