// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EmployeeDirectory",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.executable(name: "EmployeeDirectory", targets: ["EmployeeDirectory"])],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "EmployeeDirectory",
            dependencies: [],
            path: ".",
            exclude: ["Package.swift"],
            sources: ["EmployeeDirectory.swift", "main.swift"]
        )
    ]
)
