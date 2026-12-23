// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "FlexibleBox",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(
            name: "FlexibleBox",
            targets: ["FlexibleBox"]
        ),
        .library(
            name: "FlexibleBoxCore",
            targets: ["FlexibleBoxCore"]
        ),
        .library(
            name: "FlexibleBoxView",
            targets: ["FlexibleBoxView"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/react/yoga", .upToNextMajor(from: "3.2.1")),
    ],
    targets: [
        .target(
            name: "FlexibleBox",
            dependencies: [
                .target(name: "FlexibleBoxCore")
            ],
            path: "Sources/Umbrella"
        ),
        .target(
            name: "FlexibleBoxCore",
            dependencies: [
                .product(name: "yoga", package: "RM_Yoga"),
            ],
            path: "Sources/Core"
        ),
         .target(
            name: "FlexibleBoxView",
            dependencies: [
                .target(name: "FlexibleBoxCore")
            ],
            path: "Sources/View"
        ),
    ],
    swiftLanguageModes: [.v5]
)
