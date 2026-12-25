// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "DRMPlayerItemLoader",
    platforms: [
        // The ClearKey implementation uses Swift Concurrency, which requires iOS 13.
        .iOS(.v13),
    ],
    products: [
        .library(name: "DRMPlayerItemLoader", targets: ["DRMPlayerItemLoader"]),
    ],
    dependencies: [
        // Equivalent to the podspec's `Logging ~> 1.4`.
        .package(url: "https://github.com/apple/swift-log.git", from: "1.4.0"),
    ],
    targets: [
        .target(
            name: "DRMPlayerItemLoader",
            dependencies: [
                .product(name: "Logging", package: "swift-log"),
            ],
            path: "DRMPlayerItemLoader/Sources",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("AVKit"),
            ]
        ),
    ],
    swiftLanguageVersions: [.v5]
)
