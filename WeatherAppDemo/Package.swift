// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "WeatherAppDemo",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15), .visionOS(.v1)],
    dependencies: [
        .package(
            url: "https://github.com/moreSwift/swift-cross-ui",
            .upToNextMinor(from: "0.11.0")
        ),
        .package(url: "https://github.com/open-meteo/sdk.git", from: "1.5.0")
    ],
    targets: [
        .executableTarget(
            name: "WeatherAppDemo",
            dependencies: [
                .product(name: "SwiftCrossUI", package: "swift-cross-ui"),
                .product(name: "DefaultBackend", package: "swift-cross-ui"),
                .product(name: "OpenMeteoSdk", package: "sdk"),
            ]
        ),
    ]
)
